import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:dartz/dartz.dart';

abstract interface class FavouritesRepository {
  Stream<Either<Failures, Set<String>>> watch(String userId);
  Future<Either<Failures, Unit>> set(String userId, String key, bool selected);
}
