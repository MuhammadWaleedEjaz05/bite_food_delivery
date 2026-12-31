import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/payments/domain/entity/credit_card_entity.dart';
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String? id;
  final String fullName;
  final String email;
  final String? password;
  final String? phoneNumber;
  final String? photoUrl;
  final String? bio;
  final List<AddressEntity>? addresses;
  final List<CreditCardEntity>? creditCards;

  const UserEntity({
    this.id,
    required this.fullName,
    required this.email,
    this.password,
    this.phoneNumber,
    this.photoUrl,
    this.bio,
    this.addresses,
    this.creditCards,
  });

  UserEntity copyWith({
    String? id,
    String? fullName,
    String? email,
    String? password,
    String? phoneNumber,
    String? photoUrl,
    String? bio,
    List<AddressEntity>? addresses,
    List<CreditCardEntity>? creditCards,
  }) {
    return UserEntity(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      photoUrl: photoUrl ?? this.photoUrl,
      bio: bio ?? this.bio,
      addresses: addresses ?? this.addresses,
      creditCards: creditCards ?? this.creditCards,
    );
  }

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    password,
    phoneNumber,
    photoUrl,
    bio,
    addresses,
    creditCards,
  ];
}
