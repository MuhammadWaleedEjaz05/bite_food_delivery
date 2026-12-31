import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/catalog/domain/repository/catalog_repository.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:dartz/dartz.dart';

class GetCatalogFoodUsecase extends Usecase<FoodItemEntity?, String> {
  final CatalogRepository _repository;

  GetCatalogFoodUsecase(this._repository);

  @override
  Future<Either<Failures, FoodItemEntity?>> call(String id) {
    return _repository.getFood(id);
  }
}
