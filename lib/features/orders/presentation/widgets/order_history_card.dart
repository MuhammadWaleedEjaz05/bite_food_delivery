import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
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

class OrderHistoryCard extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback? onTrack;
  final VoidCallback? onReorder;
  final VoidCallback? onReview;

  const OrderHistoryCard({
    super.key,
    required this.order,
    this.onTrack,
    this.onReorder,
    this.onReview,
  });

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

  Color _statusColor(BuildContext context, OrderStatus status) =>
      switch (status) {
        OrderStatus.received ||
        OrderStatus.preparing => const Color(0xFFE68A00),
        OrderStatus.dispatched => context.appColors.primary,
        OrderStatus.delivered => const Color(0xFF00A854),
        OrderStatus.cancelled => context.appColors.error,
      };

  String _statusLabel(AppLocalizations t, OrderStatus status) =>
      switch (status) {
        OrderStatus.received => t.orderReceived,
        OrderStatus.preparing => t.preparing,
        OrderStatus.dispatched => t.dispatched,
        OrderStatus.delivered => t.delivered,
        OrderStatus.cancelled => t.cancelled,
      };

  double _progressFor(OrderStatus status) => switch (status) {
    OrderStatus.received => 0.22,
    OrderStatus.preparing => 0.56,
    OrderStatus.dispatched => 0.86,
    OrderStatus.delivered => 1.0,
    OrderStatus.cancelled => 0.0,
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;
    final restaurant = _findRestaurant(context);
    final restaurantName = restaurant?.name ?? order.restaurantId;
    final statusColor = _statusColor(context, order.orderStatus);
    final isOngoing =
        order.orderStatus != OrderStatus.delivered &&
        order.orderStatus != OrderStatus.cancelled;
    final shortId = order.orderId.length > 8
        ? order.orderId.substring(order.orderId.length - 8).toUpperCase()
        : order.orderId.toUpperCase();
    final formattedDate = DateFormat(
      'dd MMM yyyy, hh:mm a',
    ).format(order.orderPlacedAt);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: isOngoing
              ? statusColor.withValues(alpha: dark ? 0.34 : 0.26)
              : (dark
                    ? Colors.white.withValues(alpha: 0.08)
                    : colors.outlineVariant.withValues(alpha: 0.5)),
          width: isOngoing ? 1.2 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.28 : 0.045),
            blurRadius: 16.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Restaurant thumbnail + name + order ID, price pinned right
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: dark ? 0.20 : 0.12),
                  borderRadius: BorderRadius.circular(14).r,
                ),
                clipBehavior: Clip.antiAlias,
                child: (restaurant?.logoUrl ?? '').trim().isNotEmpty
                    ? AppNetworkImage(
                        url: restaurant!.logoUrl,
                        width: 44.r,
                        height: 44.r,
                        radius: 14,
                        fit: BoxFit.cover,
                        fallback: Icon(
                          Icons.storefront_rounded,
                          size: 21.r,
                          color: statusColor,
                        ),
                      )
                    : Icon(
                        Icons.storefront_rounded,
                        size: 21.r,
                        color: statusColor,
                      ),
              ),
              12.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      restaurantName,
                      style: AppTextStyles.titleMedium(
                        context,
                      ).copyWith(fontWeight: FontWeight.w900),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    2.verticalSpace,
                    AppText(
                      'ORDER #$shortId',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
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
                    color: colors.surfaceContainerHighest.withValues(
                      alpha: dark ? 0.55 : 0.72,
                    ),
                    borderRadius: BorderRadius.circular(14).r,
                  ),
                  child: AppText(
                    context.priceLabel(order.totalPrice),
                    style: AppTextStyles.labelMedium(
                      context,
                    ).copyWith(fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ],
          ),
          if (largeText) ...[
            8.verticalSpace,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h).r,
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest.withValues(
                  alpha: dark ? 0.55 : 0.72,
                ),
                borderRadius: BorderRadius.circular(12).r,
              ),
              child: AppText(
                context.priceLabel(order.totalPrice),
                style: AppTextStyles.labelMedium(
                  context,
                ).copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ],

          // Subtle status progress bar for ongoing orders
          if (isOngoing) ...[
            14.verticalSpace,
            ClipRRect(
              borderRadius: BorderRadius.circular(6).r,
              child: Container(
                height: 6.h,
                width: double.infinity,
                color: statusColor.withValues(alpha: dark ? 0.18 : 0.12),
                alignment: AlignmentDirectional.centerStart,
                child: AnimatedFractionallySizedBox(
                  duration: const Duration(milliseconds: 380),
                  curve: Curves.easeOutCubic,
                  widthFactor: _progressFor(order.orderStatus),
                  child: ColoredBox(
                    color: statusColor,
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
          ],

          12.verticalSpace,
          // Honest status, payment method & timestamp chips
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: 3.5.h,
                ).r,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: dark ? 0.22 : 0.12),
                  borderRadius: BorderRadius.circular(10).r,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isOngoing) ...[
                      _PulsingStatusDot(color: statusColor),
                      5.horizontalSpace,
                    ],
                    Flexible(
                      child: AppText(
                        _statusLabel(t, order.orderStatus),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: statusColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: 3.5.h,
                ).r,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest.withValues(
                    alpha: dark ? 0.45 : 0.65,
                  ),
                  borderRadius: BorderRadius.circular(10).r,
                ),
                child: AppText(
                  order.isPaid ? 'Paid Online' : 'Cash on Delivery',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          8.verticalSpace,
          AppText(
            formattedDate,
            style: AppTextStyles.bodySmall(context).copyWith(
              color: colors.onSurfaceVariant.withValues(alpha: 0.85),
              fontSize: 10.5.sp,
            ),
          ),

          14.verticalSpace,
          Container(
            height: 1,
            color: colors.outlineVariant.withValues(alpha: dark ? 0.22 : 0.35),
          ),
          12.verticalSpace,

          // Clean action row (no duplicate price!)
          if (isOngoing && onTrack != null)
            AppBouncingTap(
              onTap: onTrack,
              pressedScale: 0.96,
              child: HomeShimmerSweep(
                radius: 22,
                intensity: 0.30,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 11.h).r,
                  decoration: BoxDecoration(
                    color: dark
                        ? AppPastelColors.neonLime
                        : const Color(0xFF141416),
                    borderRadius: BorderRadius.circular(22).r,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: AppText(
                          t.trackOrder,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.labelLarge(context).copyWith(
                            color: dark
                                ? const Color(0xFF141416)
                                : Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      6.horizontalSpace,
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 16.r,
                        color: dark ? const Color(0xFF141416) : Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            Row(
              children: [
                if (!isOngoing && onReorder != null)
                  Expanded(
                    child: AppBouncingTap(
                      onTap: onReorder,
                      pressedScale: 0.96,
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 11.h).r,
                        decoration: BoxDecoration(
                          color: dark
                              ? AppPastelColors.neonLime
                              : const Color(0xFF141416),
                          borderRadius: BorderRadius.circular(22).r,
                        ),
                        child: Center(
                          child: AppText(
                            t.reorder,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelLarge(context).copyWith(
                              color: dark
                                  ? const Color(0xFF141416)
                                  : Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (!isOngoing && onReorder != null && onReview != null)
                  10.horizontalSpace,
                if (!isOngoing && onReview != null)
                  Expanded(
                    child: AppBouncingTap(
                      onTap: onReview,
                      pressedScale: 0.96,
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 11.h).r,
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest.withValues(
                            alpha: dark ? 0.5 : 0.7,
                          ),
                          borderRadius: BorderRadius.circular(22).r,
                          border: Border.all(
                            color: colors.outlineVariant.withValues(
                              alpha: dark ? 0.35 : 0.55,
                            ),
                          ),
                        ),
                        child: Center(
                          child: AppText(
                            t.review,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelLarge(context).copyWith(
                              color: colors.onSurface,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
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

class _PulsingStatusDot extends StatefulWidget {
  final Color color;
  const _PulsingStatusDot({required this.color});

  @override
  State<_PulsingStatusDot> createState() => _PulsingStatusDotState();
}

class _PulsingStatusDotState extends State<_PulsingStatusDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _controller.repeat(reverse: true);
    } else if (!run && _running) {
      _running = false;
      _controller
        ..stop()
        ..value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final scale = 0.8 + (_controller.value * 0.35);
        final opacity = 0.55 + (_controller.value * 0.45);
        return Transform.scale(
          scale: scale,
          child: Container(
            width: 7.r,
            height: 7.r,
            decoration: BoxDecoration(
              color: widget.color.withValues(alpha: opacity),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.color.withValues(alpha: 0.45 * opacity),
                  blurRadius: 4.r,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
