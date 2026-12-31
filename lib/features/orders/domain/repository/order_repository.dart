import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class OrderRepository {
  String? get currentUserId;
  Stream<Either<Failures, OrderEntity>> watchActiveOrder(String orderId);
  Stream<Either<Failures, List<OrderEntity>>> watchOrderHistory(String userId);
  Future<Either<Failures, OrderEntity?>> getOrderById(String orderId);
  Future<Either<Failures, OrderEntity?>> getSavedActiveOrder();
  Future<Either<Failures, Unit>> saveActiveOrder(OrderEntity order);
  Future<Either<Failures, Unit>> clearSavedActiveOrder();
  Future<Either<Failures, Unit>> clearOrderHistory(String userId);
  Future<Either<Failures, OrderEntity>> updateOrderStatus(
    String orderId,
    OrderStatus newStatus,
  );
  Future<Either<Failures, OrderEntity>> cancelOrder(String orderId);
  Future<Either<Failures, String>> reorderFromHistory(
    String orderId,
    String userId,
  );
}
