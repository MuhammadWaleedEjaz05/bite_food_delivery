import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/repository/restaurants_repository.dart';
import 'package:dartz/dartz.dart';

class GetRestaurantsUsecase extends Usecase<List<RestaurantEntity>, NoParams> {
  final RestaurantsRepository _repository;

  GetRestaurantsUsecase(this._repository);

  @override
  Future<Either<Failures, List<RestaurantEntity>>> call(NoParams params) {
    return _repository.loadRestaurants();
  }
}
