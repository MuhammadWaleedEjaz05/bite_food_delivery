import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/food_items/bloc/cubit/food_details_cubit.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FoodInfoSection extends StatelessWidget {
  const FoodInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FoodDetailsCubit>();
    final item = cubit.arguments.item;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;
    final isAvailable = cubit.available;
    final visual = categoryVisualFor(item.category);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return SliverPadding(
      padding: context.contentInsets(top: 0, bottom: 14),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.04,
          offsetY: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Real restaurant + category + availability eyebrow strip
              Wrap(
                spacing: 8.w,
                runSpacing: 6.h,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (cubit.arguments.restaurantName.trim().isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 9.w,
                        vertical: 4.5.h,
                      ).r,
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(
                          alpha: dark ? 0.20 : 0.10,
                        ),
                        borderRadius: BorderRadius.circular(18).r,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.storefront_rounded,
                            size: 13.r,
                            color: colors.primary,
                          ),
                          4.horizontalSpace,
                          Flexible(
                            child: AppText(
                              cubit.arguments.restaurantName,
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w800,
                                fontSize: 10.5.sp,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (item.category.trim().isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 9.w,
                        vertical: 4.5.h,
                      ).r,
                      decoration: BoxDecoration(
                        color: visual.accent.withValues(
                          alpha: dark ? 0.20 : 0.10,
                        ),
                        borderRadius: BorderRadius.circular(18).r,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(visual.icon, size: 13.r, color: visual.accent),
                          4.horizontalSpace,
                          Flexible(
                            child: AppText(
                              item.category,
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: visual.accent,
                                fontWeight: FontWeight.w800,
                                fontSize: 10.5.sp,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 9.w,
                      vertical: 4.5.h,
                    ).r,
                    decoration: BoxDecoration(
                      color:
                          (isAvailable ? const Color(0xFF00C853) : colors.error)
                              .withValues(alpha: dark ? 0.18 : 0.11),
                      borderRadius: BorderRadius.circular(18).r,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6.r,
                          height: 6.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isAvailable
                                ? const Color(0xFF00C853)
                                : colors.error,
                          ),
                        ),
                        5.horizontalSpace,
                        AppText(
                          isAvailable ? t.restaurantOpen : t.itemUnavailable,
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: isAvailable
                                ? const Color(0xFF00A844)
                                : colors.error,
                            fontWeight: FontWeight.w800,
                            fontSize: 10.5.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              10.verticalSpace,
              // Inline Title + Price Pill saves vertical space so flavors show above the fold
              if (largeText) ...[
                AppText(
                  item.name,
                  style: AppTextStyles.headlineLarge(context).copyWith(
                    fontWeight: FontWeight.w900,
                    fontSize: 25.sp,
                    letterSpacing: -0.6,
                    height: 1.1,
                  ),
                ),
                8.verticalSpace,
                _PricePill(price: context.priceLabel(item.price), dark: dark),
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppText(
                        item.name,
                        style: AppTextStyles.headlineLarge(context).copyWith(
                          fontWeight: FontWeight.w900,
                          fontSize: 23.sp,
                          letterSpacing: -0.55,
                          height: 1.12,
                        ),
                      ),
                    ),
                    12.horizontalSpace,
                    _PricePill(
                      price: context.priceLabel(item.price),
                      dark: dark,
                    ),
                  ],
                ),
              if (item.description.trim().isNotEmpty) ...[
                12.verticalSpace,
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.w,
                    vertical: 11.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(18).r,
                    border: Border.all(
                      color: colors.outlineVariant.withValues(
                        alpha: dark ? 0.34 : 0.48,
                      ),
                      width: 1.r,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'ABOUT THIS DISH',
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: colors.onSurfaceVariant,
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                      4.verticalSpace,
                      AppText(
                        item.description.trim(),
                        style: AppTextStyles.bodyMedium(context).copyWith(
                          color: colors.onSurface,
                          height: 1.42,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PricePill extends StatelessWidget {
  const _PricePill({required this.price, required this.dark});
  final String price;
  final bool dark;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h).r,
    decoration: BoxDecoration(
      color: dark ? Colors.white : const Color(0xFF141416),
      borderRadius: BorderRadius.circular(18).r,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: dark ? 0.30 : 0.14),
          blurRadius: 10.r,
          offset: Offset(0, 4.h),
        ),
      ],
    ),
    child: AppText(
      price,
      style: AppTextStyles.titleMedium(context).copyWith(
        color: dark ? const Color(0xFF141416) : Colors.white,
        fontWeight: FontWeight.w900,
        fontSize: 15.sp,
      ),
    ),
  );
}
