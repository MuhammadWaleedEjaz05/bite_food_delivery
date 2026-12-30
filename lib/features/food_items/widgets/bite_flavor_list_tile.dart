import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';

class BiteFlavorListTile extends StatelessWidget {
  const BiteFlavorListTile({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.isSelected,
    required this.onChanged,
  });

  final String title, imageUrl;
  final bool isSelected;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return AppBouncingTap(
      onTap: onChanged != null ? () => onChanged!(!isSelected) : null,
      pressedScale: 0.97,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h).r,
        decoration: BoxDecoration(
          color: isSelected
              ? colors.primary.withValues(alpha: dark ? 0.18 : 0.08)
              : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20).r,
          border: Border.all(
            color: isSelected
                ? colors.primary
                : colors.outlineVariant.withValues(alpha: dark ? 0.34 : 0.52),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? colors.primary.withValues(alpha: dark ? 0.22 : 0.12)
                  : Colors.black.withValues(alpha: dark ? 0.22 : 0.03),
              blurRadius: isSelected ? 14.r : 8.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14).r,
              child: AppNetworkImage(
                url: imageUrl,
                width: 48.r,
                height: 48.r,
                radius: 14,
                fit: BoxFit.cover,
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: AppText(
                title,
                style: AppTextStyles.bodyLarge(context).copyWith(
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            10.horizontalSpace,
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              width: 26.r,
              height: 26.r,
              decoration: BoxDecoration(
                color: isSelected ? colors.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? colors.primary
                      : colors.outlineVariant.withValues(alpha: 0.9),
                  width: 1.8,
                ),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: isSelected
                    ? Icon(
                        Icons.check_rounded,
                        key: const ValueKey('checked'),
                        size: 16.r,
                        color: Colors.white,
                      )
                    : const SizedBox.shrink(key: ValueKey('unchecked')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
