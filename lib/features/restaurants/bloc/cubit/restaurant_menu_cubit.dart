import 'package:bite_food_delivery/features/food_items/domain/usecases/get_food_items_usecase.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurant_menu_state.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bloc/bloc.dart';

class RestaurantMenuCubit extends Cubit<RestaurantMenuState> {
  final RestaurantEntity restaurant;
  final GetFoodItemsUsecase _getFoodItems;
  bool _loading = false;

  RestaurantMenuCubit(this.restaurant, this._getFoodItems)
    : super(const RestaurantMenuState());

  Future<void> load() async {
    if (_loading) return;
    _loading = true;
    emit(state.copyWith(loading: true, failed: false));
    try {
      final result = await _getFoodItems(restaurant.id);
      if (isClosed) return;
      result.fold(
        (_) => emit(state.copyWith(loading: false, failed: true)),
        (items) => emit(
          state.copyWith(
            items: List.unmodifiable(
              items.where((i) => i.restaurantId == restaurant.id),
            ),
            loading: false,
            failed: false,
          ),
        ),
      );
    } finally {
      _loading = false;
    }
  }

  void selectCategory(String category) {
    if (category.isNotEmpty && !state.categories.contains(category)) return;
    emit(state.copyWith(selectedCategory: category));
  }
}
