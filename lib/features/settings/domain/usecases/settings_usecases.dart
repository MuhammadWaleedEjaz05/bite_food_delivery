import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/settings/domain/entity/app_settings_entity.dart';
import 'package:bite_food_delivery/features/settings/domain/repository/settings_repository.dart';
import 'package:dartz/dartz.dart';

class GetSettingsUsecase extends Usecase<AppSettingsEntity, NoParams> {
  final SettingsRepository _repository;
  GetSettingsUsecase(this._repository);

  @override
  Future<Either<Failures, AppSettingsEntity>> call(NoParams params) =>
      _repository.getSettings();
}

class UpdateSettingsUsecase extends Usecase<Unit, AppSettingsEntity> {
  final SettingsRepository _repository;
  UpdateSettingsUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(AppSettingsEntity settings) =>
      _repository.updateSettings(settings);
}
