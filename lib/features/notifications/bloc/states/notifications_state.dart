import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications_state.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _NotificationsInitial;
  const factory NotificationsState.loading() = _NotificationsLoading;
  const factory NotificationsState.loaded(
    List<NotificationEntity> notifications,
  ) = _NotificationsLoaded;
  const factory NotificationsState.error(String message) = _NotificationsError;
}
