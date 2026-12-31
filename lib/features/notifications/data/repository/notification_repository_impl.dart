import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/notifications/data/datasources/notification_datasource.dart';
import 'package:bite_food_delivery/features/notifications/data/models/notification_model.dart';
import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:bite_food_delivery/features/notifications/domain/repository/notification_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDatasource _remote;
  final NotificationLocalDatasource _local;

  const NotificationRepositoryImpl(this._remote, this._local);

  @override
  Stream<Either<Failures, List<NotificationEntity>>> watchNotifications(
    String userId,
  ) {
    return _remote
        .watchNotifications(userId)
        .map<Either<Failures, List<NotificationEntity>>>(
          (models) => Right(models.map((m) => m.toEntity()).toList()),
        )
        .transform(
          StreamTransformer<
            Either<Failures, List<NotificationEntity>>,
            Either<Failures, List<NotificationEntity>>
          >.fromHandlers(
            handleError: (error, _, sink) {
              if (error is FirebaseException) {
                sink.add(
                  Left(
                    DatabaseFailure(
                      error.message ?? 'Failed to load notifications',
                    ),
                  ),
                );
              } else {
                sink.add(Left(DatabaseFailure(error.toString())));
              }
            },
          ),
        );
  }

  @override
  Future<Either<Failures, Unit>> addNotification(
    NotificationEntity notification,
  ) async {
    try {
      await _remote.addNotification(NotificationModel.fromEntity(notification));
      return const Right(unit);
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'Failed to add notification'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> markAsRead(String notificationId) async {
    try {
      await _remote.markAsRead(notificationId);
      return const Right(unit);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> markAllAsRead(String userId) async {
    try {
      await _remote.markAllAsRead(userId);
      return const Right(unit);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> deleteNotification(
    String notificationId,
  ) async {
    try {
      await _remote.deleteNotification(notificationId);
      return const Right(unit);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<bool> areNotificationsEnabled() => _local.areNotificationsEnabled();
}
