import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

class AppRestaurantCard extends StatelessWidget {
  const AppRestaurantCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.onTap,
    this.favouriteButton,
    this.imageParallax = 0.0,
    this.highlightFast = false,
  });

  final String name, imageUrl, category, rating, deliveryTime, deliveryFee;
  final VoidCallback onTap;
  final Widget? favouriteButton;
  final double imageParallax;
  final bool highlightFast;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.97,
      child: Container(
        decoration: BoxDecoration(
          color: context.appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(26).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : context.appColors.outlineVariant.withValues(alpha: 0.45),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.36 : 0.07),
              blurRadius: 22.r,
              offset: Offset(0, 8.h),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Full-bleed Hero Photography Stage
            SizedBox(
              height: 176.r,
              width: double.infinity,
              child: ClipRect(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Transform.translate(
                      offset: Offset(0, imageParallax.clamp(-14.0, 14.0)),
                      child: Transform.scale(
                        scale: 1.12,
                        child: AppNetworkImage(
                          url: imageUrl,
                          height: 176.r,
                          width: double.infinity,
                          radius: 0,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Editorial gradient scrim for crisp foreground legibility
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0.0, 0.35, 0.65, 1.0],
                          colors: [
                            Colors.black.withValues(alpha: 0.34),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.08),
                            Colors.black.withValues(alpha: 0.64),
                          ],
                        ),
                      ),
                    ),
                    // Top-Left Real Delivery Time Glass Badge
                    PositionedDirectional(
                      top: 12.r,
                      start: 12.r,
                      child: _GlassPill(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              highlightFast
                                  ? Icons.bolt_rounded
                                  : Icons.schedule_rounded,
                              size: 13.r,
                              color: highlightFast
                                  ? const Color(0xFFDFFF32)
                                  : Colors.white,
                            ),
                            4.horizontalSpace,
                            AppText(
                              deliveryTime,
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 10.5.sp,
                              ),
                              maxLines: 1,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Top-Right Favorite Button
                    if (favouriteButton != null)
                      PositionedDirectional(
                        top: 10.r,
                        end: 10.r,
                        child: ClipOval(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.36),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  width: 1.r,
                                ),
                              ),
                              child: IconTheme.merge(
                                data: const IconThemeData(color: Colors.white),
                                child: favouriteButton!,
                              ),
                            ),
                          ),
                        ),
                      ),
                    // Bottom-Left Rating Floating Pill
                    PositionedDirectional(
                      bottom: 12.r,
                      start: 12.r,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 9.w,
                          vertical: 4.5.h,
                        ).r,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18).r,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.22),
                              blurRadius: 10.r,
                              offset: Offset(0, 3.h),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: const Color(0xFFFF9800),
                              size: 14.r,
                            ),
                            3.horizontalSpace,
                            AppText(
                              rating,
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: const Color(0xFF141416),
                                fontWeight: FontWeight.w900,
                                fontSize: 11.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Bottom-Right Delivery Fee Pill
                    if (!largeText)
                      PositionedDirectional(
                        bottom: 12.r,
                        end: 12.r,
                        child: _GlassPill(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.delivery_dining_rounded,
                                size: 13.r,
                                color: Colors.white.withValues(alpha: 0.92),
                              ),
                              4.horizontalSpace,
                              AppText(
                                deliveryFee,
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 10.5.sp,
                                    ),
                                maxLines: 1,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            // Editorial Footer Row
            Padding(
              padding: EdgeInsets.fromLTRB(15.r, 13.r, 14.r, 14.r),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          name,
                          style: AppTextStyles.titleMedium(context).copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 16.5.sp,
                            letterSpacing: -0.25,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        5.verticalSpace,
                        Wrap(
                          spacing: 8.w,
                          runSpacing: 4.h,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 3.h,
                              ).r,
                              decoration: BoxDecoration(
                                color: context.appColors.primary.withValues(
                                  alpha: dark ? 0.18 : 0.10,
                                ),
                                borderRadius: BorderRadius.circular(10).r,
                              ),
                              child: AppText(
                                category,
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: context.appColors.primary,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 10.5.sp,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (largeText)
                              AppText(
                                deliveryFee,
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: context.appColors.onSurfaceVariant,
                                    ),
                                maxLines: 1,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  10.horizontalSpace,
                  Container(
                    width: 38.r,
                    height: 38.r,
                    decoration: BoxDecoration(
                      color: dark ? Colors.white : const Color(0xFF141416),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: dark ? 0.35 : 0.16,
                          ),
                          blurRadius: 10.r,
                          offset: Offset(0, 4.h),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 16.r,
                        color: dark ? const Color(0xFF141416) : Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassPill extends StatelessWidget {
  const _GlassPill({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(18).r,
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h).r,
        decoration: BoxDecoration(
          color: const Color(0xFF101015).withValues(alpha: 0.62),
          borderRadius: BorderRadius.circular(18).r,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.18),
            width: 0.9.r,
          ),
        ),
        child: child,
      ),
    ),
  );
}
