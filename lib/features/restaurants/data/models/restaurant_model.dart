import 'package:bite_food_delivery/core/models/coordinates.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurant_model.freezed.dart';
part 'restaurant_model.g.dart';

Coordinates _coordsFromJson(Object? value) {
  return switch (value) {
    GeoPoint p => Coordinates(p.latitude, p.longitude),
    Map m => Coordinates(
      (m['latitude'] as num?)?.toDouble() ?? 0,
      (m['longitude'] as num?)?.toDouble() ?? 0,
    ),
    _ => const Coordinates(0, 0),
  };
}

Object _coordsToJson(Coordinates coordinates) =>
    GeoPoint(coordinates.latitude, coordinates.longitude);

@freezed
abstract class RestaurantModel with _$RestaurantModel {
  const RestaurantModel._();

  const factory RestaurantModel({
    required String id,
    required String name,
    @Default('') String logoUrl,
    @Default('') String description,
    @Default('') String address,
    @Default(0.0) double rating,
    @Default(0) int reviewsCount,
    @Default(0.0) double deliveryFee,
    @Default(0.0) double deliveryTime,
    @Default(false) bool isOpen,
    @Default('') String category,
    @Default(false) bool isFavorite,
    @JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson)
    @Default(Coordinates(0, 0))
    Coordinates geoLocation,
  }) = _RestaurantModel;

  factory RestaurantModel.fromJson(Map<String, dynamic> json) =>
      _$RestaurantModelFromJson(json);

  factory RestaurantModel.fromEntity(RestaurantEntity entity) =>
      RestaurantModel(
        id: entity.id,
        name: entity.name,
        logoUrl: entity.logoUrl,
        description: entity.description,
        address: entity.address,
        rating: entity.rating,
        reviewsCount: entity.reviewsCount,
        deliveryFee: entity.deliveryFee,
        deliveryTime: entity.deliveryTime,
        isOpen: entity.isOpen,
        category: entity.category,
        isFavorite: entity.isFavorite,
        geoLocation: entity.geoLocation,
      );

  RestaurantEntity toEntity() => RestaurantEntity(
    id: id,
    name: name,
    logoUrl: logoUrl,
    description: description,
    address: address,
    rating: rating,
    reviewsCount: reviewsCount,
    deliveryFee: deliveryFee,
    deliveryTime: deliveryTime,
    isOpen: isOpen,
    category: category,
    isFavorite: isFavorite,
    geoLocation: geoLocation,
  );
}
