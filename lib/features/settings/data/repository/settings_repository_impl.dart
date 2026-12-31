import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:bite_food_delivery/features/settings/data/models/app_settings_model.dart';
import 'package:bite_food_delivery/features/settings/domain/entity/app_settings_entity.dart';
import 'package:bite_food_delivery/features/settings/domain/repository/settings_repository.dart';
import 'package:dartz/dartz.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDatasource _localDatasource;

  const SettingsRepositoryImpl(this._localDatasource);

  @override
  Future<Either<Failures, AppSettingsEntity>> getSettings() async {
    try {
      final model = await _localDatasource.getSettings();
      return Right(model.toEntity());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> updateSettings(
    AppSettingsEntity settings,
  ) async {
    try {
      await _localDatasource.updateSettings(
        AppSettingsModel.fromEntity(settings),
      );
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
