import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

class FoodOptionsHeading extends StatelessWidget {
  const FoodOptionsHeading({
    super.key,
    required this.label,
    this.subtitle,
    this.badge,
  });

  final String label;
  final String? subtitle;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: AppText(
                label,
                style: AppTextStyles.titleMedium(
                  context,
                ).copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.25),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (badge != null) ...[
              8.horizontalSpace,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: 3.5.h,
                ).r,
                decoration: BoxDecoration(
                  color: context.appColors.primary.withValues(
                    alpha: dark ? 0.22 : 0.10,
                  ),
                  borderRadius: BorderRadius.circular(12).r,
                ),
                child: AppText(
                  badge!,
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: context.appColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 9.5.sp,
                  ),
                ),
              ),
            ],
          ],
        ),
        if (subtitle != null) ...[
          3.verticalSpace,
          AppText(
            subtitle!,
            style: AppTextStyles.bodySmall(
              context,
            ).copyWith(color: context.appColors.onSurfaceVariant),
          ),
        ],
      ],
    );
  }
}
