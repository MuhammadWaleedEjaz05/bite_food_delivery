import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class RestaurantsRepository {
  Future<Either<Failures, List<RestaurantEntity>>> loadRestaurants();
}
