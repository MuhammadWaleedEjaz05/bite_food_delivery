import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:dartz/dartz.dart';

class AddCartItemParams {
  final String userId;
  final CartItemEntity item;

  const AddCartItemParams({required this.userId, required this.item});
}

class AddCartItemUsecase extends Usecase<Unit, AddCartItemParams> {
  final CartRepository _repository;

  AddCartItemUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(AddCartItemParams params) {
    return _repository.add(userId: params.userId, item: params.item);
  }
}
