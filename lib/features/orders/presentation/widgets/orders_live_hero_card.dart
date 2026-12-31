import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class OrdersLiveHeroCard extends StatelessWidget {
  const OrdersLiveHeroCard({
    super.key,
    required this.order,
    required this.onTrack,
  });

  final OrderEntity order;
  final VoidCallback onTrack;

  RestaurantEntity? _findRestaurant(BuildContext context) {
    try {
      final state = context.watch<RestaurantsCubit>().state;
      return state.whenOrNull(
        loaded: (restaurants, _, _) {
          for (final r in restaurants) {
            if (r.id == order.restaurantId) return r;
          }
          return null;
        },
      );
    } catch (_) {
      return null;
    }
  }

  int _stepIndex(OrderStatus status) => switch (status) {
    OrderStatus.received => 0,
    OrderStatus.preparing => 1,
    OrderStatus.dispatched => 2,
    OrderStatus.delivered => 2,
    OrderStatus.cancelled => 0,
  };

  double _progressFor(OrderStatus status) => switch (status) {
    OrderStatus.received => 0.18,
    OrderStatus.preparing => 0.50,
    OrderStatus.dispatched => 0.84,
    OrderStatus.delivered => 1.0,
    OrderStatus.cancelled => 0.0,
  };

  String _headline(AppLocalizations t, OrderStatus status) => switch (status) {
    OrderStatus.received => t.orderReceived,
    OrderStatus.preparing => t.preparing,
    OrderStatus.dispatched => t.dispatched,
    OrderStatus.delivered => t.delivered,
    OrderStatus.cancelled => t.cancelled,
  };

  String _subtitle(OrderStatus status) => switch (status) {
    OrderStatus.received => 'Waiting for the kitchen to start preparing',
    OrderStatus.preparing => 'Kitchen is freshly preparing your order',
    OrderStatus.dispatched => 'Your order is on the way to your door',
    OrderStatus.delivered => 'Your order has arrived safely',
    OrderStatus.cancelled => 'This order was cancelled',
  };

  Color _accentFor(OrderStatus status) => switch (status) {
    OrderStatus.dispatched => const Color(0xFF059669),
    OrderStatus.preparing => const Color(0xFFF59E0B),
    OrderStatus.received => const Color(0xFFF97316),
    OrderStatus.delivered => const Color(0xFF059669),
    OrderStatus.cancelled => const Color(0xFFDC2626),
  };

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final restaurant = _findRestaurant(context);
    final restaurantName =
        restaurant?.name ??
        (order.restaurantId.isNotEmpty
            ? 'Kitchen #${order.restaurantId}'
            : t.order);
    final accent = _accentFor(order.orderStatus);
    final step = _stepIndex(order.orderStatus);
    final progress = _progressFor(order.orderStatus);
    final shortId = order.orderId.length > 8
        ? order.orderId.substring(order.orderId.length - 8).toUpperCase()
        : order.orderId.toUpperCase();
    final placedAt = DateFormat('dd MMM, hh:mm a').format(order.orderPlacedAt);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final hero = AppHeroPalette.of(context, accentOverride: accent);
    final routeAccent = hero.isDark
        ? Color.lerp(accent, Colors.white, 0.35)!
        : Colors.white;
    return AppHeroSurface(
      radius: 28,
      accentOverride: accent,
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: LIVE beacon pill + Order ID chip
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: hero.chipBg,
                    borderRadius: BorderRadius.circular(20).r,
                    border: Border.all(color: hero.chipBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _LiveBeaconDot(color: hero.dotColor),
                      6.horizontalSpace,
                      AppText(
                        'LIVE ORDER',
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: hero.chipFg,
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 9.w,
                    vertical: 5.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: hero.chipBg,
                    borderRadius: BorderRadius.circular(20).r,
                  ),
                  child: AppText(
                    '#$shortId',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: hero.onHero,
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ],
            ),
            16.verticalSpace,

            // Restaurant + Price Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _KitchenBadge(logoUrl: restaurant?.logoUrl ?? '', hero: hero),
                12.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        restaurantName,
                        style: AppTextStyles.titleLarge(context).copyWith(
                          color: hero.onHero,
                          fontWeight: FontWeight.w900,
                          height: 1.15,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      4.verticalSpace,
                      AppText(
                        _headline(t, order.orderStatus),
                        style: AppTextStyles.labelMedium(context).copyWith(
                          color: hero.chipFg,
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (!largeText) ...[
                  8.horizontalSpace,
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 11.w,
                      vertical: 6.h,
                    ).r,
                    decoration: BoxDecoration(
                      color: hero.chipBg,
                      borderRadius: BorderRadius.circular(14).r,
                      border: Border.all(color: hero.chipBorder),
                    ),
                    child: AppText(
                      context.priceLabel(order.totalPrice),
                      style: AppTextStyles.labelMedium(context).copyWith(
                        color: hero.onHero,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (largeText) ...[
              10.verticalSpace,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 11.w,
                  vertical: 5.h,
                ).r,
                decoration: BoxDecoration(
                  color: hero.chipBg,
                  borderRadius: BorderRadius.circular(14).r,
                ),
                child: AppText(
                  context.priceLabel(order.totalPrice),
                  style: AppTextStyles.labelMedium(
                    context,
                  ).copyWith(color: hero.onHero, fontWeight: FontWeight.w900),
                ),
              ),
            ],
            8.verticalSpace,
            AppText(
              _subtitle(order.orderStatus),
              style: AppTextStyles.bodySmall(
                context,
              ).copyWith(color: hero.onHeroMuted, height: 1.35),
            ),
            18.verticalSpace,

            // Animated Delivery Route Progress Track
            _AnimatedScooterRoute(
              progress: progress,
              accent: routeAccent,
              onAccent: hero.isDark ? const Color(0xFF141416) : hero.ctaFg,
              step: step,
              labels: [t.orderReceived, t.preparing, t.dispatched],
              largeText: largeText,
            ),
            16.verticalSpace,

            // Payment + Placed timestamp metadata
            Wrap(
              spacing: 8.w,
              runSpacing: 6.h,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _MetaChip(
                  icon: order.isPaid
                      ? Icons.verified_rounded
                      : Icons.payments_outlined,
                  label: order.isPaid ? 'Paid Online' : 'Cash on Delivery',
                  hero: hero,
                ),
                _MetaChip(
                  icon: Icons.schedule_rounded,
                  label: placedAt,
                  hero: hero,
                ),
              ],
            ),
            18.verticalSpace,

            // Theme-matched Track Order CTA with specular shimmer
            AppBouncingTap(
              onTap: onTrack,
              pressedScale: 0.96,
              child: HomeShimmerSweep(
                radius: 26,
                intensity: 0.28,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 14.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: hero.ctaBg,
                    borderRadius: BorderRadius.circular(26).r,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: AppText(
                          t.trackOrder,
                          style: AppTextStyles.titleMedium(context).copyWith(
                            color: hero.ctaFg,
                            fontWeight: FontWeight.w900,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      8.horizontalSpace,
                      Container(
                        width: 26.r,
                        height: 26.r,
                        decoration: BoxDecoration(
                          color: hero.ctaFg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: 15.r,
                          color: hero.ctaBg,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KitchenBadge extends StatelessWidget {
  const _KitchenBadge({required this.logoUrl, required this.hero});
  final String logoUrl;
  final AppHeroPalette hero;

  @override
  Widget build(BuildContext context) => Container(
    width: 50.r,
    height: 50.r,
    decoration: BoxDecoration(
      color: hero.chipBg,
      borderRadius: BorderRadius.circular(16).r,
      border: Border.all(color: hero.chipBorder),
    ),
    clipBehavior: Clip.antiAlias,
    child: logoUrl.trim().isNotEmpty
        ? AppNetworkImage(
            url: logoUrl,
            width: 50.r,
            height: 50.r,
            radius: 16,
            fit: BoxFit.cover,
            fallback: Center(
              child: Icon(
                Icons.storefront_rounded,
                size: 24.r,
                color: hero.chipFg,
              ),
            ),
          )
        : Center(
            child: Icon(
              Icons.storefront_rounded,
              size: 24.r,
              color: hero.chipFg,
            ),
          ),
  );
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
    required this.hero,
  });
  final IconData icon;
  final String label;
  final AppHeroPalette hero;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h).r,
    decoration: BoxDecoration(
      color: hero.chipBg,
      borderRadius: BorderRadius.circular(12).r,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.r, color: hero.onHero),
        5.horizontalSpace,
        Flexible(
          child: AppText(
            label,
            style: AppTextStyles.labelSmall(context).copyWith(
              color: hero.onHero,
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}

class _LiveBeaconDot extends StatefulWidget {
  const _LiveBeaconDot({required this.color});
  final Color color;

  @override
  State<_LiveBeaconDot> createState() => _LiveBeaconDotState();
}

class _LiveBeaconDotState extends State<_LiveBeaconDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _controller.repeat();
    } else if (!run && _running) {
      _running = false;
      _controller
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 14.r,
    height: 14.r,
    child: Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = _controller.value;
            return Transform.scale(
              scale: 0.7 + t * 1.15,
              child: Container(
                width: 10.r,
                height: 10.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withValues(
                    alpha: ((1.0 - t) * 0.55).clamp(0.0, 0.55),
                  ),
                ),
              ),
            );
          },
        ),
        Container(
          width: 7.r,
          height: 7.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color,
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: 0.65),
                blurRadius: 6,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _AnimatedScooterRoute extends StatefulWidget {
  const _AnimatedScooterRoute({
    required this.progress,
    required this.accent,
    required this.onAccent,
    required this.step,
    required this.labels,
    required this.largeText,
  });

  final double progress;
  final Color accent;
  final Color onAccent;
  final int step;
  final List<String> labels;
  final bool largeText;

  @override
  State<_AnimatedScooterRoute> createState() => _AnimatedScooterRouteState();
}

class _AnimatedScooterRouteState extends State<_AnimatedScooterRoute>
    with SingleTickerProviderStateMixin {
  late final AnimationController _cruise;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _cruise = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _cruise.repeat();
    } else if (!run && _running) {
      _running = false;
      _cruise
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _cruise.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shortLabels = ['Received', 'Preparing', 'On the way'];
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h).r,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20).r,
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 44.r,
            width: double.infinity,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final trackWidth = constraints.maxWidth;
                final p = widget.progress.clamp(0.12, 0.90);
                final riderX = (trackWidth - 34.r) * p;
                return AnimatedBuilder(
                  animation: _cruise,
                  builder: (context, _) {
                    final wave = _cruise.value * math.pi * 2;
                    final bobY = math.sin(wave * 2) * 1.8;
                    final driftX = math.sin(wave) * 3.0;
                    return Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.centerLeft,
                      children: [
                        // Dashed road + active glow track
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _DeliveryRoadPainter(
                              progress: p,
                              accent: widget.accent,
                              dashPhase: _cruise.value,
                            ),
                          ),
                        ),
                        // Origin kitchen dot
                        Positioned(
                          left: 0,
                          child: Container(
                            width: 12.r,
                            height: 12.r,
                            decoration: BoxDecoration(
                              color: widget.accent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF15151C),
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        // Destination pin
                        Positioned(
                          right: 0,
                          child: Container(
                            width: 22.r,
                            height: 22.r,
                            decoration: BoxDecoration(
                              color: widget.step >= 2
                                  ? widget.accent
                                  : Colors.white.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.home_rounded,
                              size: 13.r,
                              color: widget.step >= 2
                                  ? widget.onAccent
                                  : Colors.white70,
                            ),
                          ),
                        ),
                        // Moving scooter courier puck
                        Positioned(
                          left: (riderX + driftX).clamp(
                            6.0,
                            math.max(6.0, trackWidth - 38.r),
                          ),
                          child: Transform.translate(
                            offset: Offset(0, bobY - 3.r),
                            child: Container(
                              width: 34.r,
                              height: 34.r,
                              decoration: BoxDecoration(
                                color: widget.accent,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.22),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.delivery_dining_rounded,
                                size: 20.r,
                                color: widget.onAccent,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          8.verticalSpace,
          if (widget.largeText)
            AppText(
              'Step ${widget.step + 1} of 3 · ${shortLabels[widget.step]}',
              style: AppTextStyles.labelSmall(
                context,
              ).copyWith(color: widget.accent, fontWeight: FontWeight.w800),
              textAlign: TextAlign.center,
            )
          else
            Row(
              children: [
                for (var i = 0; i < shortLabels.length; i++)
                  Expanded(
                    child: AppText(
                      shortLabels[i],
                      textAlign: i == 0
                          ? TextAlign.start
                          : i == 2
                          ? TextAlign.end
                          : TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: i == widget.step
                            ? widget.accent
                            : i < widget.step
                            ? Colors.white
                            : Colors.white38,
                        fontSize: 10.sp,
                        fontWeight: i == widget.step
                            ? FontWeight.w900
                            : FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _DeliveryRoadPainter extends CustomPainter {
  const _DeliveryRoadPainter({
    required this.progress,
    required this.accent,
    required this.dashPhase,
  });

  final double progress;
  final Color accent;
  final double dashPhase;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    const startX = 6.0;
    final endX = size.width - 10.0;
    final span = math.max(0.0, endX - startX);
    final fillEnd = startX + span * progress;

    // Inactive dashed road
    final bgPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    const dashW = 7.0;
    const gap = 7.0;
    for (var x = startX; x < endX; x += dashW + gap) {
      canvas.drawLine(
        Offset(x, y),
        Offset(math.min(x + dashW, endX), y),
        bgPaint,
      );
    }

    // Active neon track glow
    final glowPaint = Paint()
      ..color = accent.withValues(alpha: 0.34)
      ..strokeWidth = 8.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(startX, y), Offset(fillEnd, y), glowPaint);

    // Active solid line
    final activePaint = Paint()
      ..color = accent
      ..strokeWidth = 3.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(startX, y), Offset(fillEnd, y), activePaint);

    // Subtle trailing pulse dot traveling down active line
    final pulseX = startX + (fillEnd - startX) * dashPhase;
    if (fillEnd > startX + 12) {
      canvas.drawCircle(
        Offset(pulseX, y),
        3.0,
        Paint()..color = Colors.white.withValues(alpha: 0.78),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DeliveryRoadPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.accent != accent ||
      oldDelegate.dashPhase != dashPhase;
}
