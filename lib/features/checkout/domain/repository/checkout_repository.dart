import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/checkout/domain/entity/checkout_quote_entity.dart';
import 'package:dartz/dartz.dart';

class CheckoutFailure implements Exception {
  const CheckoutFailure({this.stale = false});
  final bool stale;
}

abstract interface class CheckoutRepository {
  Future<Either<Failures, CheckoutQuoteEntity>> quote({
    required String cartId,
    required String addressId,
    required String requestId,
  });

  Future<Either<Failures, String>> placeCashOrder(String quoteId);
}
