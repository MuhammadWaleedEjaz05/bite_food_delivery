import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/features/restaurants/domain/usecases/get_restaurants_usecase.dart';
import 'package:bloc/bloc.dart';

class RestaurantsCubit extends Cubit<RestaurantsState> {
  final GetRestaurantsUsecase _getRestaurants;
  bool _loading = false;

  RestaurantsCubit(this._getRestaurants)
    : super(const RestaurantsState.initial());

  Future<void> loadRestaurants() async {
    if (_loading) return;
    _loading = true;
    final previousRestaurants = state.whenOrNull(
      loaded: (restaurants, _, _) => restaurants,
    );
    if (previousRestaurants != null) {
      emit(
        RestaurantsState.loaded(
          restaurants: previousRestaurants,
          refreshing: true,
        ),
      );
    } else {
      emit(const RestaurantsState.loading());
    }
    try {
      final result = await _getRestaurants(const NoParams());
      if (isClosed) return;
      result.fold(
        (_) => emit(
          previousRestaurants != null
              ? RestaurantsState.loaded(
                  restaurants: previousRestaurants,
                  refreshFailed: true,
                )
              : const RestaurantsState.error(message: 'catalog_unavailable'),
        ),
        (restaurants) => emit(
          RestaurantsState.loaded(restaurants: List.unmodifiable(restaurants)),
        ),
      );
    } finally {
      _loading = false;
    }
  }

  String getRestaurantNameById(String restaurantId) {
    return state.maybeWhen(
      loaded: (restaurants, _, _) {
        for (final restaurant in restaurants) {
          if (restaurant.id == restaurantId) return restaurant.name;
        }
        return restaurantId;
      },
      orElse: () => restaurantId,
    );
  }
}
