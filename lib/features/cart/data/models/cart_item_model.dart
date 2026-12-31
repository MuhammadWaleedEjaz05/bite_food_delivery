import 'dart:convert';

import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/food_items/data/models/food_item_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item_model.freezed.dart';
part 'cart_item_model.g.dart';

List<String>? _optionalStringListFromJson(Object? value) =>
    value is List ? List<String>.unmodifiable(value) : null;

Map<String, dynamic> _productToJson(FoodItemModel product) => product.toJson();

@freezed
abstract class CartItemModel with _$CartItemModel {
  const CartItemModel._();

  const factory CartItemModel({
    required String productID,
    @JsonKey(includeIfNull: false) String? lineID,
    @JsonKey(toJson: _productToJson) required FoodItemModel product,
    required int quantity,
    String? selectedSize,
    String? selectedFlavor,
    @JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson)
    List<String>? selectedFlavors,
  }) = _CartItemModel;

  factory CartItemModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemModelFromJson(json);

  factory CartItemModel.fromEntity(CartItemEntity entity) => CartItemModel(
    productID: entity.productID,
    lineID: entity.lineID,
    product: FoodItemModel.fromEntity(entity.product),
    quantity: entity.quantity,
    selectedSize: entity.selectedSize,
    selectedFlavor: entity.selectedFlavor,
    selectedFlavors: entity.selectedFlavors,
  );

  String get documentID => lineID ?? productID;

  String get configurationID {
    final flavors =
        (selectedFlavors ?? (selectedFlavor ?? '').split(', '))
            .where((f) => f.isNotEmpty)
            .toSet()
            .toList()
          ..sort();
    return base64Url.encode(
      utf8.encode(jsonEncode([productID, selectedSize ?? '', flavors])),
    );
  }

  CartItemEntity toEntity() => CartItemEntity(
    productID: productID,
    lineID: lineID,
    product: product.toEntity(),
    quantity: quantity,
    selectedSize: selectedSize,
    selectedFlavor: selectedFlavor,
    selectedFlavors: selectedFlavors,
  );
}
