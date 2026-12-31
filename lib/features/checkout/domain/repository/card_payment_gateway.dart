import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:dartz/dartz.dart';

abstract interface class CardPaymentGateway {
  bool get available;
  Future<Either<Failures, String?>> pay(String quoteId);
  Future<Either<Failures, String?>> cancel(String quoteId);
}
