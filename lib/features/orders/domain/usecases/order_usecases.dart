import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/orders/domain/repository/order_repository.dart';
import 'package:dartz/dartz.dart';

class WatchActiveOrderUsecase extends StreamUsecase<OrderEntity, String> {
  final OrderRepository _repository;
  WatchActiveOrderUsecase(this._repository);

  @override
  Stream<Either<Failures, OrderEntity>> call(String orderId) =>
      _repository.watchActiveOrder(orderId);
}

class WatchOrderHistoryUsecase
    extends StreamUsecase<List<OrderEntity>, String> {
  final OrderRepository _repository;
  WatchOrderHistoryUsecase(this._repository);

  @override
  Stream<Either<Failures, List<OrderEntity>>> call(String userId) =>
      _repository.watchOrderHistory(userId);
}

class GetOrderByIdUsecase extends Usecase<OrderEntity?, String> {
  final OrderRepository _repository;
  GetOrderByIdUsecase(this._repository);

  @override
  Future<Either<Failures, OrderEntity?>> call(String orderId) =>
      _repository.getOrderById(orderId);
}

class ClearOrderHistoryUsecase extends Usecase<Unit, String> {
  final OrderRepository _repository;
  ClearOrderHistoryUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(String userId) =>
      _repository.clearOrderHistory(userId);
}

class UpdateOrderStatusParams {
  final String orderId;
  final OrderStatus newStatus;
  const UpdateOrderStatusParams(this.orderId, this.newStatus);
}

class UpdateOrderStatusUsecase
    extends Usecase<OrderEntity, UpdateOrderStatusParams> {
  final OrderRepository _repository;
  UpdateOrderStatusUsecase(this._repository);

  @override
  Future<Either<Failures, OrderEntity>> call(UpdateOrderStatusParams params) =>
      _repository.updateOrderStatus(params.orderId, params.newStatus);
}

class CancelOrderUsecase extends Usecase<OrderEntity, String> {
  final OrderRepository _repository;
  CancelOrderUsecase(this._repository);

  @override
  Future<Either<Failures, OrderEntity>> call(String orderId) =>
      _repository.cancelOrder(orderId);
}

class ReorderFromHistoryParams {
  final String orderId;
  final String userId;
  const ReorderFromHistoryParams(this.orderId, this.userId);
}

class ReorderFromHistoryUsecase
    extends Usecase<String, ReorderFromHistoryParams> {
  final OrderRepository _repository;
  ReorderFromHistoryUsecase(this._repository);

  @override
  Future<Either<Failures, String>> call(ReorderFromHistoryParams params) =>
      _repository.reorderFromHistory(params.orderId, params.userId);
}
