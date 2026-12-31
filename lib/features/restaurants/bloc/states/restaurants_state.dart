import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurants_state.freezed.dart';

@freezed
abstract class RestaurantsState with _$RestaurantsState {
  const RestaurantsState._();

  const factory RestaurantsState.initial() = _RestaurantsInitial;
  const factory RestaurantsState.loading() = _RestaurantsLoading;
  const factory RestaurantsState.loaded({
    required List<RestaurantEntity> restaurants,
    @Default(false) bool refreshing,
    @Default(false) bool refreshFailed,
  }) = _RestaurantsLoaded;
  const factory RestaurantsState.error({required String message}) =
      _RestaurantsError;
}

extension RestaurantsStateX on RestaurantsState {
  List<RestaurantEntity> get openRestaurants => maybeWhen(
    loaded: (restaurants, _, _) =>
        restaurants.where((r) => r.isOpen).toList(growable: false),
    orElse: () => const [],
  );
}
