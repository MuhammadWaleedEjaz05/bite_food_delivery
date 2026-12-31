import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/discovery/presentation/widgets/discovery_category_banner.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_filter_disclosure.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/features/discovery/bloc/cubit/discovery_cubit.dart';
import 'package:bite_food_delivery/features/discovery/bloc/states/discovery_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/widgets/app_choice_chip.dart';

class DiscoveryFiltersSection extends StatelessWidget {
  const DiscoveryFiltersSection({super.key});

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: HomeHeroEntrance(
      delayFraction: 0.14,
      offsetY: 18,
      child: BlocBuilder<DiscoveryCubit, DiscoveryState>(
        builder: (context, state) {
          final c = context.read<DiscoveryCubit>();
          final t = AppLocalizations.of(context)!;
          final visual = state.category.isNotEmpty
              ? categoryVisualFor(state.category)
              : null;
          final activeCount =
              (state.category.isNotEmpty ? 1 : 0) +
              (state.sort != DiscoverySort.recommended ? 1 : 0);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Single-line horizontally scrollable mode + open-now rail
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: context.contentInsets(bottom: 12),
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                child: Row(
                  children: [
                    AppChoiceChip(
                      label: t.discoveryAll,
                      icon: Icons.auto_awesome_rounded,
                      selected: state.kind == DiscoveryKind.all,
                      onTap: () => c.kind(DiscoveryKind.all),
                    ),
                    8.horizontalSpace,
                    AppChoiceChip(
                      label: t.restaurants,
                      icon: Icons.storefront_rounded,
                      selected: state.kind == DiscoveryKind.restaurants,
                      onTap: () => c.kind(DiscoveryKind.restaurants),
                    ),
                    8.horizontalSpace,
                    AppChoiceChip(
                      label: t.foods,
                      icon: Icons.lunch_dining_rounded,
                      selected: state.kind == DiscoveryKind.foods,
                      onTap: () => c.kind(DiscoveryKind.foods),
                    ),
                    8.horizontalSpace,
                    AppChoiceChip(
                      label: t.discoveryOpen,
                      dotColor: const Color(0xFF00C853),
                      accentColor: const Color(0xFF14A44D),
                      selected: state.openOnly,
                      onTap: c.toggleOpen,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: context.contentInsets(bottom: 12),
                child: AppFilterDisclosure(
                  label: state.category.isEmpty
                      ? t.filterYourSearch
                      : state.category,
                  leadingIcon: visual?.icon ?? Icons.tune_rounded,
                  accentColor: visual?.accent,
                  badgeText: activeCount > 0 ? '$activeCount active' : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        t.discoveryCategories.toUpperCase(),
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: context.appColors.onSurfaceVariant,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                      8.verticalSpace,
                      Wrap(
                        spacing: 8.r,
                        runSpacing: 8.r,
                        children: [
                          AppChoiceChip(
                            label: t.discoveryCategories,
                            selected: state.category.isEmpty,
                            onTap: () => c.category(''),
                          ),
                          for (final category in state.categories)
                            AppChoiceChip(
                              label: category,
                              dotColor: categoryVisualFor(category).accent,
                              accentColor: categoryVisualFor(category).accent,
                              selected: state.category == category,
                              onTap: () => c.category(category),
                            ),
                        ],
                      ),
                      14.verticalSpace,
                      AppText(
                        'SORT BY',
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: context.appColors.onSurfaceVariant,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                      8.verticalSpace,
                      Wrap(
                        spacing: 8.r,
                        runSpacing: 8.r,
                        children: [
                          AppChoiceChip(
                            label: t.discoveryRated,
                            icon: Icons.star_rounded,
                            selected: state.sort == DiscoverySort.recommended,
                            onTap: () => c.sort(DiscoverySort.recommended),
                          ),
                          AppChoiceChip(
                            label: t.discoveryName,
                            icon: Icons.sort_by_alpha_rounded,
                            selected: state.sort == DiscoverySort.name,
                            onTap: () => c.sort(DiscoverySort.name),
                          ),
                          AppChoiceChip(
                            label: t.discoveryDelivery,
                            icon: Icons.bolt_rounded,
                            selected: state.sort == DiscoverySort.delivery,
                            onTap: () => c.sort(DiscoverySort.delivery),
                          ),
                          AppChoiceChip(
                            label: t.discoveryReset,
                            icon: Icons.refresh_rounded,
                            selected: false,
                            onTap: c.reset,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (state.category.isNotEmpty)
                Padding(
                  padding: context.contentInsets(bottom: 14),
                  child: DiscoveryCategoryBanner(
                    category: state.category,
                    restaurantCount: state.restaurantResults().length,
                    foodCount: state.foodResults().length,
                    clearLabel: t.discoveryAll,
                    onClear: () => c.category(''),
                  ),
                ),
            ],
          );
        },
      ),
    ),
  );
}
