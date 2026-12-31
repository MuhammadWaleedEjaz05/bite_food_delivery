import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/services/firebase/fcm_initialize.dart';
import 'package:bite_food_delivery/features/notifications/bloc/states/notifications_state.dart';
import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:bite_food_delivery/features/notifications/domain/repository/notification_repository.dart';
import 'package:bite_food_delivery/features/notifications/domain/usecases/notification_usecases.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final WatchNotificationsUsecase _watchNotifications;
  final AddNotificationUsecase _addNotification;
  final MarkNotificationReadUsecase _markAsRead;
  final MarkAllNotificationsReadUsecase _markAllAsRead;
  final DeleteNotificationUsecase _deleteNotification;
  final NotificationRepository _repository;

  NotificationsCubit({
    required WatchNotificationsUsecase watchNotifications,
    required AddNotificationUsecase addNotification,
    required MarkNotificationReadUsecase markAsRead,
    required MarkAllNotificationsReadUsecase markAllAsRead,
    required DeleteNotificationUsecase deleteNotification,
    required NotificationRepository repository,
  }) : _watchNotifications = watchNotifications,
       _addNotification = addNotification,
       _markAsRead = markAsRead,
       _markAllAsRead = markAllAsRead,
       _deleteNotification = deleteNotification,
       _repository = repository,
       super(const NotificationsState.initial());

  StreamSubscription<Either<Failures, List<NotificationEntity>>>? _subscription;
  final Set<String> _notifiedPlacedOrderIds = {};

  void clearSession() {
    _subscription?.cancel();
    _subscription = null;
    _notifiedPlacedOrderIds.clear();
    if (!isClosed) emit(const NotificationsState.initial());
  }

  void loadNotifications(String userId) {
    emit(const NotificationsState.loading());
    _subscription?.cancel();
    _subscription = _watchNotifications(userId).listen(
      (result) {
        if (isClosed) return;
        result.fold(
          (failure) => emit(NotificationsState.error(failure.message)),
          (notifications) => emit(NotificationsState.loaded(notifications)),
        );
      },
      onError: (Object error) {
        if (!isClosed) emit(NotificationsState.error(error.toString()));
      },
    );
  }

  Future<void> notifyOrderPlaced(OrderEntity order) async {
    if (!_notifiedPlacedOrderIds.add(order.orderId)) return;
    final shortId = order.orderId.length > 8
        ? order.orderId.substring(0, 8)
        : order.orderId;
    final notification = NotificationEntity(
      userId: order.userId,
      title: 'Order Placed',
      body: 'Your order #$shortId has been placed successfully',
      type: 'order_placed',
      orderId: order.orderId,
    );
    await _addNotification(notification);
    if (await _repository.areNotificationsEnabled()) {
      await NotificationService.instance.showNotification(
        title: notification.title,
        body: notification.body,
      );
    }
  }

  Future<void> notifyOrderStatusChanged(OrderEntity order) async {
    final notification = NotificationEntity(
      userId: order.userId,
      title: _titleForStatus(order.orderStatus),
      body: _bodyForStatus(order),
      type: 'order_${order.orderStatus.name}',
      orderId: order.orderId,
    );
    await _addNotification(notification);
    if (await _repository.areNotificationsEnabled()) {
      await NotificationService.instance.showNotification(
        title: notification.title,
        body: notification.body,
      );
    }
  }

  Future<void> markAsRead(String notificationId, String userId) async {
    await _markAsRead(notificationId);
  }

  Future<void> markAllAsRead(String userId) async {
    await _markAllAsRead(userId);
  }

  Future<void> deleteNotification(String notificationId) async {
    await _deleteNotification(notificationId);
  }

  String _titleForStatus(OrderStatus status) => switch (status) {
    OrderStatus.received => 'Order Received',
    OrderStatus.preparing => 'Order Preparing',
    OrderStatus.dispatched => 'Out for Delivery',
    OrderStatus.delivered => 'Order Delivered',
    OrderStatus.cancelled => 'Order Cancelled',
  };

  String _bodyForStatus(OrderEntity order) {
    final shortId = order.orderId.length > 8
        ? order.orderId.substring(0, 8)
        : order.orderId;
    return switch (order.orderStatus) {
      OrderStatus.received =>
        'Your order #$shortId has been received by the restaurant.',
      OrderStatus.preparing =>
        'The kitchen is now preparing your delicious food (#$shortId).',
      OrderStatus.dispatched =>
        'The courier is on the way with your food (#$shortId)!',
      OrderStatus.delivered =>
        'Your order #$shortId has been delivered. Enjoy your meal!',
      OrderStatus.cancelled => 'Your order #$shortId was cancelled.',
    };
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
