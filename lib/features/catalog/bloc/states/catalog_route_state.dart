import 'package:bite_food_delivery/features/food_items/domain/entity/food_detail_arguments.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_route_state.freezed.dart';

enum CatalogRouteStatus { loading, ready, missing, failed }

@freezed
abstract class CatalogRouteState with _$CatalogRouteState {
  const factory CatalogRouteState({
    @Default(CatalogRouteStatus.loading) CatalogRouteStatus status,
    RestaurantEntity? restaurant,
    FoodDetailArguments? food,
  }) = _CatalogRouteState;
}
