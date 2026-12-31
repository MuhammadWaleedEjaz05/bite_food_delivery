import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_restaurant_card.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllRestaurantListSection extends StatelessWidget {
  const AllRestaurantListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<RestaurantsCubit>();

    return SliverPadding(
      padding: context.contentInsets(bottom: 24),
      sliver: BlocBuilder<RestaurantsCubit, RestaurantsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
            loading: () => const SliverToBoxAdapter(child: AppLoadingCard()),
            error: (message) => SliverToBoxAdapter(
              child: AppFeedback(
                message: t.errorStatemessage(message),
                actionLabel: t.retryAction,
                onAction: cubit.loadRestaurants,
              ),
            ),
            loaded: (restaurants, _, _) {
              if (restaurants.isEmpty) {
                return SliverToBoxAdapter(
                  child: AppFeedback(
                    message: t.noRestaurantsFound,
                    icon: Icons.restaurant_outlined,
                  ),
                );
              }

              return SliverList.separated(
                itemCount: restaurants.length,
                separatorBuilder: (_, _) => 16.verticalSpace,
                itemBuilder: (context, index) {
                  final r = restaurants[index];
                  return AppStaggeredEntrance(
                    index: index,
                    child: AppRestaurantCard(
                      name: r.name,
                      imageUrl: r.logoUrl,
                      category: r.isOpen
                          ? r.category
                          : '${r.category} · ${t.itemUnavailable}',
                      rating: r.rating.toStringAsFixed(1),
                      deliveryTime: t.deliveryMinutes(r.deliveryTime.round()),
                      deliveryFee: context.priceLabel(r.deliveryFee),
                      onTap: () => AppNavigation.push(
                        context,
                        '/restaurant_screen',
                        arguments: r,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
