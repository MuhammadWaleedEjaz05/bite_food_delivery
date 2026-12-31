import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_choice_chip.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurant_menu_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurant_menu_state.dart';

class RestaurantFilterSection extends StatelessWidget {
  const RestaurantFilterSection({super.key});

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<RestaurantMenuCubit, RestaurantMenuState>(
    builder: (context, state) {
      final dark = Theme.of(context).brightness == Brightness.dark;
      final count = state.visibleItems.length;
      final countLabel = count == 1 ? '1 item' : '$count items';

      return SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.2,
          offsetY: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: context.contentInsets(bottom: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: AppText(
                        'Menu',
                        style: AppTextStyles.titleLarge(context).copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.35,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (state.items.isNotEmpty)
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        transitionBuilder: (child, anim) => ScaleTransition(
                          scale: anim,
                          child: FadeTransition(opacity: anim, child: child),
                        ),
                        child: Container(
                          key: ValueKey(count),
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 4.5.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: context.appColors.primary.withValues(
                              alpha: dark ? 0.20 : 0.10,
                            ),
                            borderRadius: BorderRadius.circular(14).r,
                          ),
                          child: AppText(
                            countLabel,
                            style: AppTextStyles.labelSmall(context).copyWith(
                              color: context.appColors.primary,
                              fontWeight: FontWeight.w800,
                              fontSize: 10.5.sp,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: context.contentInsets(bottom: 16),
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                child: Row(
                  children: [
                    AppChoiceChip(
                      label: AppLocalizations.of(context)!.menuAllItems,
                      icon: Icons.auto_awesome_rounded,
                      selected: state.selectedCategory.isEmpty,
                      onTap: () => context
                          .read<RestaurantMenuCubit>()
                          .selectCategory(''),
                    ),
                    for (final category in state.categories) ...[
                      8.horizontalSpace,
                      AppChoiceChip(
                        label: category,
                        icon: categoryVisualFor(category).icon,
                        selected: state.selectedCategory == category,
                        onTap: () => context
                            .read<RestaurantMenuCubit>()
                            .selectCategory(category),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
