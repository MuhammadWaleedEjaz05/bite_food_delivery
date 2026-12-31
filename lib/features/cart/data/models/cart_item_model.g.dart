// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartItemModel _$CartItemModelFromJson(Map<String, dynamic> json) =>
    _CartItemModel(
      productID: json['productID'] as String,
      lineID: json['lineID'] as String?,
      product: FoodItemModel.fromJson(json['product'] as Map<String, dynamic>),
      quantity: (json['quantity'] as num).toInt(),
      selectedSize: json['selectedSize'] as String?,
      selectedFlavor: json['selectedFlavor'] as String?,
      selectedFlavors: _optionalStringListFromJson(json['selectedFlavors']),
    );

Map<String, dynamic> _$CartItemModelToJson(_CartItemModel instance) =>
    <String, dynamic>{
      'productID': instance.productID,
      'lineID': ?instance.lineID,
      'product': _productToJson(instance.product),
      'quantity': instance.quantity,
      'selectedSize': instance.selectedSize,
      'selectedFlavor': instance.selectedFlavor,
      'selectedFlavors': ?instance.selectedFlavors,
    };
