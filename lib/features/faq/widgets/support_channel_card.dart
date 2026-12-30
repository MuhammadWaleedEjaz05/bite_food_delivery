import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SupportChannelCard extends StatelessWidget {
  final IconData icon;
  final Color? accent;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const SupportChannelCard({
    super.key,
    required this.icon,
    this.accent,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final tint = accent ?? colors.primary;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.95,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(22).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.5),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.26 : 0.04),
              blurRadius: 14.r,
              offset: Offset(0, 5.h),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: dark ? 0.22 : 0.12),
                borderRadius: BorderRadius.circular(14).r,
              ),
              child: Icon(icon, color: tint, size: 22.r),
            ),
            10.verticalSpace,
            AppText(
              title,
              style: AppTextStyles.titleMedium(
                context,
              ).copyWith(fontWeight: FontWeight.w900),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            3.verticalSpace,
            AppText(
              subtitle,
              style: AppTextStyles.labelSmall(
                context,
              ).copyWith(color: colors.onSurfaceVariant, fontSize: 10.sp),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
