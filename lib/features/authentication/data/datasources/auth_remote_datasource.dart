import 'package:bite_food_delivery/features/addresses/data/models/address_model.dart';
import 'package:bite_food_delivery/features/authentication/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract interface class AuthRemoteDatasource {
  String? get currentUserId;
  Future<UserModel> login(String email, String password);
  Future<void> logout();
  Future<void> register(UserModel user);
  Future<UserModel?> checkAuthStatus();
  Future<void> resetPassword(String email);
  Future<void> confirmResetPassword(String code, String newPassword);
  Future<UserModel> updateProfile(String title, dynamic value);
  Stream<List<AddressModel>> watchAddresses();
  Future<UserModel> deleteAddress(String addressID);
  Future<UserModel> signInWithGoogle();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final FirebaseFirestore _database;
  final FirebaseAuth? _auth;
  final GoogleSignIn? _googleSignIn;
  bool _googleInitialized = false;

  AuthRemoteDatasourceImpl({
    required FirebaseFirestore database,
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  }) : _database = database,
       _auth = firebaseAuth,
       _googleSignIn = googleSignIn;

  FirebaseAuth? get _authInstance {
    if (_auth != null) return _auth;
    try {
      return FirebaseAuth.instance;
    } catch (_) {
      return null;
    }
  }

  GoogleSignIn get _googleSignInInstance =>
      _googleSignIn ?? GoogleSignIn.instance;

  CollectionReference<Map<String, dynamic>> get _users =>
      _database.collection('UsersDB');

  @override
  String? get currentUserId {
    try {
      return _authInstance?.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  Future<void> _ensureGoogleInitialized() async {
    if (!_googleInitialized) {
      await _googleSignInInstance.initialize();
      _googleInitialized = true;
    }
  }

  Future<UserModel> _withAddresses(UserModel user, String userId) async {
    try {
      final snap = await _users.doc(userId).collection('addresses').get();
      final addresses = snap.docs.map((doc) {
        final data = {...doc.data()};
        data.putIfAbsent('id', () => doc.id);
        data.putIfAbsent('userID', () => userId);
        return AddressModel.fromJson(data);
      }).toList();
      return user.copyWith(addresses: addresses);
    } catch (_) {
      return user;
    }
  }

  @override
  Future<UserModel> login(String email, String password) async {
    final currentAuth = _authInstance;
    if (currentAuth == null) {
      throw StateError('Authentication service unavailable');
    }
    await currentAuth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
    final currentUser = currentAuth.currentUser;
    if (currentUser == null) {
      throw StateError('Login failed: no authenticated user');
    }
    final userDoc = await _users.doc(currentUser.uid).get();
    final data = userDoc.data();
    if (!userDoc.exists || data == null) {
      throw StateError('User data not found in database');
    }
    return _withAddresses(
      UserModel.fromJson({...data, 'id': data['id'] ?? userDoc.id}),
      currentUser.uid,
    );
  }

  @override
  Future<void> logout() async {
    try {
      await _ensureGoogleInitialized();
      await _googleSignInInstance.signOut();
    } catch (_) {
      // Ensure Firebase sign-out always runs even if Google Sign-In fails.
    } finally {
      await _authInstance?.signOut();
    }
  }

  @override
  Future<void> register(UserModel user) async {
    final currentAuth = _authInstance;
    if (currentAuth == null) {
      throw StateError('Authentication service unavailable');
    }
    final password = user.password;
    if (password == null || password.isEmpty) {
      throw StateError('Password is required for registration');
    }
    await currentAuth.createUserWithEmailAndPassword(
      email: user.email.trim(),
      password: password,
    );
    final currentUser = currentAuth.currentUser;
    if (currentUser == null) {
      throw StateError('Registration failed: no authenticated user');
    }
    await _users
        .doc(currentUser.uid)
        .set(user.copyWith(id: currentUser.uid).toJson());
  }

  @override
  Future<UserModel?> checkAuthStatus() async {
    final currentUser = _authInstance?.currentUser;
    if (currentUser == null) return null;
    final userDoc = await _users.doc(currentUser.uid).get();
    final data = userDoc.data();
    if (!userDoc.exists || data == null) return null;
    return _withAddresses(
      UserModel.fromJson({...data, 'id': data['id'] ?? userDoc.id}),
      currentUser.uid,
    );
  }

  @override
  Future<void> resetPassword(String email) async {
    final currentAuth = _authInstance;
    if (currentAuth == null) {
      throw StateError('Authentication service unavailable');
    }
    await currentAuth.sendPasswordResetEmail(email: email.trim());
  }

  @override
  Future<void> confirmResetPassword(String code, String newPassword) async {
    final currentAuth = _authInstance;
    if (currentAuth == null) {
      throw StateError('Authentication service unavailable');
    }
    await currentAuth.confirmPasswordReset(
      code: code,
      newPassword: newPassword,
    );
  }

  @override
  Future<UserModel> updateProfile(String title, dynamic value) async {
    final currentUser = _authInstance?.currentUser;
    if (currentUser == null) {
      throw StateError('No authenticated user');
    }
    if (title == 'Full Name') {
      await _users.doc(currentUser.uid).update({'fullName': value});
    } else if (title == 'Email') {
      // Firebase Auth only switches the email after the user clicks the link;
      // defer updating Firestore email until verification completes.
      await currentUser.verifyBeforeUpdateEmail(value as String);
    } else if (title == 'Phone Number') {
      await _users.doc(currentUser.uid).update({'phoneNumber': value});
    } else if (title == 'Bio') {
      await _users.doc(currentUser.uid).update({'bio': value});
    } else if (title == 'Address') {
      if (value is! AddressModel) {
        throw StateError('Invalid address data');
      }
      final newAddress = value.copyWith(userID: currentUser.uid);
      await _users
          .doc(currentUser.uid)
          .collection('addresses')
          .doc(newAddress.addressID)
          .set(newAddress.toJson());
    }
    final updatedDoc = await _users.doc(currentUser.uid).get();
    final updatedData = updatedDoc.data();
    if (!updatedDoc.exists || updatedData == null) {
      throw StateError('User data not found after update');
    }
    return _withAddresses(
      UserModel.fromJson({
        ...updatedData,
        'id': updatedData['id'] ?? updatedDoc.id,
      }),
      currentUser.uid,
    );
  }

  @override
  Stream<List<AddressModel>> watchAddresses() {
    final uid = currentUserId;
    if (uid == null) return Stream.value(const []);
    return _users
        .doc(uid)
        .collection('addresses')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = {...doc.data()};
            data.putIfAbsent('id', () => doc.id);
            data.putIfAbsent('userID', () => uid);
            return AddressModel.fromJson(data);
          }).toList(),
        );
  }

  @override
  Future<UserModel> deleteAddress(String addressID) async {
    final currentUser = _authInstance?.currentUser;
    if (currentUser == null) {
      throw StateError('No authenticated user');
    }
    await _users
        .doc(currentUser.uid)
        .collection('addresses')
        .doc(addressID)
        .delete();
    final updatedDoc = await _users.doc(currentUser.uid).get();
    final updatedData = updatedDoc.data();
    if (!updatedDoc.exists || updatedData == null) {
      throw StateError('User data not found after deletion');
    }
    return _withAddresses(
      UserModel.fromJson({
        ...updatedData,
        'id': updatedData['id'] ?? updatedDoc.id,
      }),
      currentUser.uid,
    );
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    await _ensureGoogleInitialized();
    await _googleSignInInstance.signOut();
    final googleUser = await _googleSignInInstance.authenticate();
    final googleAuth = googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );
    final currentAuth = _authInstance;
    if (currentAuth == null) {
      throw StateError('Authentication service unavailable');
    }
    final userCredential = await currentAuth.signInWithCredential(credential);
    final currentUser = userCredential.user;
    if (currentUser == null) {
      throw StateError('Google sign-in failed: no authenticated user');
    }
    final userDoc = await _users.doc(currentUser.uid).get();
    if (!userDoc.exists) {
      final newUser = UserModel(
        id: currentUser.uid,
        fullName: currentUser.displayName ?? 'User',
        email: currentUser.email ?? '',
        phoneNumber: currentUser.phoneNumber,
        photoUrl: currentUser.photoURL,
      );
      await _users.doc(currentUser.uid).set(newUser.toJson());
      return newUser;
    }
    final data = userDoc.data();
    if (data == null) {
      throw StateError('User data is empty');
    }
    return _withAddresses(
      UserModel.fromJson({...data, 'id': data['id'] ?? userDoc.id}),
      currentUser.uid,
    );
  }
}
