import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileMenuGroup extends StatelessWidget {
  final List<Widget> children;
  final String? title;
  final Color? borderColor;

  const ProfileMenuGroup({
    super.key,
    required this.children,
    this.title,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    final card = Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color:
              borderColor ??
              (dark
                  ? Colors.white.withValues(alpha: 0.08)
                  : colors.outlineVariant.withValues(alpha: 0.5)),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.26 : 0.04),
            blurRadius: 14.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23).r,
        child: Column(
          children: [
            for (var i = 0; i < children.length; i++) ...[
              children[i],
              if (i < children.length - 1)
                Divider(
                  height: 1,
                  thickness: 0.7,
                  indent: 68.r,
                  endIndent: 16.r,
                  color: colors.outlineVariant.withValues(
                    alpha: dark ? 0.28 : 0.42,
                  ),
                ),
            ],
          ],
        ),
      ),
    );

    if (title == null || title!.trim().isEmpty) return card;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: 8.w, bottom: 8.h),
          child: AppText(
            title!.toUpperCase(),
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        card,
      ],
    );
  }
}
