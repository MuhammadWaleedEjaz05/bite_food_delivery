import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/favourites/domain/repository/favourites_repository.dart';
import 'package:dartz/dartz.dart';

class SetFavouriteParams {
  final String userId;
  final String key;
  final bool selected;

  const SetFavouriteParams({
    required this.userId,
    required this.key,
    required this.selected,
  });
}

class SetFavouriteUsecase extends Usecase<Unit, SetFavouriteParams> {
  final FavouritesRepository _repository;

  SetFavouriteUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(SetFavouriteParams params) {
    return _repository.set(params.userId, params.key, params.selected);
  }
}
