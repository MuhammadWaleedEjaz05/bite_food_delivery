import 'dart:convert';

import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/orders/data/models/order_model.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';

abstract interface class OrderRemoteDatasource {
  String? get currentUserId;
  Stream<OrderModel> watchActiveOrder(String orderId);
  Stream<List<OrderModel>> watchOrderHistory(String userId);
  Future<OrderModel?> getOrderById(String orderId);
  Future<void> clearOrderHistory(String userId);
  Future<OrderModel> updateOrderStatus(String orderId, OrderStatus newStatus);
  Future<OrderModel> cancelOrder(String orderId);
  Future<String> reorderFromHistory(String orderId, String userId);
}

class OrderRemoteDatasourceImpl implements OrderRemoteDatasource {
  final FirebaseFirestore _database;
  final FirebaseAuth _auth;

  const OrderRemoteDatasourceImpl(this._database, this._auth);

  @override
  String? get currentUserId {
    try {
      return _auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  CollectionReference<Map<String, dynamic>> get _orders =>
      _database.collection('OrdersDB');

  @override
  Stream<OrderModel> watchActiveOrder(String orderId) => _orders
      .doc(orderId)
      .snapshots()
      .where((s) => s.exists && s.data() != null)
      .map((s) {
        final data = {...s.data()!};
        data.putIfAbsent('orderId', () => s.id);
        return OrderModel.fromJson(data);
      });

  @override
  Stream<List<OrderModel>> watchOrderHistory(String userId) => _orders
      .where('userId', isEqualTo: userId)
      .snapshots()
      .map(
        (snapshot) => snapshot.docs.map((doc) {
          final data = {...doc.data()};
          data.putIfAbsent('orderId', () => doc.id);
          return OrderModel.fromJson(data);
        }).toList(),
      );

  @override
  Future<OrderModel?> getOrderById(String orderId) async {
    final doc = await _orders.doc(orderId).get();
    final raw = doc.data();
    if (!doc.exists || raw == null) return null;
    final data = {...raw};
    data.putIfAbsent('orderId', () => doc.id);
    return OrderModel.fromJson(data);
  }

  @override
  Future<void> clearOrderHistory(String userId) async {
    final snapshot = await _orders.where('userId', isEqualTo: userId).get();
    if (snapshot.docs.isEmpty) return;
    const maxOps = 400;
    var batch = _database.batch();
    var ops = 0;
    Future<void> flush() async {
      if (ops == 0) return;
      await batch.commit();
      batch = _database.batch();
      ops = 0;
    }

    for (final doc in snapshot.docs) {
      final items = await doc.reference.collection('Items').get();
      for (final item in items.docs) {
        batch.delete(item.reference);
        if (++ops >= maxOps) await flush();
      }
      batch.delete(doc.reference);
      if (++ops >= maxOps) await flush();
    }
    await flush();
  }

  @override
  Future<OrderModel> updateOrderStatus(
    String orderId,
    OrderStatus newStatus,
  ) async {
    final orderDoc = _orders.doc(orderId);
    final snap = await orderDoc.get();
    if (!snap.exists || snap.data() == null) {
      throw StateError('Order not found');
    }
    final data = {...snap.data()!};
    data.putIfAbsent('orderId', () => snap.id);
    final order = OrderModel.fromJson(data);
    await orderDoc.update({'orderStatus': newStatus.name});
    return order.copyWith(orderStatus: newStatus);
  }

  @override
  Future<OrderModel> cancelOrder(String orderId) async {
    final orderDoc = _orders.doc(orderId);
    final snap = await orderDoc.get();
    if (!snap.exists || snap.data() == null) {
      throw StateError('Order not found');
    }
    final data = {...snap.data()!};
    data.putIfAbsent('orderId', () => snap.id);
    final order = OrderModel.fromJson(data);
    if (order.orderStatus == OrderStatus.dispatched ||
        order.orderStatus == OrderStatus.delivered ||
        order.orderStatus == OrderStatus.cancelled) {
      throw StateError('Order cannot be cancelled at this stage');
    }
    await orderDoc.update({'orderStatus': OrderStatus.cancelled.name});
    return order.copyWith(orderStatus: OrderStatus.cancelled);
  }

  @override
  Future<String> reorderFromHistory(String orderId, String userId) async {
    final cartDB = _database.collection('CartDB');
    final orderItems = await _orders.doc(orderId).collection('Items').get();
    if (orderItems.docs.isEmpty) {
      throw StateError('No items found in this order');
    }
    final existingCart = await cartDB
        .where('userID', isEqualTo: userId)
        .limit(1)
        .get();
    final batch = _database.batch();
    if (existingCart.docs.isNotEmpty) {
      if (existingCart.docs.first.data()['checkoutQuoteId'] != null) {
        throw StateError('payment_pending');
      }
      final oldCartId = existingCart.docs.first.id;
      final oldProducts = await cartDB
          .doc(oldCartId)
          .collection('Products')
          .get();
      for (final doc in oldProducts.docs) {
        batch.delete(doc.reference);
      }
      batch.delete(cartDB.doc(oldCartId));
    }
    final newCartId = const Uuid().v4();
    batch.set(cartDB.doc(newCartId), {'cartID': newCartId, 'userID': userId});
    final newProductsRef = cartDB.doc(newCartId).collection('Products');
    for (final doc in orderItems.docs) {
      final data = doc.data();
      final lineId = data['lineID'] as String?;
      final docId = (lineId != null && lineId.isNotEmpty) ? lineId : doc.id;
      batch.set(newProductsRef.doc(docId), {...data, 'lineID': docId});
    }
    await batch.commit();
    return newCartId;
  }
}

abstract interface class OrderLocalDatasource {
  Future<OrderModel?> getSavedActiveOrder();
  Future<void> saveActiveOrder(OrderModel order);
  Future<void> clearSavedActiveOrder();
}

class OrderLocalDatasourceImpl implements OrderLocalDatasource {
  final StorageHelper _storageHelper;

  const OrderLocalDatasourceImpl(this._storageHelper);

  @override
  Future<OrderModel?> getSavedActiveOrder() async {
    final raw = await _storageHelper.getActiveOrderJson();
    if (raw == null || raw.isEmpty) return null;
    try {
      return OrderModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      await _storageHelper.setActiveOrderJson(null);
      return null;
    }
  }

  @override
  Future<void> saveActiveOrder(OrderModel order) =>
      _storageHelper.setActiveOrderJson(jsonEncode(order.toJson()));

  @override
  Future<void> clearSavedActiveOrder() =>
      _storageHelper.setActiveOrderJson(null);
}
