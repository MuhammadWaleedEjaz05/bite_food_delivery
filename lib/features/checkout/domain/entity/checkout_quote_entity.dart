import 'package:equatable/equatable.dart';

class CheckoutQuoteEntity extends Equatable {
  final String id;
  final String currency;
  final bool cardPending;
  final String? deliveryAddress;
  final int subtotalMinor;
  final int deliveryMinor;
  final int platformFeeMinor;
  final int totalMinor;
  final DateTime expiresAt;

  const CheckoutQuoteEntity({
    required this.id,
    this.cardPending = false,
    this.deliveryAddress,
    required this.currency,
    required this.subtotalMinor,
    required this.deliveryMinor,
    required this.platformFeeMinor,
    required this.totalMinor,
    required this.expiresAt,
  });

  @override
  List<Object?> get props => [
    id,
    currency,
    cardPending,
    deliveryAddress,
    subtotalMinor,
    deliveryMinor,
    platformFeeMinor,
    totalMinor,
    expiresAt,
  ];
}
