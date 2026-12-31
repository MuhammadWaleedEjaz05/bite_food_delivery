import 'package:bite_food_delivery/core/models/coordinates.dart';
import 'package:equatable/equatable.dart';

class AddressEntity extends Equatable {
  final String addressID;
  final String userID;
  final String label;
  final String street;
  final String city;
  final String zipCode;
  final String country;
  final Coordinates? location;

  const AddressEntity({
    required this.addressID,
    required this.userID,
    required this.label,
    required this.street,
    required this.city,
    required this.zipCode,
    required this.country,
    this.location,
  });

  AddressEntity copyWith({
    String? addressID,
    String? userID,
    String? label,
    String? street,
    String? city,
    String? zipCode,
    String? country,
    Coordinates? location,
  }) {
    return AddressEntity(
      addressID: addressID ?? this.addressID,
      userID: userID ?? this.userID,
      label: label ?? this.label,
      street: street ?? this.street,
      city: city ?? this.city,
      zipCode: zipCode ?? this.zipCode,
      country: country ?? this.country,
      location: location ?? this.location,
    );
  }

  @override
  List<Object?> get props => [
    addressID,
    userID,
    label,
    street,
    city,
    zipCode,
    country,
    location,
  ];
}
