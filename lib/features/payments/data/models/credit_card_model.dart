import 'package:bite_food_delivery/features/payments/domain/entity/credit_card_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_card_model.freezed.dart';
part 'credit_card_model.g.dart';

CreditCardType _cardTypeFromJson(Object? value) {
  return CreditCardType.values.firstWhere(
    (e) => e.toString() == 'CreditCardType.$value' || e.name == value,
    orElse: () => CreditCardType.onCash,
  );
}

String _cardTypeToJson(CreditCardType type) => type.name;

@freezed
abstract class CreditCardModel with _$CreditCardModel {
  const CreditCardModel._();

  const factory CreditCardModel({
    @JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson)
    required CreditCardType cardType,
    @Default('') String paymentMethodId,
    @Default('') String customerId,
    @Default('') String last4,
    @Default('') String cardHolderName,
    @Default('') String expiryDate,
  }) = _CreditCardModel;

  factory CreditCardModel.fromJson(Map<String, dynamic> json) =>
      _$CreditCardModelFromJson(json);

  factory CreditCardModel.fromMap(Map<String, dynamic> map) {
    var resolvedLast4 = map['last4']?.toString() ?? '';
    if (resolvedLast4.isEmpty && map['cardNumber'] != null) {
      final cn = map['cardNumber'].toString().replaceAll(' ', '');
      resolvedLast4 = cn.length >= 4 ? cn.substring(cn.length - 4) : cn;
    }
    return CreditCardModel.fromJson({...map, 'last4': resolvedLast4});
  }

  Map<String, dynamic> toMap() => toJson();

  factory CreditCardModel.fromEntity(CreditCardEntity entity) =>
      CreditCardModel(
        cardType: entity.cardType,
        paymentMethodId: entity.paymentMethodId,
        customerId: entity.customerId,
        last4: entity.last4,
        cardHolderName: entity.cardHolderName,
        expiryDate: entity.expiryDate,
      );

  CreditCardEntity toEntity() => CreditCardEntity(
    cardType: cardType,
    paymentMethodId: paymentMethodId,
    customerId: customerId,
    last4: last4,
    cardHolderName: cardHolderName,
    expiryDate: expiryDate,
  );
}
