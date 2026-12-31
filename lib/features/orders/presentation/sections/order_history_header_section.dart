import 'dart:ui';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/states/order_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/custom_app_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OrderHistoryHeaderSection extends StatelessWidget {
  const OrderHistoryHeaderSection({super.key, this.scrollOffset});

  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final orderState = context.watch<OrderCubit>().state;
    final total = orderState.maybeWhen(
      historyLoaded: (orders) => orders.length,
      orElse: () => 0,
    );
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    final toolbarHeight = 76.0 * scale;

    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      leadingWidth: 66.r,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 16.r),
        child: const CustomBackButton(),
      ),
      titleSpacing: 6.r,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: toolbarHeight,
      flexibleSpace: _FrostedHistoryBar(scrollOffset: scrollOffset),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'RECEIPTS & ORDERS',
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colors.primary,
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppText(
            t.orderHistory,
            style: AppTextStyles.headlineMedium(
              context,
            ).copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.5),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
      actions: [
        if (total > 0 && scale <= 1.35)
          Padding(
            padding: EdgeInsetsDirectional.only(end: 20.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h).r,
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: dark ? 0.22 : 0.12),
                borderRadius: BorderRadius.circular(14).r,
              ),
              child: AppText(
                '$total total',
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w900,
                  fontSize: 10.sp,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _FrostedHistoryBar extends StatelessWidget {
  const _FrostedHistoryBar({required this.scrollOffset});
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
