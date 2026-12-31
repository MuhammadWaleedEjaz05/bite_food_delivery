import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/catalog/data/datasources/catalog_remote_datasource.dart';
import 'package:bite_food_delivery/features/catalog/domain/repository/catalog_repository.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDatasource _remoteDatasource;

  const CatalogRepositoryImpl(this._remoteDatasource);

  @override
  Future<Either<Failures, RestaurantEntity?>> getRestaurant(String id) async {
    try {
      final model = await _remoteDatasource.getRestaurant(id);
      return Right(model?.toEntity());
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'catalog_unavailable'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, FoodItemEntity?>> getFood(String id) async {
    try {
      final model = await _remoteDatasource.getFood(id);
      return Right(model?.toEntity());
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'catalog_unavailable'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
