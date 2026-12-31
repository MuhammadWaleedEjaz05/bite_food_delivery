import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final IconData? trailingIcon;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const CustomElevatedButton({
    super.key,
    required this.text,
    this.icon,
    this.trailingIcon,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedTextColor =
        textColor ??
        (onTap == null
            ? context.appColors.primary
            : context.appColors.onPrimary);
    final resolvedIconColor = iconColor ?? resolvedTextColor;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(16).r,
        decoration: BoxDecoration(
          color: onTap == null
              ? context.appColors.surfaceContainerHighest
              : (backgroundColor ?? context.appColors.primary),
          borderRadius: BorderRadius.circular(15).r,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18.r, color: resolvedIconColor),
              8.horizontalSpace,
            ],
            AppText(
              text,
              style: (context.appTexts.labelLarge ?? const TextStyle())
                  .copyWith(
                    color: resolvedTextColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            if (trailingIcon != null) ...[
              8.horizontalSpace,
              Icon(trailingIcon, size: 18.r, color: resolvedIconColor),
            ],
          ],
        ),
      ),
    );
  }
}
