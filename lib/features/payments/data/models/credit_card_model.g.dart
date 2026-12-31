// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_card_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditCardModel _$CreditCardModelFromJson(Map<String, dynamic> json) =>
    _CreditCardModel(
      cardType: _cardTypeFromJson(json['cardType']),
      paymentMethodId: json['paymentMethodId'] as String? ?? '',
      customerId: json['customerId'] as String? ?? '',
      last4: json['last4'] as String? ?? '',
      cardHolderName: json['cardHolderName'] as String? ?? '',
      expiryDate: json['expiryDate'] as String? ?? '',
    );

Map<String, dynamic> _$CreditCardModelToJson(_CreditCardModel instance) =>
    <String, dynamic>{
      'cardType': _cardTypeToJson(instance.cardType),
      'paymentMethodId': instance.paymentMethodId,
      'customerId': instance.customerId,
      'last4': instance.last4,
      'cardHolderName': instance.cardHolderName,
      'expiryDate': instance.expiryDate,
    };
