import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class FavouritesRemoteDatasource {
  Stream<Set<String>> watch(String userId);
  Future<void> set(String userId, String key, bool selected);
}

class FavouritesRemoteDatasourceImpl implements FavouritesRemoteDatasource {
  final FirebaseFirestore _database;

  const FavouritesRemoteDatasourceImpl(this._database);

  CollectionReference<Map<String, dynamic>> _collection(String uid) =>
      _database.collection('UsersDB').doc(uid).collection('favourites');

  @override
  Stream<Set<String>> watch(String userId) =>
      _collection(userId).snapshots().map(
        (snapshot) => snapshot.docs
            .map((doc) => doc.data()['key'])
            .whereType<String>()
            .toSet(),
      );

  @override
  Future<void> set(String userId, String key, bool selected) {
    final ref = _collection(userId).doc(base64Url.encode(utf8.encode(key)));
    return selected ? ref.set({'key': key}) : ref.delete();
  }
}
