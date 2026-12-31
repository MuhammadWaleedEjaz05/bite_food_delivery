import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/notifications/bloc/cubit/notifications_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/states/order_state.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/orders/domain/repository/order_repository.dart';
import 'package:bite_food_delivery/features/orders/domain/usecases/order_usecases.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderCubit extends Cubit<OrderState> {
  final NotificationsCubit _notificationsCubit;
  final OrderRepository _repository;
  final WatchActiveOrderUsecase _watchActiveOrder;
  final WatchOrderHistoryUsecase _watchOrderHistory;
  final GetOrderByIdUsecase _getOrderById;
  final ClearOrderHistoryUsecase _clearOrderHistory;
  final UpdateOrderStatusUsecase _updateOrderStatus;
  final CancelOrderUsecase _cancelOrder;
  final ReorderFromHistoryUsecase _reorderFromHistory;

  OrderCubit({
    required NotificationsCubit notificationsCubit,
    required OrderRepository repository,
    required WatchActiveOrderUsecase watchActiveOrder,
    required WatchOrderHistoryUsecase watchOrderHistory,
    required GetOrderByIdUsecase getOrderById,
    required ClearOrderHistoryUsecase clearOrderHistory,
    required UpdateOrderStatusUsecase updateOrderStatus,
    required CancelOrderUsecase cancelOrder,
    required ReorderFromHistoryUsecase reorderFromHistory,
  }) : _notificationsCubit = notificationsCubit,
       _repository = repository,
       _watchActiveOrder = watchActiveOrder,
       _watchOrderHistory = watchOrderHistory,
       _getOrderById = getOrderById,
       _clearOrderHistory = clearOrderHistory,
       _updateOrderStatus = updateOrderStatus,
       _cancelOrder = cancelOrder,
       _reorderFromHistory = reorderFromHistory,
       super(const OrderState.initial());

  int _loadGeneration = 0;
  OrderEntity? _activeOrder;
  OrderEntity? _inspectedOrder;
  OrderEntity? get activeOrder => _activeOrder;
  OrderEntity? get trackedOrder => _inspectedOrder ?? _activeOrder;
  bool get hasActiveOrder =>
      _activeOrder != null &&
      _activeOrder!.orderStatus != OrderStatus.delivered &&
      _activeOrder!.orderStatus != OrderStatus.cancelled;

  StreamSubscription<Either<Failures, OrderEntity>>? _activeOrderSubscription;
  StreamSubscription<Either<Failures, List<OrderEntity>>>?
  _orderHistorySubscription;

  void _listenToActiveOrder(String orderId) {
    _activeOrderSubscription?.cancel();
    _activeOrderSubscription = _watchActiveOrder(orderId).listen((result) {
      if (isClosed) return;
      result.fold(
        (failure) => emit(OrderState.error(failure.message)),
        (updatedOrder) {
          if (_activeOrder?.orderId != orderId ||
              updatedOrder.userId != _repository.currentUserId) {
            return;
          }
          if (_activeOrder == null ||
              _activeOrder!.orderStatus != updatedOrder.orderStatus) {
            if (updatedOrder.orderStatus == OrderStatus.delivered) {
              _notificationsCubit.notifyOrderStatusChanged(updatedOrder);
              _activeOrder = null;
              _repository.clearSavedActiveOrder();
              _activeOrderSubscription?.cancel();
              _activeOrderSubscription = null;
              emit(OrderState.activeDelivered(updatedOrder));
            } else if (updatedOrder.orderStatus == OrderStatus.cancelled) {
              _notificationsCubit.notifyOrderStatusChanged(updatedOrder);
              _activeOrder = null;
              _repository.clearSavedActiveOrder();
              _activeOrderSubscription?.cancel();
              _activeOrderSubscription = null;
              emit(OrderState.cancelled(updatedOrder));
            } else {
              if (_activeOrder != null) {
                _notificationsCubit.notifyOrderStatusChanged(updatedOrder);
              }
              _activeOrder = updatedOrder;
              _repository.saveActiveOrder(updatedOrder);
              emit(OrderState.activeUpdated(updatedOrder));
            }
          }
        },
      );
    });
  }

  void clearInspectedOrder() {
    if (_inspectedOrder == null) return;
    _inspectedOrder = null;
    if (!isClosed) {
      final active = _activeOrder;
      emit(active != null ? OrderState.placed(active) : const OrderState.initial());
    }
  }

  void clearSession() {
    ++_loadGeneration;
    _activeOrderSubscription?.cancel();
    _activeOrderSubscription = null;
    _orderHistorySubscription?.cancel();
    _orderHistorySubscription = null;
    _activeOrder = null;
    _inspectedOrder = null;
    _repository.clearSavedActiveOrder();
    if (!isClosed) emit(const OrderState.initial());
  }

  Future<void> loadOrderById(String orderId, {bool notifyPlaced = false}) async {
    final generation = ++_loadGeneration;
    final userId = _repository.currentUserId;
    if (userId == null || isClosed) return;
    final result = await _getOrderById(orderId);
    if (isClosed ||
        generation != _loadGeneration ||
        _repository.currentUserId != userId) {
      return;
    }
    await result.fold((_) async {}, (order) async {
      if (order == null || order.userId != userId) return;
      final isDone =
          order.orderStatus == OrderStatus.delivered ||
          order.orderStatus == OrderStatus.cancelled;
      if (isDone) {
        _inspectedOrder = order;
        if (_activeOrder?.orderId == order.orderId) {
          await _activeOrderSubscription?.cancel();
          _activeOrderSubscription = null;
          _activeOrder = null;
          await _repository.clearSavedActiveOrder();
        }
        if (isClosed ||
            generation != _loadGeneration ||
            _repository.currentUserId != userId) {
          return;
        }
        emit(OrderState.placed(order));
        return;
      }
      _inspectedOrder = null;
      _activeOrder = order;
      await _repository.saveActiveOrder(order);
      if (notifyPlaced && order.orderStatus == OrderStatus.received) {
        await _notificationsCubit.notifyOrderPlaced(order);
      }
      if (isClosed ||
          generation != _loadGeneration ||
          _repository.currentUserId != userId) {
        return;
      }
      emit(OrderState.placed(order));
      _listenToActiveOrder(order.orderId);
    });
  }

  Future<void> loadActiveOrder() async {
    final generation = ++_loadGeneration;
    final result = await _repository.getSavedActiveOrder();
    if (isClosed || generation != _loadGeneration) return;
    await result.fold((_) async {}, (order) async {
      if (order == null) return;
      if (order.userId == _repository.currentUserId &&
          order.orderStatus != OrderStatus.cancelled &&
          order.orderStatus != OrderStatus.delivered) {
        _activeOrder = order;
        emit(OrderState.placed(order));
        _listenToActiveOrder(order.orderId);
      } else {
        await _repository.clearSavedActiveOrder();
      }
    });
  }

  Future<void> clearActiveOrder() async {
    _activeOrderSubscription?.cancel();
    _activeOrderSubscription = null;
    _activeOrder = null;
    _inspectedOrder = null;
    await _repository.clearSavedActiveOrder();
    if (isClosed) return;
    emit(const OrderState.initial());
  }

  void loadOrderHistory(String userId) {
    emit(const OrderState.loading());
    _orderHistorySubscription?.cancel();
    _orderHistorySubscription = _watchOrderHistory(userId).listen((result) {
      if (isClosed) return;
      result.fold(
        (failure) => emit(OrderState.error(failure.message)),
        (orders) => emit(OrderState.historyLoaded(orders)),
      );
    });
  }

  void stopListeningToOrderHistory() {
    _orderHistorySubscription?.cancel();
    _orderHistorySubscription = null;
  }

  Future<void> clearOrderHistory(String userId) async {
    emit(const OrderState.loading());
    final result = await _clearOrderHistory(userId);
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(OrderState.error(failure.message)),
      (_) async {
        _activeOrderSubscription?.cancel();
        _activeOrderSubscription = null;
        _activeOrder = null;
        _inspectedOrder = null;
        await _repository.clearSavedActiveOrder();
        if (isClosed) return;
        emit(const OrderState.historyLoaded([]));
      },
    );
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus newStatus) async {
    emit(const OrderState.loading());
    final result = await _updateOrderStatus(
      UpdateOrderStatusParams(orderId, newStatus),
    );
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(OrderState.error(failure.message)),
      (updatedOrder) async {
        if (_activeOrder?.orderId == orderId) {
          if (newStatus == OrderStatus.delivered ||
              newStatus == OrderStatus.cancelled) {
            _activeOrderSubscription?.cancel();
            _activeOrderSubscription = null;
            _activeOrder = null;
            await _repository.clearSavedActiveOrder();
          } else {
            _activeOrder = updatedOrder;
            await _repository.saveActiveOrder(updatedOrder);
          }
        }
        if (isClosed) return;
        emit(OrderState.statusUpdated(updatedOrder));
      },
    );
  }

  Future<void> cancelOrder(String orderId) async {
    emit(const OrderState.loading());
    final result = await _cancelOrder(orderId);
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(OrderState.error(failure.message)),
      (cancelledOrder) async {
        if (_activeOrder?.orderId == orderId) {
          _activeOrderSubscription?.cancel();
          _activeOrderSubscription = null;
          _activeOrder = null;
          await _repository.clearSavedActiveOrder();
        }
        await _notificationsCubit.notifyOrderStatusChanged(cancelledOrder);
        if (isClosed) return;
        emit(OrderState.cancelled(cancelledOrder));
        final uid = _repository.currentUserId;
        if (uid != null) loadOrderHistory(uid);
      },
    );
  }

  Future<void> reorderFromHistory(String orderId, String userId) async {
    emit(const OrderState.loading());
    final result = await _reorderFromHistory(
      ReorderFromHistoryParams(orderId, userId),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(OrderState.error(failure.message)),
      (cartID) {
        emit(OrderState.reorderLoaded(cartID));
        final uid = _repository.currentUserId;
        if (uid != null) loadOrderHistory(uid);
      },
    );
  }

  @override
  Future<void> close() {
    _activeOrderSubscription?.cancel();
    _orderHistorySubscription?.cancel();
    return super.close();
  }
}
