import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/rating_and_review_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/states/rating_and_review_state.dart';
import 'package:bite_food_delivery/features/reviews/presentation/widgets/review_card.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MyReviewsListSection extends StatelessWidget {
  const MyReviewsListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final cubit = context.read<RatingAndReviewCubit>();
    final restaurantsCubit = context.read<RestaurantsCubit>();

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 32),
      sliver: BlocBuilder<RatingAndReviewCubit, RatingAndReviewState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const SliverToBoxAdapter(child: AppLoadingCard()),
            error: (message) => SliverToBoxAdapter(
              child: AppFeedback(
                message: message,
                actionLabel: t.retryAction,
                onAction: cubit.init,
              ),
            ),
            loaded: (reviews) {
              if (reviews.isEmpty) {
                return SliverToBoxAdapter(
                  child: Column(
                    children: [
                      HomeHeroEntrance(
                        delayFraction: 0.0,
                        offsetY: 16,
                        child: _EmptyReviewsStageCard(
                          title: t.noReviewsYet,
                          subtitle:
                              'After an order is delivered, share your rating from Order History to help others pick great meals.',
                          ctaLabel: t.browseRestaurants,
                          onBrowse: () => AppNavigation.push(
                            context,
                            '/all_restaurants_screen',
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      const HomeHeroEntrance(
                        delayFraction: 0.16,
                        offsetY: 16,
                        child: _HowReviewsWorkCard(),
                      ),
                    ],
                  ),
                );
              }

              final avgOrder =
                  reviews.fold<double>(0, (s, r) => s + r.orderRating) /
                  reviews.length;
              final avgRestaurant =
                  reviews.fold<double>(0, (s, r) => s + r.restaurantRating) /
                  reviews.length;
              final avgOverall = (avgOrder + avgRestaurant) / 2;

              return SliverList(
                delegate: SliverChildListDelegate([
                  HomeHeroEntrance(
                    delayFraction: 0.0,
                    offsetY: 16,
                    child: _ReviewsSummaryHero(
                      count: reviews.length,
                      avgOverall: avgOverall,
                      avgOrder: avgOrder,
                      avgRestaurant: avgRestaurant,
                    ),
                  ),
                  22.verticalSpace,
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: 6.w,
                      bottom: 10.h,
                    ),
                    child: AppText(
                      'YOUR REVIEWS',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                  for (var i = 0; i < reviews.length; i++) ...[
                    AppStaggeredEntrance(
                      index: i,
                      child: ReviewCard(
                        review: reviews[i],
                        restaurantName: restaurantsCubit.getRestaurantNameById(
                          reviews[i].restaurantId,
                        ),
                      ),
                    ),
                    if (i < reviews.length - 1) 14.verticalSpace,
                  ],
                ]),
              );
            },
            orElse: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
          );
        },
      ),
    );
  }
}

class _ReviewsSummaryHero extends StatefulWidget {
  const _ReviewsSummaryHero({
    required this.count,
    required this.avgOverall,
    required this.avgOrder,
    required this.avgRestaurant,
  });

  final int count;
  final double avgOverall;
  final double avgOrder;
  final double avgRestaurant;

  @override
  State<_ReviewsSummaryHero> createState() => _ReviewsSummaryHeroState();
}

class _ReviewsSummaryHeroState extends State<_ReviewsSummaryHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbit;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _orbit.repeat();
    } else if (!run && _running) {
      _running = false;
      _orbit
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const amber = Color(0xFFD97706);
    final hero = AppHeroPalette.of(context, accentOverride: amber);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final starBadge = SizedBox(
      width: 68.r,
      height: 68.r,
      child: AnimatedBuilder(
        animation: _orbit,
        builder: (context, child) => Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size(68.r, 68.r),
              painter: _StarOrbitPainter(
                phase: _orbit.value * math.pi * 2,
                color: hero.orbitPrimary,
              ),
            ),
            child!,
          ],
        ),
        child: Container(
          width: 46.r,
          height: 46.r,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: hero.medallionGradient,
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.star_rounded, size: 26.r, color: hero.onMedallion),
        ),
      ),
    );

    return AppHeroSurface(
      radius: 28,
      accentOverride: amber,
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            Row(
              children: [
                if (!largeText) ...[starBadge, 14.horizontalSpace],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ).r,
                        decoration: BoxDecoration(
                          color: hero.chipBg,
                          borderRadius: BorderRadius.circular(12).r,
                          border: Border.all(color: hero.chipBorder),
                        ),
                        child: AppText(
                          'AVERAGE RATING',
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: hero.chipFg,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.85,
                          ),
                        ),
                      ),
                      6.verticalSpace,
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.w,
                        children: [
                          AppText(
                            widget.avgOverall.toStringAsFixed(1),
                            style: AppTextStyles.headlineLarge(context)
                                .copyWith(
                                  color: hero.onHero,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                          AppText(
                            widget.count == 1
                                ? 'from 1 review'
                                : 'from ${widget.count} reviews',
                            style: AppTextStyles.bodySmall(
                              context,
                            ).copyWith(color: hero.onHeroMuted),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            16.verticalSpace,
            _RatingBarRow(
              label: 'Orders',
              value: widget.avgOrder,
              color: hero.trackFill,
              trackBg: hero.trackBg,
              textColor: hero.onHero,
              mutedColor: hero.onHeroMuted,
            ),
            8.verticalSpace,
            _RatingBarRow(
              label: 'Kitchens',
              value: widget.avgRestaurant,
              color: hero.isDark
                  ? const Color(0xFFFFC107)
                  : Colors.white.withValues(alpha: 0.85),
              trackBg: hero.trackBg,
              textColor: hero.onHero,
              mutedColor: hero.onHeroMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingBarRow extends StatelessWidget {
  const _RatingBarRow({
    required this.label,
    required this.value,
    required this.color,
    required this.trackBg,
    required this.textColor,
    required this.mutedColor,
  });

  final String label;
  final double value;
  final Color color;
  final Color trackBg;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(
        width: 62.w,
        child: AppText(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.labelSmall(context).copyWith(
            color: mutedColor,
            fontSize: 10.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      8.horizontalSpace,
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6).r,
          child: Container(
            height: 6.h,
            color: trackBg,
            alignment: AlignmentDirectional.centerStart,
            child: AnimatedFractionallySizedBox(
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeOutCubic,
              widthFactor: (value / 5.0).clamp(0.0, 1.0),
              child: ColoredBox(color: color, child: const SizedBox.expand()),
            ),
          ),
        ),
      ),
      8.horizontalSpace,
      AppText(
        value.toStringAsFixed(1),
        style: AppTextStyles.labelSmall(context).copyWith(
          color: textColor,
          fontSize: 10.sp,
          fontWeight: FontWeight.w900,
        ),
      ),
    ],
  );
}

class _EmptyReviewsStageCard extends StatefulWidget {
  const _EmptyReviewsStageCard({
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.onBrowse,
  });

  final String title;
  final String subtitle;
  final String ctaLabel;
  final VoidCallback onBrowse;

  @override
  State<_EmptyReviewsStageCard> createState() => _EmptyReviewsStageCardState();
}

class _EmptyReviewsStageCardState extends State<_EmptyReviewsStageCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbit;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _orbit.repeat();
    } else if (!run && _running) {
      _running = false;
      _orbit
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    const teal = Color(0xFF009688);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(26.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.30 : 0.05),
            blurRadius: 18.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            width: 118.r,
            height: 118.r,
            child: AnimatedBuilder(
              animation: _orbit,
              builder: (context, child) {
                final angle = _orbit.value * math.pi * 2;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(118.r, 118.r),
                      painter: _StarOrbitPainter(
                        phase: angle,
                        color: teal.withValues(alpha: dark ? 0.45 : 0.34),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, math.sin(angle) * 4.5),
                      child: child,
                    ),
                  ],
                );
              },
              child: Container(
                width: 72.r,
                height: 72.r,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      teal.withValues(alpha: dark ? 0.28 : 0.18),
                      teal.withValues(alpha: dark ? 0.12 : 0.06),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.rate_review_rounded, size: 34.r, color: teal),
              ),
            ),
          ),
          16.verticalSpace,
          AppText(
            widget.title,
            style: AppTextStyles.titleLarge(
              context,
            ).copyWith(fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          8.verticalSpace,
          AppText(
            widget.subtitle,
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: colors.onSurfaceVariant, height: 1.4),
            textAlign: TextAlign.center,
          ),
          22.verticalSpace,
          AppBouncingTap(
            onTap: widget.onBrowse,
            pressedScale: 0.96,
            child: HomeShimmerSweep(
              radius: 26,
              intensity: 0.32,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 14.h,
                ).r,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(26).r,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: AppText(
                        widget.ctaLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelLarge(context).copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    8.horizontalSpace,
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 17.r,
                      color: colors.onPrimary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HowReviewsWorkCard extends StatelessWidget {
  const _HowReviewsWorkCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'HOW REVIEWS WORK',
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.85,
            ),
          ),
          14.verticalSpace,
          const _GuideRow(
            icon: Icons.check_circle_outline_rounded,
            color: Color(0xFF00A854),
            title: 'Complete an order',
            subtitle: 'Delivered orders unlock the Review button in History',
          ),
          12.verticalSpace,
          const _GuideRow(
            icon: Icons.star_rounded,
            color: Color(0xFFE68A00),
            title: 'Rate food & kitchen',
            subtitle: 'Score both your delivered meal and the restaurant',
          ),
          12.verticalSpace,
          const _GuideRow(
            icon: Icons.rate_review_outlined,
            color: Color(0xFF009688),
            title: 'Track your feedback',
            subtitle: 'Every note you post stays saved right here',
          ),
        ],
      ),
    );
  }
}

class _GuideRow extends StatelessWidget {
  const _GuideRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            color: color.withValues(alpha: dark ? 0.20 : 0.12),
            borderRadius: BorderRadius.circular(13).r,
          ),
          child: Icon(icon, size: 20.r, color: color),
        ),
        12.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                title,
                style: AppTextStyles.labelLarge(
                  context,
                ).copyWith(fontWeight: FontWeight.w800),
              ),
              2.verticalSpace,
              AppText(
                subtitle,
                style: AppTextStyles.bodySmall(
                  context,
                ).copyWith(color: colors.onSurfaceVariant, height: 1.35),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StarOrbitPainter extends CustomPainter {
  const _StarOrbitPainter({required this.phase, required this.color});
  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..color = color;
    const segments = 12;
    const step = (math.pi * 2) / segments;
    for (var i = 0; i < segments; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        phase + i * step,
        step * 0.48,
        false,
        paint,
      );
    }
    final bead = Offset(
      center.dx + math.cos(phase) * radius,
      center.dy + math.sin(phase) * radius,
    );
    canvas.drawCircle(bead, 3.5, Paint()..color = color.withValues(alpha: 0.9));
  }

  @override
  bool shouldRepaint(covariant _StarOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
