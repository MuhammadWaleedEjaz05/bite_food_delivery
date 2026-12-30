import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';

class AppCategoryCard extends StatelessWidget {
  const AppCategoryCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.onTap,
    this.compact = false,
  });

  final String name, imageUrl;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final displayName = name.trim().toLowerCase() == 'deserts'
        ? 'Desserts'
        : name;
    final visual = categoryVisualFor(displayName);
    final bg = dark ? visual.darkBg : visual.lightBg;
    final iconColor = dark
        ? Color.lerp(visual.accent, Colors.white, 0.25)!
        : visual.accent;
    final stageSize = compact ? 54.r : 64.r;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.91,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: compact ? 66.r : 72.r,
          maxWidth: compact ? 84.r : 92.r,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: stageSize,
              height: stageSize,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(20).r,
                border: Border.all(
                  color: dark
                      ? Colors.white.withValues(alpha: 0.1)
                      : visual.accent.withValues(alpha: 0.16),
                  width: 1.r,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (dark ? Colors.black : visual.accent).withValues(
                      alpha: dark ? 0.32 : 0.12,
                    ),
                    blurRadius: 12.r,
                    offset: Offset(0, 5.h),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: AppNetworkImage(
                url: imageUrl,
                width: stageSize,
                height: stageSize,
                radius: 19,
                fit: BoxFit.cover,
                fallback: ColoredBox(
                  color: bg,
                  child: Center(
                    child: Icon(
                      visual.icon,
                      size: (compact ? 26 : 30).r,
                      color: iconColor,
                    ),
                  ),
                ),
              ),
            ),
            7.verticalSpace,
            AppText(
              displayName,
              textAlign: TextAlign.center,
              style: AppTextStyles.labelSmall(context).copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 11.5.sp,
                height: 1.15,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
