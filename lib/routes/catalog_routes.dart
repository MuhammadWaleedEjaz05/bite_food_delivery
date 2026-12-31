import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurant_menu_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/pages/restaurant_screen.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/pages/catalog_unavailable_screen.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_detail_arguments.dart';
import 'package:bite_food_delivery/features/food_items/bloc/cubit/food_details_cubit.dart';
import 'package:bite_food_delivery/features/food_items/presentation/pages/food_item_screen.dart';

abstract final class CatalogRoutes {
  static Widget restaurant(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! RestaurantEntity) return const CatalogUnavailableScreen();
    return BlocProvider(
      create: (_) => Di.sl<RestaurantMenuCubit>(param1: args)..load(),
      child: const RestaurantScreen(),
    );
  }

  static Widget food(BuildContext context) {
    final raw = ModalRoute.of(context)?.settings.arguments;
    final args = raw is FoodDetailArguments
        ? raw
        : raw is Map &&
              raw['foodItem'] is FoodItemEntity &&
              raw['restaurantName'] is String
        ? FoodDetailArguments(
            item: raw['foodItem'] as FoodItemEntity,
            restaurantName: raw['restaurantName'] as String,
          )
        : null;
    if (args == null) return const CatalogUnavailableScreen();
    return BlocProvider(
      create: (_) => Di.sl<FoodDetailsCubit>(param1: args),
      child: const FoodItemScreen(),
    );
  }
}
