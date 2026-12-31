import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/food_items/data/datasources/food_remote_datasource.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/food_items/domain/repository/food_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodRemoteDatasource _remoteDatasource;

  const FoodRepositoryImpl(this._remoteDatasource);

  @override
  Future<Either<Failures, List<FoodItemEntity>>> loadItems({
    String? restaurantId,
  }) async {
    try {
      final models = await _remoteDatasource.loadItems(
        restaurantId: restaurantId,
      );
      return Right(List.unmodifiable(models.map((m) => m.toEntity())));
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'catalog_unavailable'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
