import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:dartz/dartz.dart';

class WatchCartUsecase extends StreamUsecase<CartEntity?, String> {
  final CartRepository _repository;

  WatchCartUsecase(this._repository);

  @override
  Stream<Either<Failures, CartEntity?>> call(String userId) {
    return _repository.watch(userId);
  }
}
