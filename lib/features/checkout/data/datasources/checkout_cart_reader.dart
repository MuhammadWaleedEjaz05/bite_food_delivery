import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repository/checkout_repository.dart';
import '../services/checkout_pricing.dart';

class CheckoutCartRefs {
  const CheckoutCartRefs({
    required this.cartRef,
    required this.addressRef,
    required this.lineRefs,
    required this.foodRefs,
    required this.restaurantRef,
  });

  final DocumentReference<Map<String, dynamic>> cartRef;
  final DocumentReference<Map<String, dynamic>> addressRef;
  final List<DocumentReference<Map<String, dynamic>>> lineRefs;
  final Map<String, DocumentReference<Map<String, dynamic>>> foodRefs;
  final DocumentReference<Map<String, dynamic>> restaurantRef;
}

class LoadedCheckoutCart {
  const LoadedCheckoutCart({required this.priced, required this.lineRefs});

  final PricedCart priced;
  final List<DocumentReference<Map<String, dynamic>>> lineRefs;
}

/// Resolves document references before a client-side Firestore transaction
/// because Flutter's `Transaction.get` only accepts `DocumentReference`s.
class CheckoutCartReader {
  const CheckoutCartReader(
    this.database, {
    this.platformFeeMinor = defaultPlatformFeeMinor,
  });

  final FirebaseFirestore database;
  final int platformFeeMinor;

  Future<(DocumentReference<Map<String, dynamic>>, Map<String, dynamic>)>
  _resolveCatalogDoc(String collection, String businessId) async {
    final validId = requireCheckoutId(businessId);
    final ref = database.collection(collection);
    final query = await ref.where('id', isEqualTo: validId).limit(1).get();
    final doc = query.docs.isNotEmpty
        ? query.docs.first
        : await ref.doc(validId).get();
    final data = doc.data();
    if (!doc.exists || data == null) {
      throw const CheckoutFailure(stale: true);
    }
    return (doc.reference, {...data, 'id': data['id'] ?? doc.id});
  }

  Future<CheckoutCartRefs> resolveRefs({
    required String uid,
    required String cartId,
    required String addressId,
  }) async {
    final validCartId = requireCheckoutId(cartId);
    final validAddressId = requireCheckoutId(addressId);
    final cartRef = database.collection('CartDB').doc(validCartId);
    final cartSnap = await cartRef.get();
    final cartData = cartSnap.data();
    if (!cartSnap.exists || cartData == null || cartData['userID'] != uid) {
      throw const CheckoutFailure();
    }
    if (cartData['checkoutQuoteId'] != null) {
      throw const CheckoutFailure(stale: true);
    }
    final addressRef = database
        .collection('UsersDB')
        .doc(uid)
        .collection('addresses')
        .doc(validAddressId);
    final snapshot = await cartRef.collection('Products').limit(101).get();
    if (snapshot.docs.isEmpty || snapshot.docs.length > 100) {
      throw const CheckoutFailure(stale: true);
    }
    final foodRefs = <String, DocumentReference<Map<String, dynamic>>>{};
    String? restaurantId;
    for (final doc in snapshot.docs) {
      final productId = requireCheckoutId(doc.data()['productID']);
      if (!foodRefs.containsKey(productId)) {
        final (ref, data) = await _resolveCatalogDoc('FoodItemsDB', productId);
        foodRefs[productId] = ref;
        restaurantId ??= requireCheckoutId(data['RestuarantId']);
      }
    }
    final (restaurantRef, _) = await _resolveCatalogDoc(
      'RestaurantsDB',
      requireCheckoutId(restaurantId),
    );
    return CheckoutCartRefs(
      cartRef: cartRef,
      addressRef: addressRef,
      lineRefs: [for (final doc in snapshot.docs) doc.reference],
      foodRefs: foodRefs,
      restaurantRef: restaurantRef,
    );
  }

  /// Issues only `tx.get` calls; callers must perform any other reads first
  /// and all writes after this method returns.
  Future<LoadedCheckoutCart> readInTransaction(
    Transaction tx, {
    required String uid,
    required CheckoutCartRefs refs,
  }) async {
    final cartSnap = await tx.get(refs.cartRef);
    final addressSnap = await tx.get(refs.addressRef);
    final lineSnaps = <DocumentSnapshot<Map<String, dynamic>>>[];
    for (final lineRef in refs.lineRefs) {
      lineSnaps.add(await tx.get(lineRef));
    }
    final foodSnaps = <String, DocumentSnapshot<Map<String, dynamic>>>{};
    for (final entry in refs.foodRefs.entries) {
      foodSnaps[entry.key] = await tx.get(entry.value);
    }
    final restaurantSnap = await tx.get(refs.restaurantRef);

    final cartData = cartSnap.data();
    if (!cartSnap.exists || cartData == null || cartData['userID'] != uid) {
      throw const CheckoutFailure();
    }
    if (cartData['checkoutQuoteId'] != null) {
      throw const CheckoutFailure(stale: true);
    }
    final addressData = addressSnap.data();
    if (!addressSnap.exists || addressData == null) {
      throw const CheckoutFailure(stale: true);
    }

    final lines = <Map<String, dynamic>>[];
    final liveLineRefs = <DocumentReference<Map<String, dynamic>>>[];
    for (final snap in lineSnaps) {
      final data = snap.data();
      if (snap.exists && data != null) {
        lines.add({...data, 'lineID': snap.id});
        liveLineRefs.add(snap.reference);
      }
    }
    if (lines.isEmpty || lines.length > 100) {
      throw const CheckoutFailure(stale: true);
    }

    final foods = <String, Map<String, dynamic>>{};
    for (final entry in foodSnaps.entries) {
      final data = entry.value.data();
      if (!entry.value.exists || data == null) {
        throw const CheckoutFailure(stale: true);
      }
      foods[entry.key] = {...data, 'id': data['id'] ?? entry.value.id};
    }

    final restaurantData = restaurantSnap.data();
    if (!restaurantSnap.exists || restaurantData == null) {
      throw const CheckoutFailure(stale: true);
    }
    final restaurant = {
      ...restaurantData,
      'id': restaurantData['id'] ?? restaurantSnap.id,
    };

    final priced = priceCart(
      lines: lines,
      foods: foods,
      restaurant: restaurant,
      address: {...addressData, 'addressID': refs.addressRef.id},
      platformFeeMinor: platformFeeMinor,
    );
    return LoadedCheckoutCart(priced: priced, lineRefs: liveLineRefs);
  }
}
