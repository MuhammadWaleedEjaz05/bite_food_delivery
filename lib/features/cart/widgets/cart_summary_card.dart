import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

/// Honest editorial receipt summary card with space-between alignment,
/// dashed receipt divider, and animated rolling subtotal counter.
class CartSummaryCard extends StatelessWidget {
  const CartSummaryCard({
    super.key,
    required this.label,
    required this.amount,
    required this.note,
    this.itemCount,
  });

  final String label;
  final String amount;
  final String note;
  final int? itemCount;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.34 : 0.05),
            blurRadius: 18.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_long_rounded,
                size: 16.r,
                color: colors.primary,
              ),
              6.horizontalSpace,
              Expanded(
                child: AppText(
                  'ORDER SUMMARY',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (itemCount != null && itemCount! > 0)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 3.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest.withValues(
                      alpha: dark ? 0.65 : 0.85,
                    ),
                    borderRadius: BorderRadius.circular(10).r,
                  ),
                  child: AppText(
                    itemCount == 1 ? '1 item' : '$itemCount items',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
            ],
          ),
          14.verticalSpace,
          if (!largeText) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  'Delivery & fees',
                  style: AppTextStyles.bodyMedium(
                    context,
                  ).copyWith(color: colors.onSurfaceVariant),
                ),
                8.horizontalSpace,
                Flexible(
                  child: AppText(
                    'Calculated at checkout',
                    textAlign: TextAlign.end,
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            14.verticalSpace,
          ],
          CustomPaint(
            size: const Size(double.infinity, 1),
            painter: _DashedDividerPainter(
              color: colors.outlineVariant.withValues(alpha: dark ? 0.45 : 0.7),
            ),
          ),
          14.verticalSpace,
          largeText
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      label,
                      style: AppTextStyles.titleMedium(
                        context,
                      ).copyWith(color: colors.onSurfaceVariant),
                    ),
                    4.verticalSpace,
                    _RollingAmount(amount: amount),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      label,
                      style: AppTextStyles.titleMedium(
                        context,
                      ).copyWith(fontWeight: FontWeight.w800),
                    ),
                    12.horizontalSpace,
                    Flexible(child: _RollingAmount(amount: amount)),
                  ],
                ),
          14.verticalSpace,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h).r,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: dark ? 0.14 : 0.06),
              borderRadius: BorderRadius.circular(14).r,
              border: Border.all(
                color: colors.primary.withValues(alpha: dark ? 0.22 : 0.12),
                width: 1.r,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 1.h),
                  child: Icon(
                    Icons.verified_outlined,
                    size: 15.r,
                    color: colors.primary,
                  ),
                ),
                8.horizontalSpace,
                Expanded(
                  child: AppText(
                    note,
                    style: AppTextStyles.bodySmall(context).copyWith(
                      color: colors.onSurfaceVariant,
                      fontSize: 11.5.sp,
                      height: 1.38,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RollingAmount extends StatelessWidget {
  const _RollingAmount({required this.amount});
  final String amount;

  @override
  Widget build(BuildContext context) => ClipRect(
    child: AnimatedSwitcher(
      duration: const Duration(milliseconds: 240),
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.35),
            end: Offset.zero,
          ).animate(anim),
          child: child,
        ),
      ),
      child: AppText(
        amount,
        key: ValueKey(amount),
        style: AppTextStyles.titleLarge(context).copyWith(
          fontWeight: FontWeight.w900,
          fontSize: 20.sp,
          letterSpacing: -0.4,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  );
}

class _DashedDividerPainter extends CustomPainter {
  const _DashedDividerPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.1;
    const dash = 5.0;
    const gap = 4.0;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, 0),
        Offset((x + dash).clamp(0.0, size.width), 0),
        paint,
      );
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedDividerPainter oldDelegate) =>
      oldDelegate.color != color;
}
