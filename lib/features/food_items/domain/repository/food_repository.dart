import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class FoodRepository {
  Future<Either<Failures, List<FoodItemEntity>>> loadItems({
    String? restaurantId,
  });
}
