import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/usecases/set_cart_item_quantity_usecase.dart';
import 'package:bite_food_delivery/features/cart/domain/usecases/watch_cart_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartState> {
  final WatchCartUsecase _watchCart;
  final SetCartItemQuantityUsecase _setQuantity;

  CartCubit({
    required WatchCartUsecase watchCart,
    required SetCartItemQuantityUsecase setQuantity,
  }) : _watchCart = watchCart,
       _setQuantity = setQuantity,
       super(const CartState.initial());

  StreamSubscription<Either<Failures, CartEntity?>>? _subscription;
  String? _userId;
  int _generation = 0;
  CartEntity? _cart;
  Set<String> _pending = {};
  bool _failed = false;

  String? get userId => _userId;

  void initialize(String userId) {
    if (_userId != userId) loadCart(userId);
  }

  void clearSession() {
    ++_generation;
    _subscription?.cancel();
    _userId = null;
    _cart = null;
    _pending = {};
    _failed = false;
    if (!isClosed) emit(const CartState.empty());
  }

  void loadCart(String userId) {
    if (isClosed) return;
    final changed = _userId != userId;
    final generation = ++_generation;
    _subscription?.cancel();
    _userId = userId;
    if (changed) {
      _cart = null;
      _pending = {};
    }
    _failed = false;
    if (_cart == null) emit(const CartState.loading());
    _subscription = _watchCart(userId).listen(
      (result) {
        if (isClosed || generation != _generation) return;
        result.fold(
          (_) {
            _failed = true;
            _publish();
          },
          (cart) {
            if (cart != null && cart.userID != userId) return;
            _cart = cart;
            _failed = false;
            _publish();
          },
        );
      },
      onError: (Object error) {
        if (isClosed || generation != _generation) return;
        _failed = true;
        _publish();
      },
    );
  }

  void retry() {
    final user = _userId;
    if (user != null && _pending.isEmpty) loadCart(user);
  }

  void _publish() {
    if (isClosed) return;
    final cart = _cart;
    if (cart != null && cart.cartItems.isNotEmpty) {
      emit(
        CartState.loaded(
          cart: cart,
          pending: Set.unmodifiable(_pending),
          failed: _failed,
        ),
      );
    } else if (_failed) {
      emit(const CartState.error(message: 'cart_update_failed'));
    } else {
      emit(const CartState.empty());
    }
  }

  Future<void> updateCartItem({
    required String cartID,
    required CartItemEntity cartItem,
  }) async {
    final user = _userId;
    final cart = _cart;
    if (isClosed ||
        user == null ||
        cart == null ||
        cart.cartID != cartID ||
        _pending.contains(cartItem.documentID) ||
        cartItem.quantity < 0 ||
        cartItem.quantity > 99) {
      return;
    }
    final original = cart.cartItems
        .where((item) => item.documentID == cartItem.documentID)
        .firstOrNull;
    if (original == null) return;
    final generation = _generation;
    _pending = {..._pending, cartItem.documentID};
    _failed = false;
    _publish();
    try {
      final result = await _setQuantity(
        SetCartItemQuantityParams(
          userId: user,
          cartId: cartID,
          lineId: original.documentID,
          expectedQuantity: original.quantity,
          quantity: cartItem.quantity,
        ),
      );
      if (result.isLeft() && generation == _generation) {
        _failed = true;
      }
    } finally {
      if (!isClosed && generation == _generation) {
        _pending = {..._pending}..remove(original.documentID);
        _publish();
      }
    }
  }

  @override
  Future<void> close() async {
    ++_generation;
    await _subscription?.cancel();
    return super.close();
  }
}
