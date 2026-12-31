import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:dartz/dartz.dart';

class SetCartItemQuantityParams {
  final String userId;
  final String cartId;
  final String lineId;
  final int expectedQuantity;
  final int quantity;

  const SetCartItemQuantityParams({
    required this.userId,
    required this.cartId,
    required this.lineId,
    required this.expectedQuantity,
    required this.quantity,
  });
}

class SetCartItemQuantityUsecase
    extends Usecase<Unit, SetCartItemQuantityParams> {
  final CartRepository _repository;

  SetCartItemQuantityUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(SetCartItemQuantityParams params) {
    return _repository.setQuantity(
      userId: params.userId,
      cartId: params.cartId,
      lineId: params.lineId,
      expectedQuantity: params.expectedQuantity,
      quantity: params.quantity,
    );
  }
}
