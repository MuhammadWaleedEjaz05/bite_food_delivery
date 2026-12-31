import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/favourites/bloc/states/favourite_state.dart';
import 'package:bite_food_delivery/features/favourites/domain/usecases/set_favourite_usecase.dart';
import 'package:bite_food_delivery/features/favourites/domain/usecases/watch_favourites_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  final WatchFavouritesUsecase _watchFavourites;
  final SetFavouriteUsecase _setFavourite;

  FavouriteCubit({
    required WatchFavouritesUsecase watchFavourites,
    required SetFavouriteUsecase setFavourite,
  }) : _watchFavourites = watchFavourites,
       _setFavourite = setFavourite,
       super(const FavouriteState());

  StreamSubscription<Either<Failures, Set<String>>>? _subscription;
  int _generation = 0;

  bool selection(String id, FavouriteType type, bool fallback) =>
      state.keys.contains('${type.name}:$id');

  void bindUser(String? userId, {bool retry = false}) {
    if (isClosed || (!retry && state.userId == userId)) return;
    final generation = ++_generation;
    _subscription?.cancel();
    emit(FavouriteState(userId: userId, loading: userId != null));
    if (userId == null) return;
    _subscription = _watchFavourites(userId).listen(
      (result) {
        if (isClosed || generation != _generation) return;
        result.fold(
          (_) => emit(state.copyWith(failed: true, loading: false)),
          (keys) => emit(
            state.copyWith(
              keys: Set.unmodifiable(keys),
              loading: false,
              failed: false,
            ),
          ),
        );
      },
      onError: (Object error) {
        if (isClosed || generation != _generation) return;
        emit(state.copyWith(failed: true, loading: false));
      },
    );
  }

  Future<void> setSelection(String id, FavouriteType type, bool value) async {
    final user = state.userId;
    if (user == null) throw StateError('Sign in required');
    final key = '${type.name}:$id';
    if (state.pending.contains(key)) return;
    final generation = _generation;
    emit(state.copyWith(pending: Set.unmodifiable({...state.pending, key})));
    final result = await _setFavourite(
      SetFavouriteParams(userId: user, key: key, selected: value),
    );
    if (isClosed || generation != _generation) return;
    final nextPending = Set<String>.unmodifiable({...state.pending}..remove(key));
    result.fold(
      (failure) {
        emit(state.copyWith(pending: nextPending));
        throw StateError(failure.message);
      },
      (_) {
        final keys = {...state.keys};
        value ? keys.add(key) : keys.remove(key);
        emit(
          state.copyWith(
            keys: Set.unmodifiable(keys),
            pending: nextPending,
          ),
        );
      },
    );
  }

  @override
  Future<void> close() async {
    ++_generation;
    await _subscription?.cancel();
    return super.close();
  }
}
