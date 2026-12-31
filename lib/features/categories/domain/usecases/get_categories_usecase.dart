import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/categories/domain/entity/category_entity.dart';
import 'package:bite_food_delivery/features/categories/domain/repository/categories_repository.dart';
import 'package:dartz/dartz.dart';

class GetCategoriesUsecase extends Usecase<List<CategoryEntity>, NoParams> {
  final CategoriesRepository _repository;

  GetCategoriesUsecase(this._repository);

  @override
  Future<Either<Failures, List<CategoryEntity>>> call(NoParams params) {
    return _repository.loadCategories();
  }
}
