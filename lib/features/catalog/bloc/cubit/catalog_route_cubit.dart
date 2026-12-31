import 'package:bite_food_delivery/features/catalog/bloc/states/catalog_route_state.dart';
import 'package:bite_food_delivery/features/catalog/domain/usecases/get_catalog_food_usecase.dart';
import 'package:bite_food_delivery/features/catalog/domain/usecases/get_catalog_restaurant_usecase.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_detail_arguments.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CatalogRouteCubit extends Cubit<CatalogRouteState> {
  final GetCatalogRestaurantUsecase _getRestaurant;
  final GetCatalogFoodUsecase _getFood;
  bool _loading = false;

  CatalogRouteCubit({
    required GetCatalogRestaurantUsecase getRestaurant,
    required GetCatalogFoodUsecase getFood,
  }) : _getRestaurant = getRestaurant,
       _getFood = getFood,
       super(const CatalogRouteState());

  Future<void> load(String id, {required bool food}) async {
    if (_loading || isClosed) return;
    _loading = true;
    emit(const CatalogRouteState());
    try {
      if (id.isEmpty || id.contains('/')) {
        if (!isClosed) {
          emit(const CatalogRouteState(status: CatalogRouteStatus.missing));
        }
        return;
      }
      if (food) {
        final itemResult = await _getFood(id);
        if (isClosed) return;
        await itemResult.fold(
          (_) async =>
              emit(const CatalogRouteState(status: CatalogRouteStatus.failed)),
          (item) async {
            if (item == null) {
              emit(const CatalogRouteState(status: CatalogRouteStatus.missing));
              return;
            }
            final restaurantResult = await _getRestaurant(item.restaurantId);
            if (isClosed) return;
            restaurantResult.fold(
              (_) => emit(
                const CatalogRouteState(status: CatalogRouteStatus.failed),
              ),
              (restaurant) => emit(
                restaurant == null
                    ? const CatalogRouteState(
                        status: CatalogRouteStatus.missing,
                      )
                    : CatalogRouteState(
                        status: CatalogRouteStatus.ready,
                        food: FoodDetailArguments(
                          item: item,
                          restaurantName: restaurant.name,
                          restaurantOpen: restaurant.isOpen,
                        ),
                      ),
              ),
            );
          },
        );
      } else {
        final restaurantResult = await _getRestaurant(id);
        if (isClosed) return;
        restaurantResult.fold(
          (_) =>
              emit(const CatalogRouteState(status: CatalogRouteStatus.failed)),
          (restaurant) => emit(
            CatalogRouteState(
              status: restaurant == null
                  ? CatalogRouteStatus.missing
                  : CatalogRouteStatus.ready,
              restaurant: restaurant,
            ),
          ),
        );
      }
    } finally {
      _loading = false;
    }
  }
}
