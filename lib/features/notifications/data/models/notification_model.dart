import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

DateTime _dateFromJson(Object? value) => switch (value) {
  Timestamp t => t.toDate(),
  DateTime d => d,
  String s => DateTime.tryParse(s) ?? DateTime.now(),
  _ => DateTime.now(),
};

@freezed
abstract class NotificationModel with _$NotificationModel {
  const NotificationModel._();

  const factory NotificationModel({
    required String id,
    @Default('') String userId,
    @Default('') String title,
    @Default('') String body,
    @Default('') String type,
    String? orderId,
    @JsonKey(fromJson: _dateFromJson) required DateTime createdAt,
    @Default(false) bool isRead,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  factory NotificationModel.fromEntity(NotificationEntity entity) =>
      NotificationModel(
        id: entity.id,
        userId: entity.userId,
        title: entity.title,
        body: entity.body,
        type: entity.type,
        orderId: entity.orderId,
        createdAt: entity.createdAt,
        isRead: entity.isRead,
      );

  NotificationEntity toEntity() => NotificationEntity(
    id: id,
    userId: userId,
    title: title,
    body: body,
    type: type,
    orderId: orderId,
    createdAt: createdAt,
    isRead: isRead,
  );
}
