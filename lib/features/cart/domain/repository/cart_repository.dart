import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class CartRepository {
  Stream<Either<Failures, CartEntity?>> watch(String userId);

  Future<Either<Failures, Unit>> add({
    required String userId,
    required CartItemEntity item,
  });

  Future<Either<Failures, Unit>> setQuantity({
    required String userId,
    required String cartId,
    required String lineId,
    required int expectedQuantity,
    required int quantity,
  });
}
