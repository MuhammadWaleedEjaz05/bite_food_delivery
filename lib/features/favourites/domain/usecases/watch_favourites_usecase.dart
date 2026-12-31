import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/favourites/domain/repository/favourites_repository.dart';
import 'package:dartz/dartz.dart';

class WatchFavouritesUsecase extends StreamUsecase<Set<String>, String> {
  final FavouritesRepository _repository;

  WatchFavouritesUsecase(this._repository);

  @override
  Stream<Either<Failures, Set<String>>> call(String userId) {
    return _repository.watch(userId);
  }
}
