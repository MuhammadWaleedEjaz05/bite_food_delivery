import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/food_items/domain/repository/food_repository.dart';
import 'package:dartz/dartz.dart';

class GetFoodItemsUsecase extends Usecase<List<FoodItemEntity>, String?> {
  final FoodRepository _repository;

  GetFoodItemsUsecase(this._repository);

  @override
  Future<Either<Failures, List<FoodItemEntity>>> call(String? restaurantId) {
    return _repository.loadItems(restaurantId: restaurantId);
  }
}
