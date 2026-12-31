import 'package:bite_food_delivery/features/categories/domain/entity/category_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_state.freezed.dart';

@freezed
abstract class CategoriesState with _$CategoriesState {
  const factory CategoriesState.initial() = _CategoriesInitial;
  const factory CategoriesState.loading() = _CategoriesLoading;
  const factory CategoriesState.loaded({
    required List<CategoryEntity> categories,
    @Default(false) bool refreshing,
    @Default(false) bool refreshFailed,
  }) = _CategoriesLoaded;
  const factory CategoriesState.error({required String error}) =
      _CategoriesError;
}
