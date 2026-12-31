import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/cart/data/datasources/cart_remote_datasource.dart';
import 'package:bite_food_delivery/features/cart/data/models/cart_item_model.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDatasource _remoteDatasource;

  const CartRepositoryImpl(this._remoteDatasource);

  @override
  Stream<Either<Failures, CartEntity?>> watch(String userId) {
    return _remoteDatasource
        .watch(userId)
        .map<Either<Failures, CartEntity?>>((model) => Right(model?.toEntity()))
        .transform(
          StreamTransformer<
            Either<Failures, CartEntity?>,
            Either<Failures, CartEntity?>
          >.fromHandlers(
            handleError: (error, _, sink) {
              if (error is FirebaseException) {
                sink.add(
                  Left(DatabaseFailure(error.message ?? 'cart_update_failed')),
                );
              } else {
                sink.add(Left(DatabaseFailure(error.toString())));
              }
            },
          ),
        );
  }

  @override
  Future<Either<Failures, Unit>> add({
    required String userId,
    required CartItemEntity item,
  }) async {
    try {
      await _remoteDatasource.add(
        userId: userId,
        item: CartItemModel.fromEntity(item),
      );
      return const Right(unit);
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'cart_update_failed'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> setQuantity({
    required String userId,
    required String cartId,
    required String lineId,
    required int expectedQuantity,
    required int quantity,
  }) async {
    try {
      await _remoteDatasource.setQuantity(
        userId: userId,
        cartId: cartId,
        lineId: lineId,
        expectedQuantity: expectedQuantity,
        quantity: quantity,
      );
      return const Right(unit);
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'cart_update_failed'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
