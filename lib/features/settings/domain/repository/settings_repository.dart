import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/settings/domain/entity/app_settings_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class SettingsRepository {
  Future<Either<Failures, AppSettingsEntity>> getSettings();
  Future<Either<Failures, Unit>> updateSettings(AppSettingsEntity settings);
}
