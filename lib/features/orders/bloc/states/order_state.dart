import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_state.freezed.dart';

@freezed
abstract class OrderState with _$OrderState {
  const factory OrderState.initial() = _OrderInitial;
  const factory OrderState.loading() = _OrderLoading;
  const factory OrderState.placed(OrderEntity order) = _OrderPlaced;
  const factory OrderState.error(String message) = _OrderError;
  const factory OrderState.historyLoaded(List<OrderEntity> orders) =
      _OrderHistoryLoaded;
  const factory OrderState.statusUpdated(OrderEntity order) =
      _OrderStatusUpdated;
  const factory OrderState.activeUpdated(OrderEntity order) =
      _ActiveOrderUpdated;
  const factory OrderState.activeDelivered(OrderEntity order) =
      _ActiveOrderDelivered;
  const factory OrderState.cancelled(OrderEntity order) = _OrderCancelled;
  const factory OrderState.reorderLoaded(String cartID) = _ReorderLoaded;
}
