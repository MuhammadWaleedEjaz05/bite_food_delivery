import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/notifications/data/models/notification_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class NotificationRemoteDatasource {
  Stream<List<NotificationModel>> watchNotifications(String userId);
  Future<void> addNotification(NotificationModel notification);
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead(String userId);
  Future<void> deleteNotification(String notificationId);
}

class NotificationRemoteDatasourceImpl implements NotificationRemoteDatasource {
  final FirebaseFirestore _database;

  const NotificationRemoteDatasourceImpl(this._database);

  CollectionReference<Map<String, dynamic>> get _collection =>
      _database.collection('NotificationsDB');

  @override
  Stream<List<NotificationModel>> watchNotifications(String userId) =>
      _collection
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map(
            (snapshot) => snapshot.docs.map((doc) {
              final data = {...doc.data()};
              data.putIfAbsent('id', () => doc.id);
              return NotificationModel.fromJson(data);
            }).toList(),
          );

  @override
  Future<void> addNotification(NotificationModel notification) =>
      _collection.doc(notification.id).set(notification.toJson());

  @override
  Future<void> markAsRead(String notificationId) =>
      _collection.doc(notificationId).update({'isRead': true});

  @override
  Future<void> markAllAsRead(String userId) async {
    final snapshot = await _collection.where('userId', isEqualTo: userId).get();
    if (snapshot.docs.isEmpty) return;
    const maxOps = 400;
    var batch = _database.batch();
    var ops = 0;
    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
      if (++ops >= maxOps) {
        await batch.commit();
        batch = _database.batch();
        ops = 0;
      }
    }
    if (ops > 0) await batch.commit();
  }

  @override
  Future<void> deleteNotification(String notificationId) =>
      _collection.doc(notificationId).delete();
}

abstract interface class NotificationLocalDatasource {
  Future<bool> areNotificationsEnabled();
}

class NotificationLocalDatasourceImpl implements NotificationLocalDatasource {
  final StorageHelper _storageHelper;

  const NotificationLocalDatasourceImpl(this._storageHelper);

  @override
  Future<bool> areNotificationsEnabled() =>
      _storageHelper.getNotificationsEnabled();
}
