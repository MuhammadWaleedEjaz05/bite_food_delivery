// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RestaurantModel _$RestaurantModelFromJson(Map<String, dynamic> json) =>
    _RestaurantModel(
      id: json['id'] as String,
      name: json['name'] as String,
      logoUrl: json['logoUrl'] as String? ?? '',
      description: json['description'] as String? ?? '',
      address: json['address'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewsCount: (json['reviewsCount'] as num?)?.toInt() ?? 0,
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble() ?? 0.0,
      deliveryTime: (json['deliveryTime'] as num?)?.toDouble() ?? 0.0,
      isOpen: json['isOpen'] as bool? ?? false,
      category: json['category'] as String? ?? '',
      isFavorite: json['isFavorite'] as bool? ?? false,
      geoLocation: json['geoLocation'] == null
          ? const Coordinates(0, 0)
          : _coordsFromJson(json['geoLocation']),
    );

Map<String, dynamic> _$RestaurantModelToJson(_RestaurantModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'logoUrl': instance.logoUrl,
      'description': instance.description,
      'address': instance.address,
      'rating': instance.rating,
      'reviewsCount': instance.reviewsCount,
      'deliveryFee': instance.deliveryFee,
      'deliveryTime': instance.deliveryTime,
      'isOpen': instance.isOpen,
      'category': instance.category,
      'isFavorite': instance.isFavorite,
      'geoLocation': _coordsToJson(instance.geoLocation),
    };
