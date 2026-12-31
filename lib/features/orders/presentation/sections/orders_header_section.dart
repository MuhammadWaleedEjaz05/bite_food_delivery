import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OrdersHeaderSection extends StatelessWidget {
  const OrdersHeaderSection({super.key, this.scrollOffset});

  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final session = context.watch<UserAuthCubit>().state;
    final orders = context.watch<OrderCubit>();
    final user = session.whenOrNull(loggedIn: (u) => u);
    final loggedIn = user != null;
    final hasActive =
        loggedIn &&
        orders.hasActiveOrder &&
        orders.activeOrder?.userId == user.id;
    final t = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final eyebrow = !loggedIn
        ? 'WELCOME'
        : hasActive
        ? 'LIVE TRACKING'
        : 'YOUR KITCHEN HUB';
    final toolbarHeight =
        72.r * MediaQuery.textScalerOf(context).scale(1).clamp(1, 2);

    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      titleSpacing: 20.r,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: toolbarHeight,
      flexibleSpace: _FrostedOrdersBar(scrollOffset: scrollOffset),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: Row(
              key: ValueKey(eyebrow),
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasActive) ...[
                  Container(
                    width: 6.r,
                    height: 6.r,
                    decoration: const BoxDecoration(
                      color: Color(0xFF00C853),
                      shape: BoxShape.circle,
                    ),
                  ),
                  5.horizontalSpace,
                ],
                Flexible(
                  child: AppText(
                    eyebrow,
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: hasActive
                          ? const Color(0xFF00B248)
                          : colors.primary,
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          AppText(
            t.ordersTab,
            style: AppTextStyles.headlineMedium(
              context,
            ).copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.5),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
      actions: [
        if (loggedIn)
          Padding(
            padding: EdgeInsetsDirectional.only(end: 20.r),
            child: AppBouncingTap(
              onTap: () => AppNavigation.push(context, '/order_history_screen'),
              pressedScale: 0.9,
              child: Container(
                width: 42.r,
                height: 42.r,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14).r,
                  border: Border.all(
                    color: dark
                        ? Colors.white.withValues(alpha: 0.08)
                        : colors.outlineVariant.withValues(alpha: 0.55),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: dark ? 0.25 : 0.05),
                      blurRadius: 10.r,
                      offset: Offset(0, 3.h),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.history_rounded,
                  size: 21.r,
                  color: colors.onSurface,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _FrostedOrdersBar extends StatelessWidget {
  const _FrostedOrdersBar({required this.scrollOffset});
  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final listener = scrollOffset;
    if (listener == null) return const SizedBox.shrink();
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ValueListenableBuilder<double>(
      valueListenable: listener,
      builder: (context, offset, _) {
        final t = (offset / 40.0).clamp(0.0, 1.0);
        if (t <= 0.01) return const SizedBox.shrink();
        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16 * t, sigmaY: 16 * t),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.appColors.surface.withValues(
                  alpha: (dark ? 0.78 : 0.88) * t,
                ),
                border: Border(
                  bottom: BorderSide(
                    color: context.appColors.outlineVariant.withValues(
                      alpha: (dark ? 0.32 : 0.45) * t,
                    ),
                    width: 0.8,
                  ),
                ),
              ),
              child: const SizedBox.expand(),
            ),
          ),
        );
      },
    );
  }
}
