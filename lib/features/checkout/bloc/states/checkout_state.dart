import 'package:bite_food_delivery/features/checkout/domain/entity/checkout_quote_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkout_state.freezed.dart';

@freezed
abstract class CheckoutState with _$CheckoutState {
  const CheckoutState._();

  const factory CheckoutState({
    CheckoutQuoteEntity? quote,
    @Default(false) bool cardPending,
    @Default(false) bool reviewing,
    @Default(false) bool placing,
    @Default(false) bool failed,
    @Default(false) bool stale,
    String? orderId,
  }) = _CheckoutState;

  bool get busy => reviewing || placing;
}
