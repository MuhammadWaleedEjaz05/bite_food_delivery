import 'package:bite_food_delivery/features/checkout/domain/entity/checkout_quote_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkout_quote_model.freezed.dart';

@freezed
abstract class CheckoutQuoteModel with _$CheckoutQuoteModel {
  const CheckoutQuoteModel._();

  const factory CheckoutQuoteModel({
    required String id,
    @Default(false) bool cardPending,
    String? deliveryAddress,
    required String currency,
    required int subtotalMinor,
    required int deliveryMinor,
    required int platformFeeMinor,
    required int totalMinor,
    required DateTime expiresAt,
  }) = _CheckoutQuoteModel;

  factory CheckoutQuoteModel.fromJson(Map<String, dynamic> json) {
    final quoteId = json['quoteId'];
    final currency = json['currency'];
    final subtotalMinor = json['subtotalMinor'];
    final deliveryMinor = json['deliveryMinor'];
    final platformFeeMinor = json['platformFeeMinor'];
    final totalMinor = json['totalMinor'];
    final expiresAt = json['expiresAt'];
    if (quoteId is! String ||
        currency is! String ||
        subtotalMinor is! int ||
        deliveryMinor is! int ||
        platformFeeMinor is! int ||
        totalMinor is! int ||
        expiresAt is! int) {
      throw const FormatException('Invalid quote');
    }
    final rawAddress = json['deliveryAddress'];
    final model = CheckoutQuoteModel(
      id: quoteId,
      cardPending: json['cardPending'] == true,
      deliveryAddress: rawAddress is Map
          ? [
              'street',
              'city',
              'country',
            ].map((key) => rawAddress[key] ?? '').join(', ')
          : null,
      currency: currency,
      subtotalMinor: subtotalMinor,
      deliveryMinor: deliveryMinor,
      platformFeeMinor: platformFeeMinor,
      totalMinor: totalMinor,
      expiresAt: DateTime.fromMillisecondsSinceEpoch(expiresAt),
    );
    if (model.id.isEmpty ||
        model.currency != 'PKR' ||
        model.subtotalMinor < 0 ||
        model.deliveryMinor < 0 ||
        model.platformFeeMinor < 0 ||
        model.totalMinor <= 0 ||
        model.totalMinor !=
            model.subtotalMinor +
                model.deliveryMinor +
                model.platformFeeMinor) {
      throw const FormatException('Invalid quote');
    }
    return model;
  }

  factory CheckoutQuoteModel.fromEntity(CheckoutQuoteEntity entity) =>
      CheckoutQuoteModel(
        id: entity.id,
        cardPending: entity.cardPending,
        deliveryAddress: entity.deliveryAddress,
        currency: entity.currency,
        subtotalMinor: entity.subtotalMinor,
        deliveryMinor: entity.deliveryMinor,
        platformFeeMinor: entity.platformFeeMinor,
        totalMinor: entity.totalMinor,
        expiresAt: entity.expiresAt,
      );

  CheckoutQuoteEntity toEntity() => CheckoutQuoteEntity(
    id: id,
    cardPending: cardPending,
    deliveryAddress: deliveryAddress,
    currency: currency,
    subtotalMinor: subtotalMinor,
    deliveryMinor: deliveryMinor,
    platformFeeMinor: platformFeeMinor,
    totalMinor: totalMinor,
    expiresAt: expiresAt,
  );
}
