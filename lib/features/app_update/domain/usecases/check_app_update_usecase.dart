import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/app_update/domain/entity/app_update_entity.dart';
import 'package:bite_food_delivery/features/app_update/domain/repository/app_update_repository.dart';
import 'package:dartz/dartz.dart';

class CheckAppUpdateUsecase extends Usecase<AppUpdateEntity, NoParams> {
  final AppUpdateRepository _repository;
  CheckAppUpdateUsecase(this._repository);

  @override
  Future<Either<Failures, AppUpdateEntity>> call(NoParams params) =>
      _repository.checkForUpdate();
}
