import 'package:bite_food_delivery/features/cart/data/models/cart_item_model.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_model.freezed.dart';
part 'cart_model.g.dart';

@freezed
abstract class CartModel with _$CartModel {
  const CartModel._();

  const factory CartModel({
    required String cartID,
    required String userID,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<CartItemModel>[])
    List<CartItemModel> cartItems,
  }) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);

  factory CartModel.fromEntity(CartEntity entity) => CartModel(
    cartID: entity.cartID,
    userID: entity.userID,
    cartItems: entity.cartItems.map(CartItemModel.fromEntity).toList(),
  );

  CartEntity toEntity() => CartEntity(
    cartID: cartID,
    userID: userID,
    cartItems: cartItems.map((m) => m.toEntity()).toList(),
  );
}
