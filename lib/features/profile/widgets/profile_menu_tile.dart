import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String title;
  final String? subtitle;
  final String? badgeText;
  final Color? badgeColor;
  final VoidCallback onTap;
  final Widget? trailing;

  const ProfileMenuTile({
    super.key,
    required this.icon,
    this.iconColor,
    required this.title,
    this.subtitle,
    this.badgeText,
    this.badgeColor,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final effectiveIconColor = iconColor ?? colors.primary;
    final pillColor = badgeColor ?? effectiveIconColor;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.985,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13).r,
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: effectiveIconColor.withValues(
                      alpha: dark ? 0.20 : 0.12,
                    ),
                    borderRadius: BorderRadius.circular(13).r,
                  ),
                  child: Icon(icon, size: 20.r, color: effectiveIconColor),
                ),
                13.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        title,
                        style: AppTextStyles.bodyLarge(
                          context,
                        ).copyWith(fontWeight: FontWeight.w700),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty) ...[
                        2.verticalSpace,
                        AppText(
                          subtitle!,
                          style: AppTextStyles.bodySmall(
                            context,
                          ).copyWith(color: colors.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                if (badgeText != null && badgeText!.isNotEmpty) ...[
                  8.horizontalSpace,
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ).r,
                    decoration: BoxDecoration(
                      color: pillColor.withValues(alpha: dark ? 0.24 : 0.14),
                      borderRadius: BorderRadius.circular(12).r,
                    ),
                    child: AppText(
                      badgeText!,
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: pillColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
                6.horizontalSpace,
                trailing ??
                    Container(
                      width: 26.r,
                      height: 26.r,
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest.withValues(
                          alpha: dark ? 0.45 : 0.65,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.chevron_right_rounded,
                        size: 17.r,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
