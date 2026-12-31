import 'dart:convert';

import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final String productID;
  final String? lineID;
  final FoodItemEntity product;
  final int quantity;
  final String? selectedSize;
  final String? selectedFlavor;
  final List<String>? selectedFlavors;

  const CartItemEntity({
    required this.productID,
    this.lineID,
    required this.product,
    required this.quantity,
    this.selectedSize,
    this.selectedFlavor,
    this.selectedFlavors,
  });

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

  double get totalPrice => product.price * quantity;

  CartItemEntity copyWith({
    String? productID,
    String? lineID,
    FoodItemEntity? product,
    int? quantity,
    String? selectedSize,
    String? selectedFlavor,
    List<String>? selectedFlavors,
  }) {
    return CartItemEntity(
      productID: productID ?? this.productID,
      lineID: lineID ?? this.lineID,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedFlavor: selectedFlavor ?? this.selectedFlavor,
      selectedFlavors: selectedFlavors ?? this.selectedFlavors,
    );
  }

  @override
  List<Object?> get props => [
    productID,
    lineID,
    product,
    quantity,
    selectedSize,
    selectedFlavor,
    selectedFlavors,
  ];
}
