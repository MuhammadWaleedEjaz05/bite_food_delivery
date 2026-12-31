import 'package:dartz/dartz.dart';
import 'package:bite_food_delivery/core/errors/failures.dart';

abstract class Usecase<T, Params> {
  Future<Either<Failures, T>> call(Params params);
}

abstract class StreamUsecase<T, Params> {
  Stream<Either<Failures, T>> call(Params params);
}

class NoParams {
  const NoParams();
}
