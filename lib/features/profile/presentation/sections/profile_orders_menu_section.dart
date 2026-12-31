import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/notifications/bloc/cubit/notifications_cubit.dart';
import 'package:bite_food_delivery/features/notifications/bloc/states/notifications_state.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_group.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileOrdersMenuSection extends StatelessWidget {
  const ProfileOrdersMenuSection({super.key});

  int _cartCount(BuildContext context) {
    try {
      return context.watch<CartCubit>().state.totalItems;
    } catch (_) {
      return 0;
    }
  }

  int _unreadCount(BuildContext context) {
    try {
      return context.watch<NotificationsCubit>().state.maybeWhen(
        loaded: (notifications) =>
            notifications.where((n) => !n.isRead).length,
        orElse: () => 0,
      );
    } catch (_) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isLoggedIn = context.watch<UserAuthCubit>().state.maybeWhen(
      loggedIn: (_) => true,
      orElse: () => false,
    );
    final cartCount = _cartCount(context);
    final unreadCount = _unreadCount(context);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return SliverPadding(
      padding: context.contentInsets(bottom: 18),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            if (!largeText) ...[
              HomeHeroEntrance(
                delayFraction: 0.08,
                offsetY: 16,
                child: Row(
                  children: [
                    Expanded(
                      child: _BentoShortcut(
                        icon: Icons.shopping_bag_rounded,
                        color: context.appColors.primary,
                        label: t.cart,
                        count: cartCount,
                        onTap: () =>
                            AppNavigation.push(context, '/cart_screen'),
                      ),
                    ),
                    10.horizontalSpace,
                    Expanded(
                      child: _BentoShortcut(
                        icon: Icons.favorite_rounded,
                        color: const Color(0xFFE53973),
                        label: t.favorites,
                        count: 0,
                        onTap: () => AppNavigation.push(context, '/favourite'),
                      ),
                    ),
                    10.horizontalSpace,
                    Expanded(
                      child: _BentoShortcut(
                        icon: Icons.notifications_rounded,
                        color: const Color(0xFF7C4DFF),
                        label: t.notifications,
                        count: unreadCount,
                        onTap: () =>
                            AppNavigation.push(context, '/notification'),
                      ),
                    ),
                  ],
                ),
              ),
              18.verticalSpace,
            ],
            HomeHeroEntrance(
              delayFraction: 0.20,
              offsetY: 16,
              child: ProfileMenuGroup(
                title: 'Activity',
                children: [
                  ProfileMenuTile(
                    icon: Icons.receipt_long_outlined,
                    iconColor: const Color(0xFFE68A00),
                    title: t.orderHistory,
                    onTap: () => AppNavigation.push(
                      context,
                      isLoggedIn ? '/order_history_screen' : '/login_screen',
                    ),
                  ),
                  if (largeText) ...[
                    ProfileMenuTile(
                      icon: Icons.shopping_bag_outlined,
                      iconColor: context.appColors.primary,
                      title: t.cart,
                      badgeText: cartCount > 0 ? '$cartCount' : null,
                      onTap: () => AppNavigation.push(context, '/cart_screen'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.favorite_border_rounded,
                      iconColor: const Color(0xFFE53973),
                      title: t.favorites,
                      onTap: () => AppNavigation.push(context, '/favourite'),
                    ),
                  ],
                  if (isLoggedIn)
                    ProfileMenuTile(
                      icon: Icons.rate_review_outlined,
                      iconColor: const Color(0xFF009688),
                      title: t.myReviews,
                      onTap: () =>
                          AppNavigation.push(context, '/my_reviews_screen'),
                    ),
                  if (largeText)
                    ProfileMenuTile(
                      icon: Icons.notifications_none_rounded,
                      iconColor: const Color(0xFF7C4DFF),
                      title: t.notifications,
                      badgeText: unreadCount > 0 ? '$unreadCount' : null,
                      onTap: () => AppNavigation.push(context, '/notification'),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BentoShortcut extends StatelessWidget {
  const _BentoShortcut({
    required this.icon,
    required this.color,
    required this.label,
    required this.count,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.94,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 13.h).r,
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.5),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.25 : 0.04),
              blurRadius: 12.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: dark ? 0.22 : 0.12),
                    borderRadius: BorderRadius.circular(13).r,
                  ),
                  child: Icon(icon, size: 19.r, color: color),
                ),
                if (count > 0)
                  Positioned(
                    top: -4.r,
                    right: -6.r,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 5.w,
                        vertical: 1.5.h,
                      ).r,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(10).r,
                        border: Border.all(
                          color: colors.surfaceContainerLow,
                          width: 1.5,
                        ),
                      ),
                      child: AppText(
                        count > 99 ? '99+' : '$count',
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: Colors.white,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            8.verticalSpace,
            AppText(
              label,
              style: AppTextStyles.labelSmall(
                context,
              ).copyWith(fontWeight: FontWeight.w800, fontSize: 10.5.sp),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
