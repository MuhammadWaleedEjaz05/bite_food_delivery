import 'package:bite_food_delivery/features/food_items/bloc/states/food_item_state.dart';
import 'package:bite_food_delivery/features/food_items/domain/usecases/get_food_items_usecase.dart';
import 'package:bloc/bloc.dart';

class FoodItemCubit extends Cubit<FoodItemState> {
  final GetFoodItemsUsecase _getFoodItems;

  FoodItemCubit(this._getFoodItems) : super(const FoodItemState.initial());

  Future<void> loadFoodItem() async {
    emit(const FoodItemState.loading());
    final result = await _getFoodItems(null);
    if (isClosed) return;
    result.fold(
      (_) => emit(const FoodItemState.error(message: 'catalog_unavailable')),
      (items) => emit(FoodItemState.loaded(foodItems: items)),
    );
  }
}
