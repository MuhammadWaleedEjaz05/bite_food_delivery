import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class NotificationRepository {
  Stream<Either<Failures, List<NotificationEntity>>> watchNotifications(
    String userId,
  );
  Future<Either<Failures, Unit>> addNotification(
    NotificationEntity notification,
  );
  Future<Either<Failures, Unit>> markAsRead(String notificationId);
  Future<Either<Failures, Unit>> markAllAsRead(String userId);
  Future<Either<Failures, Unit>> deleteNotification(String notificationId);
  Future<bool> areNotificationsEnabled();
}
