import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

class CheckoutTotalsCard extends StatelessWidget {
  const CheckoutTotalsCard({super.key, required this.rows});
  final Map<String, String> rows;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final entries = rows.entries.toList();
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  'CONFIRMED TOTAL',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h).r,
                decoration: BoxDecoration(
                  color: const Color(
                    0xFF00C853,
                  ).withValues(alpha: dark ? 0.2 : 0.12),
                  borderRadius: BorderRadius.circular(10).r,
                ),
                child: AppText(
                  'PKR',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: const Color(0xFF00A844),
                    fontWeight: FontWeight.w900,
                    fontSize: 9.5.sp,
                  ),
                ),
              ),
            ],
          ),
          12.verticalSpace,
          for (var i = 0; i < entries.length; i++) ...[
            if (i == entries.length - 1 && entries.length > 1) ...[
              10.verticalSpace,
              CustomPaint(
                size: const Size(double.infinity, 1),
                painter: _CheckoutDashedPainter(
                  color: colors.outlineVariant.withValues(
                    alpha: dark ? 0.45 : 0.7,
                  ),
                ),
              ),
              12.verticalSpace,
            ],
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: i == entries.length - 1 ? 2 : 5,
              ).r,
              child: largeText
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          entries[i].key,
                          style: i == entries.length - 1
                              ? AppTextStyles.titleMedium(
                                  context,
                                ).copyWith(fontWeight: FontWeight.w900)
                              : AppTextStyles.bodyMedium(
                                  context,
                                ).copyWith(color: colors.onSurfaceVariant),
                        ),
                        2.verticalSpace,
                        AppText(
                          entries[i].value,
                          style: i == entries.length - 1
                              ? AppTextStyles.titleLarge(
                                  context,
                                ).copyWith(fontWeight: FontWeight.w900)
                              : AppTextStyles.titleMedium(context),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: AppText(
                            entries[i].key,
                            style: i == entries.length - 1
                                ? AppTextStyles.titleMedium(
                                    context,
                                  ).copyWith(fontWeight: FontWeight.w900)
                                : AppTextStyles.bodyMedium(
                                    context,
                                  ).copyWith(color: colors.onSurfaceVariant),
                          ),
                        ),
                        12.horizontalSpace,
                        AppText(
                          entries[i].value,
                          style: i == entries.length - 1
                              ? AppTextStyles.titleLarge(context).copyWith(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20.sp,
                                  letterSpacing: -0.4,
                                )
                              : AppTextStyles.titleMedium(
                                  context,
                                ).copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CheckoutDashedPainter extends CustomPainter {
  const _CheckoutDashedPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.1;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, 0),
        Offset((x + 5.0).clamp(0.0, size.width), 0),
        p,
      );
      x += 9.0;
    }
  }

  @override
  bool shouldRepaint(covariant _CheckoutDashedPainter oldDelegate) =>
      oldDelegate.color != color;
}
