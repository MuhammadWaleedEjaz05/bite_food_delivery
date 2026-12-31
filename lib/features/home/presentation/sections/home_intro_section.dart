import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_intro.dart';

class HomeIntroSection extends StatelessWidget {
  const HomeIntroSection({super.key});
  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: context.contentInsets(top: 6, bottom: 14),
    sliver: SliverToBoxAdapter(
      child: BlocBuilder<RestaurantsCubit, RestaurantsState>(
        builder: (context, state) => HomeIntro(
          headline: AppLocalizations.of(context)!.homeHeadline,
          subtitle: AppLocalizations.of(context)!.homeSubtitle,
          openCount: state.whenOrNull(
            loaded: (_, _, _) => state.openRestaurants.length,
          ),
        ),
      ),
    ),
  );
}
