import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/checkout/bloc/states/checkout_state.dart';
import 'package:bite_food_delivery/features/checkout/domain/usecases/get_checkout_quote_usecase.dart';
import 'package:bite_food_delivery/features/checkout/domain/usecases/pay_card_order_usecase.dart';
import 'package:bite_food_delivery/features/checkout/domain/usecases/place_cash_order_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  final GetCheckoutQuoteUsecase _getQuote;
  final PlaceCashOrderUsecase _placeCashOrder;
  final PayCardOrderUsecase? _payCardOrder;
  final DateTime Function() now;
  int _generation = 0;

  CheckoutCubit({
    required GetCheckoutQuoteUsecase getQuote,
    required PlaceCashOrderUsecase placeCashOrder,
    PayCardOrderUsecase? payCardOrder,
    DateTime Function()? now,
  }) : _getQuote = getQuote,
       _placeCashOrder = placeCashOrder,
       _payCardOrder = payCardOrder,
       now = now ?? DateTime.now,
       super(const CheckoutState());

  bool get cardsAvailable => _payCardOrder?.available ?? false;

  void invalidate() {
    if (isClosed ||
        state.placing ||
        state.cardPending ||
        (state.orderId != null || (state.failed && state.quote != null))) {
      return;
    }
    ++_generation;
    emit(const CheckoutState());
  }

  Future<void> review(String cartId, String addressId) async {
    if (isClosed || state.busy || state.orderId != null) return;
    final generation = ++_generation;
    emit(const CheckoutState(reviewing: true));
    final result = await _getQuote(
      GetCheckoutQuoteParams(
        cartId: cartId,
        addressId: addressId,
        requestId: const Uuid().v4(),
      ),
    );
    if (isClosed || generation != _generation) return;
    result.fold(
      (failure) => emit(
        CheckoutState(
          failed: failure is! PaymentFailure || !failure.stale,
          stale: failure is PaymentFailure && failure.stale,
        ),
      ),
      (quote) => emit(CheckoutState(quote: quote, cardPending: quote.cardPending)),
    );
  }

  Future<void> place() async {
    final quote = state.quote;
    if (isClosed ||
        state.busy ||
        state.cardPending ||
        state.orderId != null ||
        quote == null) {
      return;
    }
    if (!state.failed && !now().isBefore(quote.expiresAt)) {
      emit(const CheckoutState(stale: true));
      return;
    }
    emit(CheckoutState(quote: quote, placing: true));
    final result = await _placeCashOrder(quote.id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        failure is PaymentFailure && failure.stale
            ? const CheckoutState(stale: true)
            : CheckoutState(quote: quote, failed: true),
      ),
      (id) => emit(CheckoutState(quote: quote, orderId: id)),
    );
  }

  Future<void> payCard({bool cancel = false}) async {
    final quote = state.quote;
    final payUsecase = _payCardOrder;
    if (isClosed ||
        state.busy ||
        state.orderId != null ||
        quote == null ||
        payUsecase == null) {
      return;
    }
    emit(CheckoutState(quote: quote, placing: true, cardPending: true));
    final result = await payUsecase(
      PayCardOrderParams(quoteId: quote.id, cancel: cancel),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        failure is PaymentFailure && failure.stale
            ? const CheckoutState(stale: true)
            : CheckoutState(quote: quote, failed: true, cardPending: true),
      ),
      (id) => emit(
        id == null
            ? const CheckoutState()
            : CheckoutState(quote: quote, orderId: id),
      ),
    );
  }

  @override
  Future<void> close() {
    ++_generation;
    return super.close();
  }
}
