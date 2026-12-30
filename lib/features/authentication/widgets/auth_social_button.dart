import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class AuthSocialButton extends StatelessWidget {
  final String svgAsset;
  final String? label;
  final VoidCallback? onTap;
  final bool isLoading;

  const AuthSocialButton({
    super.key,
    required this.svgAsset,
    required this.onTap,
    this.label,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final hasLabel = label != null && label!.isNotEmpty;

    return AppBouncingTap(
      onTap: isLoading ? null : onTap,
      pressedScale: hasLabel ? 0.97 : 0.92,
      child: Container(
        height: hasLabel ? 54.h : 54.r,
        width: hasLabel ? double.infinity : 54.r,
        padding: hasLabel
            ? EdgeInsets.symmetric(horizontal: 18.w)
            : EdgeInsets.zero,
        decoration: BoxDecoration(
          color: dark ? const Color(0xFF1D1D26) : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(hasLabel ? 26.r : 16.r),
          border: Border.all(
            color: colors.outlineVariant.withValues(alpha: dark ? 0.36 : 0.52),
            width: 1.1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.24 : 0.05),
              blurRadius: 12.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: isLoading
              ? Center(
                  key: const ValueKey('loading'),
                  child: SizedBox(
                    height: 22.r,
                    width: 22.r,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2.r,
                      color: colors.primary,
                    ),
                  ),
                )
              : hasLabel
              ? Row(
                  key: const ValueKey('labeled'),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 30.r,
                      height: 30.r,
                      decoration: BoxDecoration(
                        color: dark ? Colors.white : colors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: colors.outlineVariant.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          svgAsset,
                          height: 18.r,
                          width: 18.r,
                        ),
                      ),
                    ),
                    10.horizontalSpace,
                    Flexible(
                      child: AppText(
                        label!,
                        style: AppTextStyles.labelLarge(context).copyWith(
                          color: colors.onSurface,
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              : Center(
                  key: const ValueKey('icon_only'),
                  child: SvgPicture.asset(svgAsset, height: 26.r, width: 26.r),
                ),
        ),
      ),
    );
  }
}
