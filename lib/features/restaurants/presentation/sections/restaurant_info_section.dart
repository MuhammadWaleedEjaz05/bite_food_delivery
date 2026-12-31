import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurant_menu_cubit.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RestaurantInfoSection extends StatelessWidget {
  const RestaurantInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final item = context.read<RestaurantMenuCubit>().restaurant;
    return SliverPadding(
      padding: context.contentInsets(top: 2, bottom: 16),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.04,
          offsetY: 14,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                item.name,
                style: AppTextStyles.headlineLarge(context).copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 27.sp,
                  letterSpacing: -0.65,
                ),
              ),
              if (item.description.trim().isNotEmpty) ...[
                6.verticalSpace,
                AppText(
                  item.description.trim(),
                  style: AppTextStyles.bodyMedium(context).copyWith(
                    color: context.appColors.onSurfaceVariant,
                    height: 1.45,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              if (item.address.trim().isNotEmpty) ...[
                8.verticalSpace,
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14.r,
                      color: context.appColors.onSurfaceVariant,
                    ),
                    4.horizontalSpace,
                    Expanded(
                      child: AppText(
                        item.address.trim(),
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: context.appColors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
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
      ),
    );
  }
}
