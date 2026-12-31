import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_spotlight_carousel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeSpotlightSection extends StatelessWidget {
  const HomeSpotlightSection({super.key});

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: context.contentInsets(bottom: 14),
    sliver: SliverToBoxAdapter(
      child: HomeHeroEntrance(
        delayFraction: 0.22,
        offsetY: 26,
        child: BlocBuilder<RestaurantsCubit, RestaurantsState>(
          builder: (context, state) {
            final featured = state.maybeWhen(
              loaded: (_, _, _) =>
                  (List<RestaurantEntity>.from(state.openRestaurants)
                        ..sort((a, b) {
                          final byRating = b.rating.compareTo(a.rating);
                          return byRating != 0
                              ? byRating
                              : a.deliveryTime.compareTo(b.deliveryTime);
                        }))
                      .take(4)
                      .toList(),
              orElse: () => const <RestaurantEntity>[],
            );
            return HomeSpotlightCarousel(restaurants: featured);
          },
        ),
      ),
    ),
  );
}
