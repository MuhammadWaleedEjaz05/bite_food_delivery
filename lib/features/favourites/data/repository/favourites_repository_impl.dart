import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/favourites/data/datasources/favourites_remote_datasource.dart';
import 'package:bite_food_delivery/features/favourites/domain/repository/favourites_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class FavouritesRepositoryImpl implements FavouritesRepository {
  final FavouritesRemoteDatasource _remoteDatasource;

  const FavouritesRepositoryImpl(this._remoteDatasource);

  @override
  Stream<Either<Failures, Set<String>>> watch(String userId) {
    return _remoteDatasource
        .watch(userId)
        .map<Either<Failures, Set<String>>>(Right.new)
        .transform(
          StreamTransformer<
            Either<Failures, Set<String>>,
            Either<Failures, Set<String>>
          >.fromHandlers(
            handleError: (error, _, sink) {
              if (error is FirebaseException) {
                sink.add(
                  Left(DatabaseFailure(error.message ?? 'favourites_failed')),
                );
              } else {
                sink.add(Left(DatabaseFailure(error.toString())));
              }
            },
          ),
        );
  }

  @override
  Future<Either<Failures, Unit>> set(
    String userId,
    String key,
    bool selected,
  ) async {
    try {
      await _remoteDatasource.set(userId, key, selected);
      return const Right(unit);
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'favourites_failed'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
