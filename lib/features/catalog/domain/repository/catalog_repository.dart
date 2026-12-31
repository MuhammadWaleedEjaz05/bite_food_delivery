import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class CatalogRepository {
  Future<Either<Failures, RestaurantEntity?>> getRestaurant(String id);
  Future<Either<Failures, FoodItemEntity?>> getFood(String id);
}
