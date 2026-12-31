import 'package:equatable/equatable.dart';

enum CreditCardType { visa, mastercard, onCash, paypal, card }

class CreditCardEntity extends Equatable {
  final CreditCardType cardType;
  final String paymentMethodId;
  final String customerId;
  final String last4;
  final String cardHolderName;
  final String expiryDate;

  const CreditCardEntity({
    required this.cardType,
    required this.paymentMethodId,
    required this.customerId,
    required this.last4,
    required this.cardHolderName,
    required this.expiryDate,
  });

  CreditCardEntity copyWith({
    CreditCardType? cardType,
    String? paymentMethodId,
    String? customerId,
    String? last4,
    String? cardHolderName,
    String? expiryDate,
  }) {
    return CreditCardEntity(
      cardType: cardType ?? this.cardType,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      customerId: customerId ?? this.customerId,
      last4: last4 ?? this.last4,
      cardHolderName: cardHolderName ?? this.cardHolderName,
      expiryDate: expiryDate ?? this.expiryDate,
    );
  }

  @override
  List<Object?> get props => [
    cardType,
    paymentMethodId,
    customerId,
    last4,
    cardHolderName,
    expiryDate,
  ];
}
