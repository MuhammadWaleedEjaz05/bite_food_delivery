import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/discovery/bloc/states/discovery_state.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/food_items/domain/usecases/get_food_items_usecase.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/usecases/get_restaurants_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiscoveryCubit extends Cubit<DiscoveryState> {
  final GetRestaurantsUsecase _getRestaurants;
  final GetFoodItemsUsecase _getFoodItems;
  bool _loading = false;

  DiscoveryCubit({
    required GetRestaurantsUsecase getRestaurants,
    required GetFoodItemsUsecase getFoodItems,
  }) : _getRestaurants = getRestaurants,
       _getFoodItems = getFoodItems,
       super(const DiscoveryState());

  Future<void> load() async {
    if (_loading || isClosed) return;
    _loading = true;
    emit(state.copyWith(loading: true, failed: false));
    try {
      final results = await Future.wait([
        _getRestaurants(const NoParams()),
        _getFoodItems(null),
      ]);
      if (isClosed) return;
      final restaurantsResult =
          results[0] as Either<Failures, List<RestaurantEntity>>;
      final foodsResult = results[1] as Either<Failures, List<FoodItemEntity>>;
      final failed = restaurantsResult.isLeft() || foodsResult.isLeft();
      if (failed) {
        emit(state.copyWith(loading: false, failed: true));
      } else {
        final restaurants = restaurantsResult.getOrElse(() => const []);
        final foods = foodsResult.getOrElse(() => const []);
        emit(
          state.copyWith(
            loading: false,
            loaded: true,
            restaurants: List.unmodifiable(restaurants),
            foods: List.unmodifiable(foods),
          ),
        );
      }
    } finally {
      _loading = false;
    }
  }

  void query(String value) => emit(state.copyWith(query: value, limit: 20));
  void category(String value) =>
      emit(state.copyWith(category: value, limit: 20));
  void kind(DiscoveryKind value) =>
      emit(state.copyWith(kind: value, limit: 20));
  void sort(DiscoverySort value) =>
      emit(state.copyWith(sort: value, limit: 20));
  void toggleOpen() =>
      emit(state.copyWith(openOnly: !state.openOnly, limit: 20));

  void reset() => emit(
    state.copyWith(
      query: '',
      category: '',
      kind: DiscoveryKind.all,
      sort: DiscoverySort.recommended,
      openOnly: false,
      limit: 20,
    ),
  );

  void more() => emit(state.copyWith(limit: state.limit + 20));

  void submit(String value) {
    final normalized = value.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) return;
    emit(
      state.copyWith(
        query: normalized,
        recent: List.unmodifiable(
          [
            normalized,
            ...state.recent.where(
              (e) => e.toLowerCase() != normalized.toLowerCase(),
            ),
          ].take(8),
        ),
        limit: 20,
      ),
    );
  }

  void clearRecent() => emit(state.copyWith(recent: const []));
}
