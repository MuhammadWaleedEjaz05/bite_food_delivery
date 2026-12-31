import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:bite_food_delivery/features/notifications/domain/repository/notification_repository.dart';
import 'package:dartz/dartz.dart';

class WatchNotificationsUsecase
    extends StreamUsecase<List<NotificationEntity>, String> {
  final NotificationRepository _repository;
  WatchNotificationsUsecase(this._repository);

  @override
  Stream<Either<Failures, List<NotificationEntity>>> call(String userId) =>
      _repository.watchNotifications(userId);
}

class AddNotificationUsecase extends Usecase<Unit, NotificationEntity> {
  final NotificationRepository _repository;
  AddNotificationUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(NotificationEntity notification) =>
      _repository.addNotification(notification);
}

class MarkNotificationReadUsecase extends Usecase<Unit, String> {
  final NotificationRepository _repository;
  MarkNotificationReadUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(String notificationId) =>
      _repository.markAsRead(notificationId);
}

class MarkAllNotificationsReadUsecase extends Usecase<Unit, String> {
  final NotificationRepository _repository;
  MarkAllNotificationsReadUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(String userId) =>
      _repository.markAllAsRead(userId);
}

class DeleteNotificationUsecase extends Usecase<Unit, String> {
  final NotificationRepository _repository;
  DeleteNotificationUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(String notificationId) =>
      _repository.deleteNotification(notificationId);
}
