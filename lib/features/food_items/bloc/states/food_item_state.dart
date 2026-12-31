import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_item_state.freezed.dart';

@freezed
abstract class FoodItemState with _$FoodItemState {
  const factory FoodItemState.initial() = _FoodItemInitial;
  const factory FoodItemState.loading() = _FoodItemLoading;
  const factory FoodItemState.loaded({
    required List<FoodItemEntity> foodItems,
  }) = _FoodItemLoaded;
  const factory FoodItemState.error({required String message}) = _FoodItemError;
}
