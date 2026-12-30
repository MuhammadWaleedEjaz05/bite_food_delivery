import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

class AppChoiceChip extends StatelessWidget {
  const AppChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.dotColor,
    this.accentColor,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? dotColor;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final activeBg = accentColor ?? context.appColors.primary;
    final activeFg =
        ThemeData.estimateBrightnessForColor(activeBg) == Brightness.dark
        ? Colors.white
        : const Color(0xFF141416);

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.93,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 8.h).r,
        decoration: BoxDecoration(
          color: selected ? activeBg : context.appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(22).r,
          border: Border.all(
            color: selected
                ? activeBg
                : context.appColors.outlineVariant.withValues(
                    alpha: dark ? 0.36 : 0.55,
                  ),
            width: 1.r,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: activeBg.withValues(alpha: dark ? 0.34 : 0.24),
                    blurRadius: 12.r,
                    offset: Offset(0, 4.h),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.16 : 0.03),
                    blurRadius: 6.r,
                    offset: Offset(0, 2.h),
                  ),
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (dotColor != null) ...[
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: 7.5.r,
                height: 7.5.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? activeFg : dotColor,
                ),
              ),
              6.horizontalSpace,
            ] else if (icon != null) ...[
              Icon(
                icon,
                size: 14.r,
                color: selected ? activeFg : context.appColors.onSurfaceVariant,
              ),
              5.horizontalSpace,
            ],
            Flexible(
              child: AppText(
                label,
                style: AppTextStyles.labelMedium(context).copyWith(
                  color: selected ? activeFg : context.appColors.onSurface,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  fontSize: 12.sp,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
