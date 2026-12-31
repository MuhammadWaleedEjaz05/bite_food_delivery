import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/categories/bloc/cubit/categories_cubit.dart';
import 'package:bite_food_delivery/features/categories/bloc/states/categories_state.dart';
import 'package:bite_food_delivery/features/categories/domain/entity/category_entity.dart';
import 'package:bite_food_delivery/features/categories/presentation/widgets/category_bento_card.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_scroll_reveal.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllCategoryGridSection extends StatelessWidget {
  const AllCategoryGridSection({super.key, this.query = '', this.onClearQuery});

  final String query;
  final VoidCallback? onClearQuery;

  Map<String, int> _openCountsByCategory(BuildContext context) {
    RestaurantsState? state;
    try {
      state = context.watch<RestaurantsCubit>().state;
    } catch (_) {
      return const {};
    }
    return state.maybeWhen(
      loaded: (restaurants, _, _) {
        final counts = <String, int>{};
        for (final r in restaurants.where((r) => r.isOpen)) {
          final key = r.category.trim().toLowerCase();
          if (key.isEmpty) continue;
          counts[key] = (counts[key] ?? 0) + 1;
        }
        return counts;
      },
      orElse: () => const {},
    );
  }

  int _totalOpenRestaurants(BuildContext context) {
    try {
      return context.watch<RestaurantsCubit>().state.openRestaurants.length;
    } catch (_) {
      return 0;
    }
  }

  int _countForCategory(Map<String, int> counts, String name) {
    final normalized = name.trim().toLowerCase();
    if (normalized == 'desserts' || normalized == 'deserts') {
      return (counts['desserts'] ?? 0) + (counts['deserts'] ?? 0);
    }
    return counts[normalized] ?? 0;
  }

  void _openCategory(BuildContext context, CategoryEntity cat) {
    AppNavigation.push(
      context,
      '/discover/category/${Uri.encodeComponent(cat.categoryName)}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<CategoriesCubit>();
    final counts = _openCountsByCategory(context);
    final totalOpen = _totalOpenRestaurants(context);
    final width = MediaQuery.sizeOf(context).width;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;
    final cols = largeText
        ? 1
        : width >= 720
        ? 3
        : 2;

    return SliverPadding(
      padding: context.contentInsets(top: 6, bottom: 48),
      sliver: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
            loading: () => const SliverToBoxAdapter(child: AppLoadingCard()),
            error: (error) => SliverToBoxAdapter(
              child: AppFeedback(
                message: t.errorStatemessage(error),
                actionLabel: t.retryAction,
                onAction: cubit.loadCategories,
              ),
            ),
            loaded: (allCategories, _, _) {
              final normalizedQuery = query.trim().toLowerCase();
              final categories = normalizedQuery.isEmpty
                  ? allCategories
                  : allCategories.where((cat) {
                      final name = cat.categoryName.toLowerCase();
                      return name.contains(normalizedQuery) ||
                          (name == 'deserts' &&
                              'desserts'.contains(normalizedQuery));
                    }).toList();

            if (categories.isEmpty) {
              return SliverToBoxAdapter(
                child: AppFeedback(
                  message: normalizedQuery.isEmpty
                      ? t.noCategoriesAvailable
                      : t.discoveryEmpty,
                  actionLabel: normalizedQuery.isEmpty
                      ? null
                      : t.discoveryReset,
                  onAction: normalizedQuery.isEmpty ? null : onClearQuery,
                  icon: Icons.category_outlined,
                ),
              );
            }

            final useHero = normalizedQuery.isEmpty && !largeText;
            final hero = useHero ? categories.first : null;
            final rest = useHero ? categories.sublist(1) : categories;
            final gap = 14.r;

            final rows = <Widget>[];
            if (hero != null) {
              rows.add(
                HomeHeroEntrance(
                  delayFraction: 0.06,
                  offsetY: 22,
                  duration: const Duration(milliseconds: 560),
                  child: HomeScrollReveal(
                    key: ValueKey('cat_hero_${hero.categoryID}'),
                    index: 0,
                    builder: (context, parallax) => CategoryBentoCard(
                      name: hero.categoryName,
                      imageUrl: hero.categoryImage,
                      openCount: _countForCategory(counts, hero.categoryName),
                      featured: true,
                      imageParallax: parallax,
                      index: 0,
                      onTap: () => _openCategory(context, hero),
                    ),
                  ),
                ),
              );
            }

            for (var i = 0; i < rest.length; i += cols) {
              final end = (i + cols).clamp(0, rest.length);
              final slice = rest.sublist(i, end);
              final isSoloClosing = slice.length == 1 && cols > 1;
              rows.add(SizedBox(height: gap));
              if (isSoloClosing) {
                final cat = slice.first;
                final idx = i + (hero != null ? 1 : 0);
                rows.add(
                  HomeHeroEntrance(
                    delayFraction: (idx * 0.06).clamp(0.0, 0.48),
                    offsetY: 22,
                    duration: const Duration(milliseconds: 540),
                    child: HomeScrollReveal(
                      key: ValueKey('cat_wide_${cat.categoryID}_$idx'),
                      index: idx,
                      builder: (context, parallax) => CategoryBentoCard(
                        name: cat.categoryName,
                        imageUrl: cat.categoryImage,
                        openCount: _countForCategory(counts, cat.categoryName),
                        wide: true,
                        imageParallax: parallax,
                        index: idx,
                        onTap: () => _openCategory(context, cat),
                      ),
                    ),
                  ),
                );
              } else {
                rows.add(
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var j = 0; j < cols; j++) ...[
                        if (j < slice.length)
                          Expanded(
                            child: _BentoGridCell(
                              cat: slice[j],
                              index: i + j + (hero != null ? 1 : 0),
                              openCount: _countForCategory(
                                counts,
                                slice[j].categoryName,
                              ),
                              wide: cols == 1,
                              onTap: () => _openCategory(context, slice[j]),
                            ),
                          )
                        else
                          const Expanded(child: SizedBox.shrink()),
                        if (j < cols - 1) SizedBox(width: gap),
                      ],
                    ],
                  ),
                );
              }
            }

            if (normalizedQuery.isEmpty) {
              rows
                ..add(SizedBox(height: 18.r))
                ..add(
                  HomeHeroEntrance(
                    delayFraction: 0.34,
                    offsetY: 20,
                    child: _ExploreAllKitchensBanner(
                      totalOpen: totalOpen,
                      title: t.openRestaurants,
                      ctaLabel: t.seeAll,
                      onTap: () => AppNavigation.push(
                        context,
                        '/all_restaurants_screen',
                      ),
                    ),
                  ),
                );
            }

              return SliverToBoxAdapter(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  switchInCurve: Curves.easeOutCubic,
                  child: Column(
                    key: ValueKey('grid_${normalizedQuery}_${categories.length}'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: rows,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _BentoGridCell extends StatelessWidget {
  const _BentoGridCell({
    required this.cat,
    required this.index,
    required this.openCount,
    required this.wide,
    required this.onTap,
  });

  final CategoryEntity cat;
  final int index;
  final int openCount;
  final bool wide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => HomeHeroEntrance(
    delayFraction: (index * 0.06).clamp(0.0, 0.45),
    offsetY: 22,
    duration: const Duration(milliseconds: 520),
    child: HomeScrollReveal(
      key: ValueKey('cat_tile_${cat.categoryID}_$index'),
      index: index,
      builder: (context, parallax) => CategoryBentoCard(
        name: cat.categoryName,
        imageUrl: cat.categoryImage,
        openCount: openCount,
        wide: wide,
        imageParallax: parallax,
        index: index,
        onTap: onTap,
      ),
    ),
  );
}

class _ExploreAllKitchensBanner extends StatefulWidget {
  const _ExploreAllKitchensBanner({
    required this.totalOpen,
    required this.title,
    required this.ctaLabel,
    required this.onTap,
  });

  final int totalOpen;
  final String title;
  final String ctaLabel;
  final VoidCallback onTap;

  @override
  State<_ExploreAllKitchensBanner> createState() =>
      _ExploreAllKitchensBannerState();
}

class _ExploreAllKitchensBannerState extends State<_ExploreAllKitchensBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _pulse.repeat();
    } else if (!run && _running) {
      _running = false;
      _pulse
        ..stop()
        ..value = 0.25;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final subtitle = widget.totalOpen > 0
        ? (widget.totalOpen == 1
              ? '1 kitchen open now'
              : '${widget.totalOpen} kitchens open now')
        : 'Browse open kitchens';
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;
    final cta = HomeShimmerSweep(
      radius: 20,
      intensity: 0.34,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h).r,
        decoration: BoxDecoration(
          color: AppPastelColors.neonLime,
          borderRadius: BorderRadius.circular(20).r,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: AppText(
                widget.ctaLabel,
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: const Color(0xFF141416),
                  fontWeight: FontWeight.w900,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            4.horizontalSpace,
            Icon(
              Icons.arrow_forward_rounded,
              size: 14.r,
              color: const Color(0xFF141416),
            ),
          ],
        ),
      ),
    );

    return AppBouncingTap(
      onTap: widget.onTap,
      pressedScale: 0.97,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: dark
                ? const [Color(0xFF20202B), Color(0xFF13131A)]
                : const [Color(0xFF1B1B22), Color(0xFF101014)],
          ),
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: Colors.white.withValues(alpha: dark ? 0.12 : 0.06),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.36 : 0.16),
              blurRadius: 20.r,
              offset: Offset(0, 8.h),
            ),
          ],
        ),
        child: largeText
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 28.r,
                        height: 28.r,
                        child: Center(
                          child: Container(
                            width: 11.r,
                            height: 11.r,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF00E676),
                            ),
                          ),
                        ),
                      ),
                      8.horizontalSpace,
                      Expanded(
                        child: AppText(
                          widget.title,
                          style: AppTextStyles.titleMedium(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  4.verticalSpace,
                  AppText(
                    subtitle,
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: Colors.white.withValues(alpha: 0.74),
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  10.verticalSpace,
                  cta,
                ],
              )
            : Row(
                children: [
                  SizedBox(
                    width: 36.r,
                    height: 36.r,
                    child: AnimatedBuilder(
                      animation: _pulse,
                      builder: (context, _) {
                        final t = _pulse.value;
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 18.r + 18.r * t,
                              height: 18.r + 18.r * t,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF00E676).withValues(
                                    alpha: ((1.0 - t) * 0.65).clamp(0.0, 0.7),
                                  ),
                                  width: 1.3,
                                ),
                              ),
                            ),
                            Container(
                              width: 12.r,
                              height: 12.r,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF00E676),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  12.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          widget.title,
                          style: AppTextStyles.titleMedium(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        2.verticalSpace,
                        AppText(
                          subtitle,
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: Colors.white.withValues(alpha: 0.74),
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  10.horizontalSpace,
                  cta,
                ],
              ),
      ),
    );
  }
}
