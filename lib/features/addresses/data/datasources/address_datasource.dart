import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/addresses/data/models/address_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

abstract interface class AddressRemoteDatasource {
  Future<List<AddressModel>> getAddresses(String userId);
  Future<void> saveAddress(String userId, AddressModel address);
  Future<void> deleteAddress(String userId, String addressId);
  String? get currentUserId;
}

class AddressRemoteDatasourceImpl implements AddressRemoteDatasource {
  final FirebaseFirestore _database;
  final FirebaseAuth _auth;

  const AddressRemoteDatasourceImpl(this._database, this._auth);

  @override
  String? get currentUserId {
    try {
      return _auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  CollectionReference<Map<String, dynamic>> _addresses(String userId) =>
      _database.collection('UsersDB').doc(userId).collection('addresses');

  @override
  Future<List<AddressModel>> getAddresses(String userId) async {
    final snapshot = await _addresses(userId).get();
    final addresses = <AddressModel>[];
    for (final doc in snapshot.docs) {
      try {
        final data = {...doc.data()};
        data.putIfAbsent('id', () => doc.id);
        data.putIfAbsent('userID', () => userId);
        addresses.add(AddressModel.fromJson(data));
      } catch (e) {
        debugPrint('Error parsing address: $e, Address data: ${doc.data()}');
      }
    }
    return addresses;
  }

  @override
  Future<void> saveAddress(String userId, AddressModel address) =>
      _addresses(userId).doc(address.addressID).set(address.toJson());

  @override
  Future<void> deleteAddress(String userId, String addressId) =>
      _addresses(userId).doc(addressId).delete();
}

abstract interface class AddressLocalDatasource {
  Future<String?> getSelectedAddressId();
  Future<void> setSelectedAddressId(String id);
}

class AddressLocalDatasourceImpl implements AddressLocalDatasource {
  final StorageHelper _storageHelper;

  const AddressLocalDatasourceImpl(this._storageHelper);

  @override
  Future<String?> getSelectedAddressId() =>
      _storageHelper.getSelectedAddressId();

  @override
  Future<void> setSelectedAddressId(String id) =>
      _storageHelper.setSelectedAddressId(id);
}
