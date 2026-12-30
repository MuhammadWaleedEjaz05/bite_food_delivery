import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressLabelChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const AddressLabelChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  (IconData, Color) _visualForLabel(BuildContext context, String label) =>
      switch (label.toLowerCase()) {
        'home' => (Icons.home_rounded, context.appColors.primary),
        'work' => (Icons.work_rounded, const Color(0xFF5B5CE6)),
        _ => (Icons.location_on_rounded, const Color(0xFFE68A00)),
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final (icon, accent) = _visualForLabel(context, label);

    return AppBouncingTap(
      onTap: onSelected,
      pressedScale: 0.93,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10).r,
        decoration: BoxDecoration(
          color: isSelected
              ? accent.withValues(alpha: dark ? 0.24 : 0.12)
              : colors.surfaceContainerHighest.withValues(
                  alpha: dark ? 0.35 : 0.55,
                ),
          borderRadius: BorderRadius.circular(18).r,
          border: Border.all(
            color: isSelected
                ? accent
                : dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.55),
            width: isSelected ? 1.6 : 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 17.r,
              color: isSelected ? accent : colors.onSurfaceVariant,
            ),
            7.horizontalSpace,
            Flexible(
              child: AppText(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.labelMedium(context).copyWith(
                  color: isSelected ? accent : colors.onSurface,
                  fontWeight: isSelected ? FontWeight.w900 : FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
