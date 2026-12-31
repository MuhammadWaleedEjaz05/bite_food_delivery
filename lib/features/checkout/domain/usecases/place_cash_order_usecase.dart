import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/checkout_repository.dart';
import 'package:dartz/dartz.dart';

class PlaceCashOrderUsecase extends Usecase<String, String> {
  final CheckoutRepository _repository;

  PlaceCashOrderUsecase(this._repository);

  @override
  Future<Either<Failures, String>> call(String quoteId) {
    return _repository.placeCashOrder(quoteId);
  }
}
