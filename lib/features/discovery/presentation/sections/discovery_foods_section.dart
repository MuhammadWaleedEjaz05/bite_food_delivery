import 'package:bite_food_delivery/features/home/presentation/widgets/home_scroll_reveal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/features/discovery/bloc/cubit/discovery_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/favourites/bloc/cubit/favourite_cubit.dart';
import 'package:bite_food_delivery/widgets/app_section_heading.dart';
import 'package:bite_food_delivery/widgets/app_food_card.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_detail_arguments.dart';
import 'package:bite_food_delivery/features/favourites/presentation/sections/catalog_favourite_section.dart';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';

class DiscoveryFoodsSection extends StatelessWidget {
  const DiscoveryFoodsSection({super.key, this.savedOnly = false});
  final bool savedOnly;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DiscoveryCubit>().state;
    final favourites = context.watch<FavouriteCubit>().state;
    final items = state.foodResults(saved: savedOnly ? favourites.keys : null);
    final t = AppLocalizations.of(context)!;
    if (items.isEmpty || (savedOnly && favourites.userId == null)) {
      return const SliverToBoxAdapter();
    }
    return SliverPadding(
      padding: context.contentInsets(bottom: 24),
      sliver: SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionHeading(title: t.foods),
                12.verticalSpace,
              ],
            ),
          ),
          SliverList.separated(
            itemCount: items.length.clamp(0, state.limit),
            separatorBuilder: (_, _) => 14.verticalSpace,
            itemBuilder: (context, index) {
              final item = items[index];
              final parent = state.byRestaurant[item.restaurantId];
              return HomeScrollReveal(
                key: ValueKey('disc_f_${state.category}_${item.id}_$index'),
                index: index,
                builder: (context, _) => AppStaggeredEntrance(
                  index: index,
                  offset: const Offset(0, 0.08),
                  duration: const Duration(milliseconds: 420),
                  child: AppFoodCard(
                    compact: true,
                    name: item.name,
                    subtitle: parent!.name,
                    price: context.priceLabel(item.price),
                    imageUrl: item.images.firstOrNull ?? '',
                    available: parent.isOpen && item.isAvailable != false,
                    availabilityLabel: t.itemUnavailable,
                    favouriteButton: CatalogFavouriteSection(
                      id: item.id,
                      food: true,
                      initialValue: false,
                    ),
                    onTap: () => AppNavigation.push(
                      context,
                      '/food_item_screen',
                      arguments: FoodDetailArguments(
                        item: item,
                        restaurantName: parent.name,
                        restaurantOpen: parent.isOpen,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
