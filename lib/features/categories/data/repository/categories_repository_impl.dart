import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/categories/data/datasources/categories_remote_datasource.dart';
import 'package:bite_food_delivery/features/categories/domain/entity/category_entity.dart';
import 'package:bite_food_delivery/features/categories/domain/repository/categories_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  final CategoriesRemoteDatasource _remoteDatasource;

  const CategoriesRepositoryImpl(this._remoteDatasource);

  @override
  Future<Either<Failures, List<CategoryEntity>>> loadCategories() async {
    try {
      final models = await _remoteDatasource.loadCategories();
      return Right(
        List.unmodifiable(models.map((m) => m.toEntity())),
      );
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'catalog_unavailable'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
