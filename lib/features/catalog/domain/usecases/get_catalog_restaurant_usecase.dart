import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/catalog/domain/repository/catalog_repository.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:dartz/dartz.dart';

class GetCatalogRestaurantUsecase extends Usecase<RestaurantEntity?, String> {
  final CatalogRepository _repository;

  GetCatalogRestaurantUsecase(this._repository);

  @override
  Future<Either<Failures, RestaurantEntity?>> call(String id) {
    return _repository.getRestaurant(id);
  }
}
