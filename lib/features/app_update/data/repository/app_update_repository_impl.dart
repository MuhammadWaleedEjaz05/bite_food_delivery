import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/app_update/data/datasources/app_update_remote_datasource.dart';
import 'package:bite_food_delivery/features/app_update/domain/entity/app_update_entity.dart';
import 'package:bite_food_delivery/features/app_update/domain/repository/app_update_repository.dart';
import 'package:dartz/dartz.dart';

class AppUpdateRepositoryImpl implements AppUpdateRepository {
  final AppUpdateRemoteDatasource _remoteDatasource;

  const AppUpdateRepositoryImpl(this._remoteDatasource);

  @override
  Future<Either<Failures, AppUpdateEntity>> checkForUpdate() async {
    try {
      return Right(await _remoteDatasource.checkForUpdate());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
