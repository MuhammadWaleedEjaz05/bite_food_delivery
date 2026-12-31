import 'package:bite_food_delivery/core/models/coordinates.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'address_model.freezed.dart';
part 'address_model.g.dart';

Object? _readAddressId(Map<dynamic, dynamic> json, String key) =>
    json['id'] ?? json['addressID'] ?? '';

Coordinates? _coordinatesFromJson(Object? value) {
  if (value is Map) {
    final latitude = value['latitude'];
    final longitude = value['longitude'];
    if (latitude is num && longitude is num) {
      return Coordinates(latitude.toDouble(), longitude.toDouble());
    }
  }
  return null;
}

Map<String, double>? _coordinatesToJson(Coordinates? location) =>
    location == null
    ? null
    : {'latitude': location.latitude, 'longitude': location.longitude};

@freezed
abstract class AddressModel with _$AddressModel {
  const AddressModel._();

  const factory AddressModel({
    @JsonKey(name: 'id', readValue: _readAddressId) required String addressID,
    @Default('') String userID,
    @Default('Other') String label,
    @Default('') String street,
    @Default('') String city,
    @Default('') String zipCode,
    @Default('') String country,
    @JsonKey(fromJson: _coordinatesFromJson, toJson: _coordinatesToJson)
    Coordinates? location,
  }) = _AddressModel;

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  factory AddressModel.fromEntity(AddressEntity entity) => AddressModel(
    addressID: entity.addressID,
    userID: entity.userID,
    label: entity.label,
    street: entity.street,
    city: entity.city,
    zipCode: entity.zipCode,
    country: entity.country,
    location: entity.location,
  );

  AddressEntity toEntity() => AddressEntity(
    addressID: addressID,
    userID: userID,
    label: label,
    street: street,
    city: city,
    zipCode: zipCode,
    country: country,
    location: location,
  );
}
