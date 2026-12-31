import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_state.freezed.dart';

@freezed
abstract class CartState with _$CartState {
  const CartState._();

  const factory CartState.initial() = _CartInitial;
  const factory CartState.loading() = _CartLoading;
  const factory CartState.empty() = _CartEmpty;
  const factory CartState.error({required String message}) = _CartError;
  const factory CartState.loaded({
    required CartEntity cart,
    @Default(<String>{}) Set<String> pending,
    @Default(false) bool failed,
  }) = _CartLoaded;
}

extension CartStateX on CartState {
  double get totalAmount =>
      maybeWhen(loaded: (cart, _, _) => cart.totalPrice, orElse: () => 0.0);

  int get totalItems =>
      maybeWhen(loaded: (cart, _, _) => cart.totalItems, orElse: () => 0);

  List<CartItemEntity> get cartItems => maybeWhen(
    loaded: (cart, _, _) => cart.cartItems,
    orElse: () => const [],
  );

  bool get validForCheckout => maybeWhen(
    loaded: (cart, pending, failed) =>
        pending.isEmpty &&
        !failed &&
        cart.cartItems.isNotEmpty &&
        cart.cartItems.every(
          (line) =>
              line.quantity > 0 &&
              line.quantity <= 99 &&
              line.product.restaurantId.isNotEmpty &&
              line.product.price.isFinite &&
              line.product.price >= 0 &&
              line.product.isAvailable != false,
        ) &&
        cart.cartItems.map((line) => line.product.restaurantId).toSet().length ==
            1,
    orElse: () => false,
  );
}
