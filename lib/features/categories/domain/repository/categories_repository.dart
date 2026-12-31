import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/categories/domain/entity/category_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class CategoriesRepository {
  Future<Either<Failures, List<CategoryEntity>>> loadCategories();
}
