import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/app_update/domain/entity/app_update_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class AppUpdateRepository {
  Future<Either<Failures, AppUpdateEntity>> checkForUpdate();
}
