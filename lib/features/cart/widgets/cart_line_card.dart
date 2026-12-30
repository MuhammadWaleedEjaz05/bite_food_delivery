import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_stepper_pill.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartLineCard extends StatelessWidget {
  const CartLineCard({
    super.key,
    required this.name,
    required this.options,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.quantityLabel,
    required this.increaseLabel,
    required this.decreaseLabel,
    required this.onIncrease,
    required this.onDecrease,
    this.onRemove,
    this.busy = false,
  });

  final String name,
      options,
      imageUrl,
      price,
      quantityLabel,
      increaseLabel,
      decreaseLabel;
  final int quantity;
  final VoidCallback? onIncrease, onDecrease, onRemove;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final stageBg = dark ? const Color(0xFF21212B) : const Color(0xFFFAF6F2);
    final optionChips = options
        .split(' · ')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final rawImage = AppNetworkImage(
      url: imageUrl,
      width: 82.r,
      height: 82.r,
      radius: 18,
      fit: BoxFit.cover,
      fallback: ColoredBox(
        color: stageBg,
        child: Center(
          child: Icon(
            Icons.fastfood_rounded,
            size: 28.r,
            color: colors.onSurfaceVariant.withValues(alpha: 0.42),
          ),
        ),
      ),
    );

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: busy ? 0.65 : 1.0,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.48),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.34 : 0.06),
              blurRadius: 18.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        padding: EdgeInsets.all(13.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Seamless cutout-blended product stage (zero nested white boxes)
                Container(
                  width: 82.r,
                  height: 82.r,
                  decoration: BoxDecoration(
                    color: stageBg,
                    borderRadius: BorderRadius.circular(18).r,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: dark
                      ? rawImage
                      : ColorFiltered(
                          colorFilter: const ColorFilter.mode(
                            Color(0xFFFAF6F2),
                            BlendMode.multiply,
                          ),
                          child: rawImage,
                        ),
                ),
                13.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: AppText(
                              name,
                              style: AppTextStyles.titleMedium(context)
                                  .copyWith(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15.5.sp,
                                    height: 1.18,
                                    letterSpacing: -0.2,
                                  ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (onRemove != null) ...[
                            6.horizontalSpace,
                            AppBouncingTap(
                              onTap: onRemove,
                              pressedScale: 0.84,
                              child: Tooltip(
                                message: decreaseLabel,
                                child: Container(
                                  width: 30.r,
                                  height: 30.r,
                                  decoration: BoxDecoration(
                                    color: colors.error.withValues(
                                      alpha: dark ? 0.16 : 0.08,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.delete_outline_rounded,
                                    size: 16.r,
                                    color: colors.error,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (optionChips.isNotEmpty) ...[
                        7.verticalSpace,
                        Wrap(
                          spacing: 6.r,
                          runSpacing: 5.r,
                          children: [
                            for (final chip in optionChips)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 3.h,
                                ).r,
                                decoration: BoxDecoration(
                                  color: colors.surfaceContainerHighest
                                      .withValues(alpha: dark ? 0.72 : 0.78),
                                  borderRadius: BorderRadius.circular(10).r,
                                ),
                                child: AppText(
                                  chip,
                                  style: AppTextStyles.labelSmall(context)
                                      .copyWith(
                                        color: colors.onSurfaceVariant,
                                        fontSize: 10.5.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            12.verticalSpace,
            Divider(
              height: 1,
              color: colors.outlineVariant.withValues(alpha: dark ? 0.25 : 0.4),
            ),
            11.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: ClipRect(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      transitionBuilder: (child, anim) => FadeTransition(
                        opacity: anim,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.3),
                            end: Offset.zero,
                          ).animate(anim),
                          child: child,
                        ),
                      ),
                      child: AppText(
                        price,
                        key: ValueKey(price),
                        style: AppTextStyles.titleMedium(context).copyWith(
                          color: colors.onSurface,
                          fontWeight: FontWeight.w900,
                          fontSize: 16.sp,
                          letterSpacing: -0.25,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
                10.horizontalSpace,
                AppStepperPill(
                  quantity: quantity,
                  compact: true,
                  onIncrease: onIncrease,
                  onDecrease: onDecrease,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
