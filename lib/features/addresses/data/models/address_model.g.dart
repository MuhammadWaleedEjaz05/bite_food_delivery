// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddressModel _$AddressModelFromJson(Map<String, dynamic> json) =>
    _AddressModel(
      addressID: _readAddressId(json, 'id') as String,
      userID: json['userID'] as String? ?? '',
      label: json['label'] as String? ?? 'Other',
      street: json['street'] as String? ?? '',
      city: json['city'] as String? ?? '',
      zipCode: json['zipCode'] as String? ?? '',
      country: json['country'] as String? ?? '',
      location: _coordinatesFromJson(json['location']),
    );

Map<String, dynamic> _$AddressModelToJson(_AddressModel instance) =>
    <String, dynamic>{
      'id': instance.addressID,
      'userID': instance.userID,
      'label': instance.label,
      'street': instance.street,
      'city': instance.city,
      'zipCode': instance.zipCode,
      'country': instance.country,
      'location': _coordinatesToJson(instance.location),
    };
