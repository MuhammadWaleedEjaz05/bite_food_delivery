import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/states/order_state.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class OrdersHistorySection extends StatelessWidget {
  const OrdersHistorySection({super.key});

  String _restaurantName(BuildContext context, String restaurantId) {
    try {
      return context.watch<RestaurantsCubit>().getRestaurantNameById(
        restaurantId,
      );
    } catch (_) {
      return restaurantId.isNotEmpty ? 'Kitchen #$restaurantId' : 'Order';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserAuthCubit, UserAuthState>(
      builder: (context, auth) {
        final user = auth.whenOrNull(loggedIn: (u) => u);
        if (user == null) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
        final t = AppLocalizations.of(context)!;
        final orderCubit = context.watch<OrderCubit>();
        final orderState = orderCubit.state;
        final loadedOrders = orderState.whenOrNull(
          historyLoaded: (orders) => orders,
        );
        final activeOrderId =
            orderCubit.hasActiveOrder &&
                orderCubit.activeOrder?.userId == user.id
            ? orderCubit.activeOrder?.orderId
            : null;
        final recentOrders = (loadedOrders ?? const <OrderEntity>[])
            .where((o) => o.orderId != activeOrderId)
            .take(3)
            .toList();
        final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

        final historySubtitle = loadedOrders != null
            ? (loadedOrders.isEmpty
                  ? t.noOrdersInHistory
                  : loadedOrders.length == 1
                  ? '1 saved receipt'
                  : '${loadedOrders.length} saved receipts')
            : 'Past receipts & reorder';

        return SliverPadding(
          padding: context.contentInsets(bottom: 12),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Quick Bento Action Pair
              HomeHeroEntrance(
                delayFraction: 0.14,
                offsetY: 16,
                child: largeText
                    ? Column(
                        children: [
                          _QuickActionTile(
                            icon: Icons.receipt_long_rounded,
                            tint: const Color(0xFF6E56CF),
                            title: t.orderHistory,
                            subtitle: historySubtitle,
                            onTap: () => AppNavigation.push(
                              context,
                              '/order_history_screen',
                            ),
                          ),
                          12.verticalSpace,
                          _QuickActionTile(
                            icon: Icons.restaurant_menu_rounded,
                            tint: context.appColors.primary,
                            title: t.browseRestaurants,
                            subtitle: 'Order something fresh',
                            onTap: () => AppNavigation.push(
                              context,
                              '/all_restaurants_screen',
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: _QuickActionTile(
                              icon: Icons.receipt_long_rounded,
                              tint: const Color(0xFF6E56CF),
                              title: t.orderHistory,
                              subtitle: historySubtitle,
                              onTap: () => AppNavigation.push(
                                context,
                                '/order_history_screen',
                              ),
                            ),
                          ),
                          12.horizontalSpace,
                          Expanded(
                            child: _QuickActionTile(
                              icon: Icons.restaurant_menu_rounded,
                              tint: context.appColors.primary,
                              title: 'Order Again',
                              subtitle: 'Explore kitchens',
                              onTap: () => AppNavigation.push(
                                context,
                                '/all_restaurants_screen',
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
              if (recentOrders.isEmpty) ...[
                16.verticalSpace,
                // Full-width portal card shown when no past receipts are loaded yet
                HomeHeroEntrance(
                  delayFraction: 0.22,
                  offsetY: 16,
                  child: _OrderHistoryPortalCard(
                    title: 'All Receipts & Reorder',
                    subtitle: historySubtitle,
                    actionLabel: t.seeAll,
                    onTap: () =>
                        AppNavigation.push(context, '/order_history_screen'),
                  ),
                ),
              ],

              // Recent Orders Preview (excluding the active hero order to avoid duplication)
              if (recentOrders.isNotEmpty) ...[
                20.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: AppText(
                        'Recent Orders',
                        style: AppTextStyles.titleLarge(
                          context,
                        ).copyWith(fontWeight: FontWeight.w900),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    8.horizontalSpace,
                    AppBouncingTap(
                      onTap: () =>
                          AppNavigation.push(context, '/order_history_screen'),
                      child: AppText(
                        t.seeAll,
                        style: AppTextStyles.labelMedium(context).copyWith(
                          color: context.appColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                12.verticalSpace,
                for (var i = 0; i < recentOrders.length; i++) ...[
                  AppStaggeredEntrance(
                    index: i,
                    child: _RecentOrderTile(
                      order: recentOrders[i],
                      restaurantName: _restaurantName(
                        context,
                        recentOrders[i].restaurantId,
                      ),
                      onTap: () {
                        final isOngoing =
                            recentOrders[i].orderStatus !=
                                OrderStatus.delivered &&
                            recentOrders[i].orderStatus !=
                                OrderStatus.cancelled;
                        AppNavigation.push(
                          context,
                          isOngoing
                              ? '/track_order_screen'
                              : '/order_history_screen',
                        );
                      },
                    ),
                  ),
                  if (i < recentOrders.length - 1) 10.verticalSpace,
                ],
              ],
            ]),
          ),
        );
      },
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.tint,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color tint;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.96,
      child: Container(
        padding: EdgeInsets.all(15.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.5),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.28 : 0.04),
              blurRadius: 14.r,
              offset: Offset(0, 5.h),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 42.r,
                  height: 42.r,
                  decoration: BoxDecoration(
                    color: tint.withValues(alpha: dark ? 0.22 : 0.12),
                    borderRadius: BorderRadius.circular(14).r,
                  ),
                  child: Icon(icon, size: 21.r, color: tint),
                ),
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 18.r,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
            14.verticalSpace,
            AppText(
              title,
              style: AppTextStyles.titleMedium(
                context,
              ).copyWith(fontWeight: FontWeight.w900),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            3.verticalSpace,
            AppText(
              subtitle,
              style: AppTextStyles.bodySmall(
                context,
              ).copyWith(color: colors.onSurfaceVariant),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderHistoryPortalCard extends StatelessWidget {
  const _OrderHistoryPortalCard({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final badge = SizedBox(
      width: 54.r,
      height: 46.r,
      child: Stack(
        alignment: AlignmentDirectional.centerStart,
        children: [
          PositionedDirectional(
            start: 12.r,
            child: Transform.rotate(
              angle: 0.12,
              child: Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: dark ? 0.20 : 0.12),
                  borderRadius: BorderRadius.circular(12).r,
                ),
              ),
            ),
          ),
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: dark ? 0.26 : 0.16),
              borderRadius: BorderRadius.circular(14).r,
              border: Border.all(color: colors.surfaceContainerLow, width: 1.5),
            ),
            child: Icon(
              Icons.history_rounded,
              size: 22.r,
              color: colors.primary,
            ),
          ),
        ],
      ),
    );

    final ctaPill = Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h).r,
      decoration: BoxDecoration(
        color: dark ? Colors.white : const Color(0xFF141416),
        borderRadius: BorderRadius.circular(20).r,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: AppText(
              actionLabel,
              style: AppTextStyles.labelMedium(context).copyWith(
                color: dark ? const Color(0xFF141416) : Colors.white,
                fontWeight: FontWeight.w900,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          5.horizontalSpace,
          Icon(
            Icons.arrow_forward_rounded,
            size: 14.r,
            color: dark ? const Color(0xFF141416) : Colors.white,
          ),
        ],
      ),
    );

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.97,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.5),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.28 : 0.04),
              blurRadius: 16.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        child: largeText
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  badge,
                  10.verticalSpace,
                  AppText(
                    title,
                    style: AppTextStyles.titleMedium(
                      context,
                    ).copyWith(fontWeight: FontWeight.w900),
                  ),
                  3.verticalSpace,
                  AppText(
                    subtitle,
                    style: AppTextStyles.bodySmall(
                      context,
                    ).copyWith(color: colors.onSurfaceVariant),
                  ),
                  12.verticalSpace,
                  ctaPill,
                ],
              )
            : Row(
                children: [
                  badge,
                  12.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          title,
                          style: AppTextStyles.titleMedium(
                            context,
                          ).copyWith(fontWeight: FontWeight.w900),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        3.verticalSpace,
                        AppText(
                          subtitle,
                          style: AppTextStyles.bodySmall(
                            context,
                          ).copyWith(color: colors.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  10.horizontalSpace,
                  ctaPill,
                ],
              ),
      ),
    );
  }
}

class _RecentOrderTile extends StatelessWidget {
  const _RecentOrderTile({
    required this.order,
    required this.restaurantName,
    required this.onTap,
  });

  final OrderEntity order;
  final String restaurantName;
  final VoidCallback onTap;

  Color _statusColor(BuildContext context, OrderStatus status) =>
      switch (status) {
        OrderStatus.received || OrderStatus.preparing => Colors.orange,
        OrderStatus.dispatched => context.appColors.primary,
        OrderStatus.delivered => const Color(0xFF00B248),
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

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final statusColor = _statusColor(context, order.orderStatus);
    final date = DateFormat('dd MMM, hh:mm a').format(order.orderPlacedAt);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.98,
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: dark ? 0.20 : 0.12),
                borderRadius: BorderRadius.circular(14).r,
              ),
              child: Icon(
                order.orderStatus == OrderStatus.delivered
                    ? Icons.check_circle_rounded
                    : order.orderStatus == OrderStatus.cancelled
                    ? Icons.cancel_rounded
                    : Icons.delivery_dining_rounded,
                size: 20.r,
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
                    style: AppTextStyles.labelLarge(
                      context,
                    ).copyWith(fontWeight: FontWeight.w800),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  4.verticalSpace,
                  Wrap(
                    spacing: 6.w,
                    runSpacing: 4.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7.w,
                          vertical: 2.h,
                        ).r,
                        decoration: BoxDecoration(
                          color: statusColor.withValues(
                            alpha: dark ? 0.20 : 0.12,
                          ),
                          borderRadius: BorderRadius.circular(8).r,
                        ),
                        child: AppText(
                          _statusLabel(t, order.orderStatus),
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: statusColor,
                            fontSize: 9.5.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      AppText(
                        date,
                        style: AppTextStyles.bodySmall(context).copyWith(
                          color: colors.onSurfaceVariant,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                  if (largeText) ...[
                    4.verticalSpace,
                    AppText(
                      context.priceLabel(order.totalPrice),
                      style: AppTextStyles.labelMedium(
                        context,
                      ).copyWith(fontWeight: FontWeight.w900),
                    ),
                  ],
                ],
              ),
            ),
            if (!largeText) ...[
              8.horizontalSpace,
              AppText(
                context.priceLabel(order.totalPrice),
                style: AppTextStyles.labelLarge(
                  context,
                ).copyWith(fontWeight: FontWeight.w900),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
