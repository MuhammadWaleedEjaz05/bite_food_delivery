import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurant_menu_state.freezed.dart';

@freezed
abstract class RestaurantMenuState with _$RestaurantMenuState {
  const RestaurantMenuState._();

  const factory RestaurantMenuState({
    @Default(<FoodItemEntity>[]) List<FoodItemEntity> items,
    @Default('') String selectedCategory,
    @Default(false) bool loading,
    @Default(false) bool failed,
  }) = _RestaurantMenuState;

  List<String> get categories =>
      items.map((i) => i.category).where((c) => c.isNotEmpty).toSet().toList()
        ..sort();

  List<FoodItemEntity> get visibleItems => selectedCategory.isEmpty
      ? items
      : items.where((i) => i.category == selectedCategory).toList();
}
