import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

class AppFilterDisclosure extends StatelessWidget {
  const AppFilterDisclosure({
    super.key,
    required this.label,
    required this.child,
    this.leadingIcon = Icons.tune_rounded,
    this.badgeText,
    this.accentColor,
  });

  final String label;
  final Widget child;
  final IconData leadingIcon;
  final String? badgeText;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final accent = accentColor ?? colors.primary;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20).r,
      side: BorderSide(
        color: colors.outlineVariant.withValues(alpha: dark ? 0.34 : 0.52),
        width: 1.r,
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20).r,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.24 : 0.04),
            blurRadius: 14.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          maintainState: true,
          tilePadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h).r,
          childrenPadding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 14.h).r,
          shape: shape,
          collapsedShape: shape,
          backgroundColor: colors.surfaceContainerLow,
          collapsedBackgroundColor: colors.surfaceContainerLow,
          iconColor: colors.onSurface,
          collapsedIconColor: colors.onSurfaceVariant,
          leading: Container(
            width: 34.r,
            height: 34.r,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: dark ? 0.22 : 0.12),
              borderRadius: BorderRadius.circular(11).r,
            ),
            child: Icon(leadingIcon, size: 17.r, color: accent),
          ),
          title: Row(
            children: [
              Expanded(
                child: AppText(
                  label,
                  style: AppTextStyles.labelLarge(
                    context,
                  ).copyWith(fontWeight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (badgeText != null) ...[
                8.horizontalSpace,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 3.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: dark ? 0.22 : 0.12),
                    borderRadius: BorderRadius.circular(12).r,
                  ),
                  child: AppText(
                    badgeText!,
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: accent,
                      fontWeight: FontWeight.w800,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ],
            ],
          ),
          children: [child],
        ),
      ),
    );
  }
}
