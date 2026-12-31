// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FoodItemModel _$FoodItemModelFromJson(Map<String, dynamic> json) =>
    _FoodItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      restaurantId: json['RestuarantId'] as String,
      price: (json['price'] as num).toDouble(),
      images: json['images'] == null
          ? const <String>[]
          : _stringListFromJson(json['images']),
      sizes: json['sizes'] == null
          ? const <String>[]
          : _stringListFromJson(json['sizes']),
      flavors: json['flavors'] == null
          ? const <String, String>{}
          : _stringMapFromJson(json['flavors']),
      isAvailable: json['isAvailable'] as bool? ?? true,
      isPopular: json['isPopular'] as bool? ?? false,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );

Map<String, dynamic> _$FoodItemModelToJson(_FoodItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'description': instance.description,
      'RestuarantId': instance.restaurantId,
      'price': instance.price,
      'images': instance.images,
      'sizes': instance.sizes,
      'flavors': instance.flavors,
      'isAvailable': instance.isAvailable,
      'isPopular': instance.isPopular,
      'isFavorite': instance.isFavorite,
    };
