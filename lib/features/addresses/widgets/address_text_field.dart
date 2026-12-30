import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController? controller;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final Widget? prefixIcon;
  final String? errorText;

  const AddressTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.initialValue,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          label,
          style: AppTextStyles.labelSmall(context).copyWith(
            color: colors.onSurfaceVariant,
            fontWeight: FontWeight.w800,
          ),
        ),
        6.verticalSpace,
        TextFormField(
          controller: controller,
          initialValue: initialValue,
          onChanged: onChanged,
          keyboardType: keyboardType,
          style: AppTextStyles.bodyMedium(
            context,
          ).copyWith(fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.bodySmall(
              context,
            ).copyWith(color: colors.onSurfaceVariant.withValues(alpha: 0.55)),
            prefixIcon: prefixIcon != null
                ? IconTheme(
                    data: IconThemeData(
                      size: 19.r,
                      color: colors.onSurfaceVariant,
                    ),
                    child: prefixIcon!,
                  )
                : null,
            prefixIconConstraints: BoxConstraints(minWidth: 42.r),
            filled: true,
            fillColor: colors.surfaceContainerHighest.withValues(
              alpha: dark ? 0.36 : 0.48,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 13,
            ).r,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16).r,
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16).r,
              borderSide: BorderSide(
                color: dark
                    ? Colors.white.withValues(alpha: 0.08)
                    : colors.outlineVariant.withValues(alpha: 0.55),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16).r,
              borderSide: BorderSide(color: colors.primary, width: 1.6),
            ),
            errorText: errorText,
          ),
        ),
      ],
    );
  }
}
