import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/states/order_state.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/orders/presentation/widgets/order_history_card.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OrderHistoryListSection extends StatelessWidget {
  final bool showCompleted;

  const OrderHistoryListSection({super.key, required this.showCompleted});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<OrderCubit>();
    String? userId;
    try {
      userId = context.read<UserAuthCubit>().state.whenOrNull(
        loggedIn: (user) => user.id,
      );
    } catch (_) {
      userId = null;
    }
    userId ??= Di.sl.isRegistered<AuthRepository>()
        ? Di.sl<AuthRepository>().currentUserId
        : null;
    final resolvedUserId = userId ?? '';

    return SliverPadding(
      padding: context.contentInsets(bottom: 32),
      sliver: BlocConsumer<OrderCubit, OrderState>(
        listener: (context, state) {
          state.whenOrNull(
            reorderLoaded: (_) => AppNavigation.push(context, '/cart_screen'),
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const SliverToBoxAdapter(child: AppLoadingCard()),
            error: (message) => SliverToBoxAdapter(
              child: AppFeedback(
                message: message,
                actionLabel: t.retryAction,
                onAction: () => cubit.loadOrderHistory(resolvedUserId),
              ),
            ),
            historyLoaded: (orders) {
              final filtered = orders.where((o) {
                final isDone =
                    o.orderStatus == OrderStatus.delivered ||
                    o.orderStatus == OrderStatus.cancelled;
                return showCompleted ? isDone : !isDone;
              }).toList();

              if (filtered.isEmpty) {
                return SliverToBoxAdapter(
                  child: HomeHeroEntrance(
                    key: ValueKey('empty_$showCompleted'),
                    delayFraction: 0.0,
                    offsetY: 16,
                    child: _EmptyOrdersCard(
                      title: showCompleted
                          ? t.noOrdersInHistory
                          : t.noOngoingOrders,
                      subtitle: showCompleted
                          ? 'Your delivered and cancelled orders will appear here with quick reorder.'
                          : 'Place an order and follow every kitchen update live right here.',
                      ctaLabel: t.browseRestaurants,
                      onBrowse: () => AppNavigation.push(
                        context,
                        '/all_restaurants_screen',
                      ),
                    ),
                  ),
                );
              }

              final totalSum = filtered.fold<double>(
                0,
                (acc, o) => acc + o.totalPrice,
              );

              return SliverList(
                delegate: SliverChildListDelegate([
                  HomeHeroEntrance(
                    key: ValueKey('summary_$showCompleted'),
                    delayFraction: 0.0,
                    offsetY: 14,
                    child: _TabSummaryBanner(
                      showCompleted: showCompleted,
                      count: filtered.length,
                      totalAmount: context.priceLabel(totalSum),
                    ),
                  ),
                  16.verticalSpace,
                  for (var i = 0; i < filtered.length; i++) ...[
                    AppStaggeredEntrance(
                      key: ValueKey('${showCompleted}_${filtered[i].orderId}'),
                      index: i,
                      child: OrderHistoryCard(
                        order: filtered[i],
                        onTrack: () => AppNavigation.push(
                          context,
                          '/track_order_screen?orderId=${Uri.encodeComponent(filtered[i].orderId)}',
                        ),
                        onReorder: () => cubit.reorderFromHistory(
                          filtered[i].orderId,
                          resolvedUserId,
                        ),
                        onReview: () => AppNavigation.push(
                          context,
                          '/review_screen',
                          arguments: filtered[i],
                        ),
                      ),
                    ),
                    if (i < filtered.length - 1) 14.verticalSpace,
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

class _TabSummaryBanner extends StatelessWidget {
  const _TabSummaryBanner({
    required this.showCompleted,
    required this.count,
    required this.totalAmount,
  });

  final bool showCompleted;
  final int count;
  final String totalAmount;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(
      context,
      accentOverride: showCompleted ? const Color(0xFF059669) : null,
    );
    final label = showCompleted
        ? (count == 1 ? '1 past order' : '$count past orders')
        : (count == 1 ? '1 active order' : '$count active orders');
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return AppHeroSurface(
      radius: 24,
      accentOverride: showCompleted ? const Color(0xFF059669) : null,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 15.h).r,
        child: Row(
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: hero.chipBg,
                borderRadius: BorderRadius.circular(14).r,
                border: Border.all(color: hero.chipBorder),
              ),
              child: Icon(
                showCompleted
                    ? Icons.receipt_long_rounded
                    : Icons.delivery_dining_rounded,
                size: 21.r,
                color: hero.chipFg,
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    showCompleted ? 'COMPLETED' : 'IN PROGRESS',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: hero.chipFg,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                    ),
                  ),
                  2.verticalSpace,
                  AppText(
                    label,
                    style: AppTextStyles.titleMedium(
                      context,
                    ).copyWith(color: hero.onHero, fontWeight: FontWeight.w900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (largeText) ...[
                    4.verticalSpace,
                    AppText(
                      totalAmount,
                      style: AppTextStyles.labelMedium(context).copyWith(
                        color: hero.chipFg,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (!largeText) ...[
              8.horizontalSpace,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 6.h,
                ).r,
                decoration: BoxDecoration(
                  color: hero.ctaBg,
                  borderRadius: BorderRadius.circular(14).r,
                ),
                child: AppText(
                  totalAmount,
                  style: AppTextStyles.labelMedium(
                    context,
                  ).copyWith(color: hero.ctaFg, fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _EmptyOrdersCard extends StatefulWidget {
  const _EmptyOrdersCard({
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
  State<_EmptyOrdersCard> createState() => _EmptyOrdersCardState();
}

class _EmptyOrdersCardState extends State<_EmptyOrdersCard>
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

    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 112.r,
            height: 112.r,
            child: AnimatedBuilder(
              animation: _orbit,
              builder: (context, child) {
                final angle = _orbit.value * math.pi * 2;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(112.r, 112.r),
                      painter: _HistoryOrbitPainter(
                        phase: angle,
                        color: colors.primary.withValues(
                          alpha: dark ? 0.42 : 0.30,
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, math.sin(angle) * 4.0),
                      child: child,
                    ),
                  ],
                );
              },
              child: Container(
                width: 68.r,
                height: 68.r,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: dark ? 0.22 : 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.receipt_long_rounded,
                  size: 32.r,
                  color: colors.primary,
                ),
              ),
            ),
          ),
          14.verticalSpace,
          AppText(
            widget.title,
            style: AppTextStyles.titleLarge(
              context,
            ).copyWith(fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          6.verticalSpace,
          AppText(
            widget.subtitle,
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: colors.onSurfaceVariant, height: 1.4),
            textAlign: TextAlign.center,
          ),
          20.verticalSpace,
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

class _HistoryOrbitPainter extends CustomPainter {
  const _HistoryOrbitPainter({required this.phase, required this.color});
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
  }

  @override
  bool shouldRepaint(covariant _HistoryOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
