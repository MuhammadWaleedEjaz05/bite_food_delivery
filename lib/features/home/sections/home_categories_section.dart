import 'package:bite_food_delivery/app/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/home/widgets/home_motion.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/features/categories/bloc/categories_cubit.dart';
import 'package:bite_food_delivery/widgets/app_section_heading.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/features/categories/widgets/category_card.dart';

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: HomeHeroEntrance(
      delayFraction: 0.28,
      offsetY: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: context.contentInsets(bottom: 12),
            child: AppSectionHeading(
              title: AppLocalizations.of(context)!.allCategories,
              actionLabel: AppLocalizations.of(context)!.seeAll,
              onAction: () =>
                  AppNavigation.push(context, '/all_categories_screen'),
            ),
          ),
          BlocBuilder<CategoriesCubit, CategoriesState>(
            builder: (context, state) {
              final strings = AppLocalizations.of(context)!;
              final horizontalPadding = context.contentInsets(bottom: 18);
              if (state is CategoriesLoaded) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (state.refreshFailed)
                      Padding(
                        padding: context.contentInsets(bottom: 10),
                        child: AppFeedback(
                          message: strings.catalogRefreshFailure,
                          actionLabel: strings.retryAction,
                          onAction: context
                              .read<CategoriesCubit>()
                              .loadCategories,
                        ),
                      ),
                    if (state.categories.isEmpty)
                      Padding(
                        padding: horizontalPadding,
                        child: AppFeedback(
                          message: strings.noCategoriesAvailable,
                        ),
                      )
                    else
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: horizontalPadding,
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (
                              var i = 0;
                              i < state.categories.length;
                              i++
                            ) ...[
                              AppStaggeredEntrance(
                                index: i,
                                offset: const Offset(0.18, 0.06),
                                duration: const Duration(milliseconds: 460),
                                curve: Curves.easeOutBack,
                                child: BiteCategoryCard(
                                  category: state.categories[i],
                                ),
                              ),
                              if (i < state.categories.length - 1)
                                12.horizontalSpace,
                            ],
                          ],
                        ),
                      ),
                  ],
                );
              }
              if (state is CategoriesError) {
                return Padding(
                  padding: horizontalPadding,
                  child: AppFeedback(
                    message: strings.catalogLoadFailure,
                    actionLabel: strings.retryAction,
                    onAction: context.read<CategoriesCubit>().loadCategories,
                  ),
                );
              }
              return Padding(
                padding: horizontalPadding,
                child: const AppLoadingCard(),
              );
            },
          ),
        ],
      ),
    ),
  );
}
