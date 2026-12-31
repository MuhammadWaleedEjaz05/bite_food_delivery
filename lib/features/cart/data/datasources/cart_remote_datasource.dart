import 'dart:async';

import 'package:bite_food_delivery/features/cart/data/models/cart_item_model.dart';
import 'package:bite_food_delivery/features/cart/data/models/cart_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class CartRemoteDatasource {
  Stream<CartModel?> watch(String userId);

  Future<void> add({required String userId, required CartItemModel item});

  Future<void> setQuantity({
    required String userId,
    required String cartId,
    required String lineId,
    required int expectedQuantity,
    required int quantity,
  });
}

class CartRemoteDatasourceImpl implements CartRemoteDatasource {
  final FirebaseFirestore _database;

  const CartRemoteDatasourceImpl(this._database);

  @override
  Stream<CartModel?> watch(String userId) {
    late StreamController<CartModel?> controller;
    StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? carts;
    StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? lines;
    var generation = 0;
    var cancelled = false;
    void error(Object e) {
      if (!cancelled) controller.addError(e);
    }

    controller = StreamController<CartModel?>(
      onListen: () {
        carts = _database
            .collection('CartDB')
            .where('userID', isEqualTo: userId)
            .limit(1)
            .snapshots()
            .listen((snapshot) {
              if (cancelled) return;
              final current = ++generation;
              lines?.cancel();
              if (snapshot.docs.isEmpty) {
                controller.add(null);
                return;
              }
              final parent = snapshot.docs.first;
              lines = parent.reference
                  .collection('Products')
                  .snapshots()
                  .listen(
                    (snapshot) {
                      if (cancelled || current != generation) return;
                      try {
                        controller.add(
                          CartModel(
                            cartID: parent.id,
                            userID: userId,
                            cartItems: snapshot.docs
                                .map(
                                  (doc) => CartItemModel.fromJson({
                                    ...doc.data(),
                                    'lineID': doc.id,
                                  }),
                                )
                                .toList(),
                          ),
                        );
                      } catch (e) {
                        error(e);
                      }
                    },
                    onError: (Object e) {
                      if (current == generation) error(e);
                    },
                  );
            }, onError: error);
      },
      onCancel: () async {
        cancelled = true;
        ++generation;
        await lines?.cancel();
        await carts?.cancel();
      },
    );
    return controller.stream;
  }

  @override
  Future<void> add({
    required String userId,
    required CartItemModel item,
  }) async {
    if (userId.isEmpty ||
        item.quantity < 1 ||
        item.product.isAvailable == false) {
      throw StateError('invalid_cart_item');
    }
    final carts = _database.collection('CartDB');
    final existing = await carts
        .where('userID', isEqualTo: userId)
        .limit(1)
        .get();
    // New carts use a stable per-user ID; retain existing legacy cart IDs.
    final cart = existing.docs.isEmpty
        ? carts.doc(userId)
        : existing.docs.first.reference;
    final products = cart.collection('Products');
    final legacy = await products
        .where('productID', isEqualTo: item.productID)
        .get();
    var line = products.doc(item.configurationID);
    for (final doc in legacy.docs) {
      if (CartItemModel.fromJson({
            ...doc.data(),
            'lineID': doc.id,
          }).configurationID ==
          item.configurationID) {
        line = doc.reference;
        break;
      }
    }
    await _database.runTransaction((transaction) async {
      final parent = await transaction.get(cart);
      final previous = await transaction.get(line);
      if (parent.data()?['checkoutQuoteId'] != null) {
        throw StateError('payment_pending');
      }
      final previousData = previous.data();
      final quantity = previous.exists && previousData != null
          ? CartItemModel.fromJson({
              ...previousData,
              'lineID': previous.id,
            }).quantity
          : 0;
      final nextQuantity = quantity + item.quantity;
      if (nextQuantity > 99) {
        throw StateError('invalid_quantity');
      }
      if (!parent.exists) {
        transaction.set(cart, {'cartID': cart.id, 'userID': userId});
      }
      transaction.set(
        line,
        item.copyWith(lineID: line.id, quantity: nextQuantity).toJson(),
      );
    });
  }

  @override
  Future<void> setQuantity({
    required String userId,
    required String cartId,
    required String lineId,
    required int expectedQuantity,
    required int quantity,
  }) async {
    if (quantity < 0 || quantity > 99 || userId.isEmpty) {
      throw StateError('invalid_quantity');
    }
    final cart = _database.collection('CartDB').doc(cartId);
    final line = cart.collection('Products').doc(lineId);
    await _database.runTransaction((transaction) async {
      final parent = await transaction.get(cart);
      final previous = await transaction.get(line);
      if (parent.data()?['checkoutQuoteId'] != null) {
        throw StateError('payment_pending');
      }
      if (parent.data()?['userID'] != userId) throw StateError('cart_owner');
      if (!previous.exists ||
          previous.data()?['quantity'] != expectedQuantity) {
        throw StateError('cart_changed');
      }
      if (quantity == 0) {
        transaction.delete(line);
      } else {
        transaction.update(line, {'quantity': quantity});
      }
    });
  }
}
