import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

const Uuid _uuid = Uuid();

class CartEntity extends Equatable {
  final String cartID;
  final String userID;
  final List<CartItemEntity> cartItems;

  CartEntity({
    String? cartID,
    required this.userID,
    List<CartItemEntity>? cartItems,
  }) : cartID = cartID ?? _uuid.v4(),
       cartItems = List.unmodifiable(cartItems ?? const []);

  double get totalPrice =>
      cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  int get totalItems => cartItems.fold(0, (sum, item) => sum + item.quantity);

  CartEntity copyWith({
    String? cartID,
    String? userID,
    List<CartItemEntity>? cartItems,
  }) {
    return CartEntity(
      cartID: cartID ?? this.cartID,
      userID: userID ?? this.userID,
      cartItems: cartItems ?? this.cartItems,
    );
  }

  @override
  List<Object?> get props => [cartID, userID, cartItems];
}
