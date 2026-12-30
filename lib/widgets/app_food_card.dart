import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';

class AppFoodCard extends StatelessWidget {
  const AppFoodCard({
    super.key,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
    required this.onTap,
    required this.availabilityLabel,
    this.available = true,
    this.compact = false,
    this.favouriteButton,
  });

  final String name, subtitle, price, imageUrl, availabilityLabel;
  final bool available, compact;
  final VoidCallback onTap;
  final Widget? favouriteButton;

  Color _stageTint(bool dark) {
    if (dark) return const Color(0xFF21212B);
    return const Color(0xFFF6F2EE);
  }

  Color _pastelBg(bool dark) {
    final hash = name.codeUnits.fold(0, (a, b) => a + b);
    if (dark) {
      const darkPastels = [
        Color(0xFF1B2420),
        Color(0xFF19212E),
        Color(0xFF262218),
        Color(0xFF261D1A),
      ];
      return darkPastels[hash % darkPastels.length];
    }
    const lightPastels = [
      Color(0xFFEBF6EF),
      Color(0xFFEDF3FE),
      Color(0xFFFEF7E6),
      Color(0xFFFFEFEA),
    ];
    return lightPastels[hash % lightPastels.length];
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = compact
        ? context.appColors.surfaceContainerLow
        : _pastelBg(dark);
    final stageColor = _stageTint(dark);

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.965,
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : context.appColors.outlineVariant.withValues(alpha: 0.45),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.34 : 0.06),
              blurRadius: compact ? 18.r : 14.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: EdgeInsets.all(13.r),
          child: compact
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: _FoodCardCopy(
                        name: name,
                        subtitle: subtitle,
                        price: price,
                        available: available,
                        availabilityLabel: availabilityLabel,
                        compact: true,
                        favouriteButton: favouriteButton,
                      ),
                    ),
                    14.horizontalSpace,
                    _FoodImageStage(
                      url: imageUrl,
                      size: 96.r,
                      radius: 20,
                      bgColor: stageColor,
                      dark: dark,
                      available: available,
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        AspectRatio(
                          aspectRatio: 4 / 3,
                          child: Container(
                            decoration: BoxDecoration(
                              color: stageColor,
                              borderRadius: BorderRadius.circular(18).r,
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: ColorFiltered(
                              colorFilter: dark
                                  ? const ColorFilter.mode(
                                      Colors.transparent,
                                      BlendMode.srcOver,
                                    )
                                  : ColorFilter.mode(
                                      stageColor,
                                      BlendMode.multiply,
                                    ),
                              child: AppNetworkImage(
                                url: imageUrl,
                                width: double.infinity,
                                radius: 18,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        if (favouriteButton != null)
                          PositionedDirectional(
                            top: 8.r,
                            end: 8.r,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.36),
                                shape: BoxShape.circle,
                              ),
                              child: IconTheme.merge(
                                data: const IconThemeData(color: Colors.white),
                                child: favouriteButton!,
                              ),
                            ),
                          ),
                      ],
                    ),
                    12.verticalSpace,
                    _FoodCardCopy(
                      name: name,
                      subtitle: subtitle,
                      price: price,
                      available: available,
                      availabilityLabel: availabilityLabel,
                      compact: false,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _FoodImageStage extends StatelessWidget {
  const _FoodImageStage({
    required this.url,
    required this.size,
    required this.radius,
    required this.bgColor,
    required this.dark,
    required this.available,
  });

  final String url;
  final double size;
  final double radius;
  final Color bgColor;
  final bool dark;
  final bool available;

  @override
  Widget build(BuildContext context) {
    final image = AppNetworkImage(
      url: url,
      width: size,
      height: size,
      radius: radius,
      fit: BoxFit.cover,
      fallback: ColoredBox(
        color: bgColor,
        child: Center(
          child: Icon(
            Icons.fastfood_rounded,
            size: 30.r,
            color: context.appColors.onSurfaceVariant.withValues(alpha: 0.42),
          ),
        ),
      ),
    );

    // Blend pure-white product cutout backgrounds seamlessly into the warm
    // light-mode stage without drawing a harsh inner box border.
    final blended = dark
        ? image
        : ColorFiltered(
            colorFilter: const ColorFilter.mode(
              Color(0xFFFAF6F2),
              BlendMode.multiply,
            ),
            child: image,
          );

    return Opacity(
      opacity: available ? 1.0 : 0.52,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: dark ? bgColor : const Color(0xFFFAF6F2),
          borderRadius: BorderRadius.circular(radius).r,
        ),
        clipBehavior: Clip.antiAlias,
        child: blended,
      ),
    );
  }
}

class _FoodCardCopy extends StatelessWidget {
  const _FoodCardCopy({
    required this.name,
    required this.subtitle,
    required this.price,
    required this.available,
    required this.availabilityLabel,
    required this.compact,
    this.favouriteButton,
  });

  final String name, subtitle, price, availabilityLabel;
  final bool available, compact;
  final Widget? favouriteButton;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppText(
          name,
          style: AppTextStyles.titleMedium(context).copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 15.5.sp,
            height: 1.18,
            letterSpacing: -0.25,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (subtitle.trim().isNotEmpty) ...[
          5.verticalSpace,
          AppText(
            subtitle.trim(),
            style: AppTextStyles.bodySmall(context).copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 12.sp,
              height: 1.32,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        11.verticalSpace,
        Wrap(
          spacing: 8.w,
          runSpacing: 6.h,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            AppText(
              price,
              style: AppTextStyles.titleSmall(context).copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.w900,
                fontSize: 14.5.sp,
                letterSpacing: -0.2,
              ),
              maxLines: 1,
            ),
            if (available)
              Container(
                width: 30.r,
                height: 30.r,
                decoration: BoxDecoration(
                  color: dark ? Colors.white : const Color(0xFF141416),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: dark ? 0.35 : 0.18),
                      blurRadius: 8.r,
                      offset: Offset(0, 3.h),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.add_rounded,
                  color: dark ? const Color(0xFF141416) : Colors.white,
                  size: 17.r,
                ),
              )
            else
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h).r,
                decoration: BoxDecoration(
                  color: colors.error.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10).r,
                ),
                child: AppText(
                  availabilityLabel,
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.error,
                    fontWeight: FontWeight.w800,
                    fontSize: 10.sp,
                  ),
                ),
              ),
            if (compact && favouriteButton != null)
              Container(
                width: 32.r,
                height: 32.r,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest.withValues(
                    alpha: dark ? 0.75 : 0.65,
                  ),
                  shape: BoxShape.circle,
                ),
                child: FittedBox(
                  child: IconTheme.merge(
                    data: IconThemeData(color: colors.onSurfaceVariant),
                    child: favouriteButton!,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
