import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/orders/data/datasources/order_datasource.dart';
import 'package:bite_food_delivery/features/orders/data/models/order_model.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/orders/domain/repository/order_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDatasource _remote;
  final OrderLocalDatasource _local;

  const OrderRepositoryImpl(this._remote, this._local);

  @override
  String? get currentUserId => _remote.currentUserId;

  @override
  Stream<Either<Failures, OrderEntity>> watchActiveOrder(String orderId) {
    return _remote
        .watchActiveOrder(orderId)
        .map<Either<Failures, OrderEntity>>((m) => Right(m.toEntity()))
        .transform(
          StreamTransformer<
            Either<Failures, OrderEntity>,
            Either<Failures, OrderEntity>
          >.fromHandlers(
            handleError: (e, _, sink) => sink.add(
              Left(DatabaseFailure(e.toString())),
            ),
          ),
        );
  }

  @override
  Stream<Either<Failures, List<OrderEntity>>> watchOrderHistory(String userId) {
    return _remote
        .watchOrderHistory(userId)
        .map<Either<Failures, List<OrderEntity>>>(
          (models) => Right(models.map((m) => m.toEntity()).toList()),
        )
        .transform(
          StreamTransformer<
            Either<Failures, List<OrderEntity>>,
            Either<Failures, List<OrderEntity>>
          >.fromHandlers(
            handleError: (e, _, sink) => sink.add(
              Left(DatabaseFailure(e.toString())),
            ),
          ),
        );
  }

  @override
  Future<Either<Failures, OrderEntity?>> getOrderById(String orderId) async {
    try {
      final model = await _remote.getOrderById(orderId);
      return Right(model?.toEntity());
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'Order lookup failed'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, OrderEntity?>> getSavedActiveOrder() async {
    try {
      final model = await _local.getSavedActiveOrder();
      return Right(model?.toEntity());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> saveActiveOrder(OrderEntity order) async {
    try {
      await _local.saveActiveOrder(OrderModel.fromEntity(order));
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> clearSavedActiveOrder() async {
    try {
      await _local.clearSavedActiveOrder();
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> clearOrderHistory(String userId) async {
    try {
      await _remote.clearOrderHistory(userId);
      return const Right(unit);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, OrderEntity>> updateOrderStatus(
    String orderId,
    OrderStatus newStatus,
  ) async {
    try {
      final updated = await _remote.updateOrderStatus(orderId, newStatus);
      return Right(updated.toEntity());
    } on StateError catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, OrderEntity>> cancelOrder(String orderId) async {
    try {
      final cancelled = await _remote.cancelOrder(orderId);
      return Right(cancelled.toEntity());
    } on StateError catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, String>> reorderFromHistory(
    String orderId,
    String userId,
  ) async {
    try {
      return Right(await _remote.reorderFromHistory(orderId, userId));
    } on StateError catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
