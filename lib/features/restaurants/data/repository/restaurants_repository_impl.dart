import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/restaurants/data/datasources/restaurants_remote_datasource.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/repository/restaurants_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class RestaurantsRepositoryImpl implements RestaurantsRepository {
  final RestaurantsRemoteDatasource _remoteDatasource;

  const RestaurantsRepositoryImpl(this._remoteDatasource);

  @override
  Future<Either<Failures, List<RestaurantEntity>>> loadRestaurants() async {
    try {
      final models = await _remoteDatasource.loadRestaurants();
      return Right(List.unmodifiable(models.map((m) => m.toEntity())));
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'catalog_unavailable'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
