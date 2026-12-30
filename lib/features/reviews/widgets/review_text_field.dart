import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ReviewTextField extends StatelessWidget {
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final int maxLines;

  const ReviewTextField({
    super.key,
    this.initialValue,
    this.onChanged,
    this.hintText,
    this.maxLines = 4,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      maxLines: maxLines,
      style: AppTextStyles.bodyMedium(context).copyWith(height: 1.4),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.bodySmall(
          context,
        ).copyWith(color: colors.onSurfaceVariant.withValues(alpha: 0.6)),
        filled: true,
        fillColor: colors.surfaceContainerHighest.withValues(
          alpha: dark ? 0.36 : 0.48,
        ),
        contentPadding: const EdgeInsets.all(16).r,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18).r,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18).r,
          borderSide: BorderSide(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18).r,
          borderSide: const BorderSide(color: Color(0xFFFFB300), width: 1.6),
        ),
      ),
    );
  }
}
