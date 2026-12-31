import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_filter_bar.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_scroll_reveal.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/widgets/app_section_heading.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/widgets/restaurant_card.dart';

class HomeRestaurantsSection extends StatefulWidget {
  const HomeRestaurantsSection({super.key});

  @override
  State<HomeRestaurantsSection> createState() => _HomeRestaurantsSectionState();
}

class _HomeRestaurantsSectionState extends State<HomeRestaurantsSection> {
  HomeRestaurantFilter _filter = HomeRestaurantFilter.all;

  List<RestaurantEntity> _applyFilter(List<RestaurantEntity> source) {
    final copy = List<RestaurantEntity>.from(source);
    switch (_filter) {
      case HomeRestaurantFilter.all:
        return copy;
      case HomeRestaurantFilter.topRated:
        copy.sort((a, b) => b.rating.compareTo(a.rating));
        return copy;
      case HomeRestaurantFilter.fastest:
        copy.sort((a, b) => a.deliveryTime.compareTo(b.deliveryTime));
        return copy;
      case HomeRestaurantFilter.lowFee:
        copy.sort((a, b) => a.deliveryFee.compareTo(b.deliveryFee));
        return copy;
    }
  }

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: context.contentInsets(bottom: 112),
    sliver: SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSectionHeading(
                title: AppLocalizations.of(context)!.openRestaurants,
                actionLabel: AppLocalizations.of(context)!.seeAll,
                onAction: () =>
                    AppNavigation.push(context, '/all_restaurants_screen'),
              ),
              12.verticalSpace,
              HomeFilterBar(
                selected: _filter,
                onSelected: (next) {
                  if (_filter == next) return;
                  setState(() => _filter = next);
                },
              ),
              16.verticalSpace,
            ],
          ),
        ),
        BlocBuilder<RestaurantsCubit, RestaurantsState>(
          builder: (context, state) {
            final strings = AppLocalizations.of(context)!;
            return state.when(
              initial: () =>
                  const SliverToBoxAdapter(child: AppLoadingCard()),
              loading: () =>
                  const SliverToBoxAdapter(child: AppLoadingCard()),
              error: (_) => SliverToBoxAdapter(
                child: AppFeedback(
                  message: strings.catalogLoadFailure,
                  actionLabel: strings.retryAction,
                  onAction: context.read<RestaurantsCubit>().loadRestaurants,
                ),
              ),
              loaded: (_, _, refreshFailed) {
                final items = _applyFilter(state.openRestaurants);
                return SliverMainAxisGroup(
                  slivers: [
                    if (refreshFailed)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: AppFeedback(
                            message: strings.catalogRefreshFailure,
                            actionLabel: strings.retryAction,
                            onAction: context
                                .read<RestaurantsCubit>()
                                .loadRestaurants,
                          ),
                        ),
                      ),
                    if (items.isEmpty)
                      SliverToBoxAdapter(
                        child: AppFeedback(message: strings.noOpenRestaurants),
                      )
                    else
                      SliverList.separated(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final restaurant = items[index];
                          return HomeScrollReveal(
                            key: ValueKey(
                              '${_filter.name}_${restaurant.id}_$index',
                            ),
                            index: index,
                            builder: (context, parallax) =>
                                AppStaggeredEntrance(
                                  index: index,
                                  offset: const Offset(0, 0.08),
                                  duration: const Duration(milliseconds: 420),
                                  child: BiteRestaurantCard(
                                    restaurant: restaurant,
                                    imageParallax: parallax,
                                  ),
                                ),
                          );
                        },
                        separatorBuilder: (_, _) => 18.verticalSpace,
                      ),
                  ],
                );
              },
            );
          },
        ),
      ],
    ),
  );
}
