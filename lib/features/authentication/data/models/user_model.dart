import 'package:bite_food_delivery/features/addresses/data/models/address_model.dart';
import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:bite_food_delivery/features/payments/data/models/credit_card_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

List<AddressModel>? _addressesFromJson(Object? value) => (value as List?)
    ?.map((e) => AddressModel.fromJson(Map<String, dynamic>.from(e as Map)))
    .toList();

List<Map<String, dynamic>>? _addressesToJson(List<AddressModel>? list) =>
    list?.map((e) => e.toJson()).toList();

List<CreditCardModel>? _cardsFromJson(Object? value) => (value as List?)
    ?.map((e) => CreditCardModel.fromMap(Map<String, dynamic>.from(e as Map)))
    .toList();

List<Map<String, dynamic>>? _cardsToJson(List<CreditCardModel>? list) =>
    list?.map((e) => e.toJson()).toList();

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    String? id,
    @Default('') String fullName,
    @Default('') String email,
    @JsonKey(includeFromJson: false, includeToJson: false) String? password,
    String? phoneNumber,
    String? photoUrl,
    String? bio,
    @JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson)
    List<AddressModel>? addresses,
    @JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson)
    List<CreditCardModel>? creditCards,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.fromEntity(UserEntity entity) => UserModel(
    id: entity.id,
    fullName: entity.fullName,
    email: entity.email,
    password: entity.password,
    phoneNumber: entity.phoneNumber,
    photoUrl: entity.photoUrl,
    bio: entity.bio,
    addresses: entity.addresses?.map(AddressModel.fromEntity).toList(),
    creditCards: entity.creditCards?.map(CreditCardModel.fromEntity).toList(),
  );

  UserEntity toEntity() => UserEntity(
    id: id,
    fullName: fullName,
    email: email,
    password: password,
    phoneNumber: phoneNumber,
    photoUrl: photoUrl,
    bio: bio,
    addresses: addresses?.map((a) => a.toEntity()).toList(),
    creditCards: creditCards?.map((c) => c.toEntity()).toList(),
  );
}
