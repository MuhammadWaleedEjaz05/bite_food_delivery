import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

/// Unified 3-column bento stat dock (Rating | Delivery Time | Fee).
/// Stacks cleanly into rows when text scale > 135% so narrow phones never overflow.
class RestaurantServiceInfo extends StatelessWidget {
  const RestaurantServiceInfo({
    super.key,
    required this.rating,
    required this.time,
    required this.fee,
    required this.status,
    this.reviewsCount = 0,
    this.highlightFast = false,
  });

  final String rating;
  final String time;
  final String fee;
  final String status;
  final int reviewsCount;
  final bool highlightFast;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final ratingCell = _StatCell(
      icon: Icons.star_rounded,
      iconColor: const Color(0xFFFFA000),
      iconBg: const Color(0xFFFFA000).withValues(alpha: dark ? 0.20 : 0.12),
      value: rating,
      caption: reviewsCount > 0 ? '$reviewsCount reviews' : 'Rating',
    );
    final timeCell = _StatCell(
      icon: highlightFast ? Icons.bolt_rounded : Icons.schedule_rounded,
      iconColor: colors.primary,
      iconBg: colors.primary.withValues(alpha: dark ? 0.20 : 0.12),
      value: time,
      caption: 'Delivery',
    );
    final feeCell = _StatCell(
      icon: Icons.delivery_dining_rounded,
      iconColor: const Color(0xFF00B248),
      iconBg: const Color(0xFF00B248).withValues(alpha: dark ? 0.20 : 0.12),
      value: fee,
      caption: 'Fee',
    );

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h).r,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(22).r,
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: dark ? 0.36 : 0.55),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.28 : 0.05),
            blurRadius: 16.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: largeText
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ratingCell,
                Divider(
                  height: 18.h,
                  color: colors.outlineVariant.withValues(alpha: 0.4),
                ),
                timeCell,
                Divider(
                  height: 18.h,
                  color: colors.outlineVariant.withValues(alpha: 0.4),
                ),
                feeCell,
              ],
            )
          : IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(child: ratingCell),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    indent: 4.r,
                    endIndent: 4.r,
                    color: colors.outlineVariant.withValues(
                      alpha: dark ? 0.32 : 0.5,
                    ),
                  ),
                  Expanded(child: timeCell),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    indent: 4.r,
                    endIndent: 4.r,
                    color: colors.outlineVariant.withValues(
                      alpha: dark ? 0.32 : 0.5,
                    ),
                  ),
                  Expanded(child: feeCell),
                ],
              ),
            ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.caption,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 6.w).r,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 30.r,
          height: 30.r,
          decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, size: 16.r, color: iconColor),
        ),
        6.verticalSpace,
        AppText(
          value,
          textAlign: TextAlign.center,
          style: AppTextStyles.labelLarge(
            context,
          ).copyWith(fontWeight: FontWeight.w900, fontSize: 12.5.sp),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        2.verticalSpace,
        AppText(
          caption,
          textAlign: TextAlign.center,
          style: AppTextStyles.labelSmall(context).copyWith(
            color: context.appColors.onSurfaceVariant,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}
