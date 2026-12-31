import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_details_state.freezed.dart';

enum FoodActionResult { idle, added, failed, signInRequired, unavailable }

@freezed
abstract class FoodDetailsState with _$FoodDetailsState {
  const factory FoodDetailsState({
    String? selectedSize,
    @Default(<String>{}) Set<String> flavors,
    @Default(1) int quantity,
    @Default(false) bool submitting,
    @Default(FoodActionResult.idle) FoodActionResult result,
  }) = _FoodDetailsState;
}
