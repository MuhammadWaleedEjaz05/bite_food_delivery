import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/states/order_state.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OrderHistoryFilterSection extends StatelessWidget {
  final bool showCompleted;
  final ValueChanged<bool> onFilterChanged;

  const OrderHistoryFilterSection({
    super.key,
    required this.showCompleted,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;
    final orderState = context.watch<OrderCubit>().state;
    final loadedOrders = orderState.whenOrNull(
      historyLoaded: (orders) => orders,
    );
    var ongoingCount = 0;
    var completedCount = 0;
    if (loadedOrders != null) {
      for (final o in loadedOrders) {
        final done =
            o.orderStatus == OrderStatus.delivered ||
            o.orderStatus == OrderStatus.cancelled;
        if (done) {
          completedCount++;
        } else {
          ongoingCount++;
        }
      }
    }

    return SliverPadding(
      padding: context.contentInsets(top: 6, bottom: 16),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.all(5.r),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24).r,
            border: Border.all(
              color: dark
                  ? Colors.white.withValues(alpha: 0.08)
                  : colors.outlineVariant.withValues(alpha: 0.5),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: dark ? 0.24 : 0.04),
                blurRadius: 12.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final segmentWidth = constraints.maxWidth / 2;
              return Stack(
                children: [
                  AnimatedPositionedDirectional(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    start: showCompleted ? segmentWidth : 0,
                    width: segmentWidth,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: dark ? Colors.white : const Color(0xFF141416),
                        borderRadius: BorderRadius.circular(19).r,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: dark ? 0.2 : 0.16,
                            ),
                            blurRadius: 10.r,
                            offset: Offset(0, 2.h),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: _SegmentButton(
                          label: t.ongoing,
                          count: largeText ? null : ongoingCount,
                          selected: !showCompleted,
                          hasData: loadedOrders != null,
                          onTap: () => onFilterChanged(false),
                        ),
                      ),
                      Expanded(
                        child: _SegmentButton(
                          label: t.history,
                          count: largeText ? null : completedCount,
                          selected: showCompleted,
                          hasData: loadedOrders != null,
                          onTap: () => onFilterChanged(true),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.count,
    required this.selected,
    required this.hasData,
    required this.onTap,
  });

  final String label;
  final int? count;
  final bool selected;
  final bool hasData;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final fg = selected
        ? (dark ? const Color(0xFF141416) : Colors.white)
        : colors.onSurfaceVariant;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.96,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 11.h, horizontal: 8.w).r,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: AppText(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.labelLarge(context).copyWith(
                  color: fg,
                  fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
                ),
              ),
            ),
            if (hasData && count != null) ...[
              6.horizontalSpace,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 6.w,
                  vertical: 1.5.h,
                ).r,
                decoration: BoxDecoration(
                  color: selected
                      ? (dark
                            ? const Color(0xFF141416).withValues(alpha: 0.14)
                            : Colors.white.withValues(alpha: 0.22))
                      : colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(10).r,
                ),
                child: AppText(
                  '$count',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: fg,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
