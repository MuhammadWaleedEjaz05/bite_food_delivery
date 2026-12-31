import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/review_editor_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/states/review_editor_state.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ReviewTargetSection extends StatelessWidget {
  final OrderEntity order;

  const ReviewTargetSection({super.key, required this.order});

  (RestaurantEntity?, String) _findRestaurant(BuildContext context) {
    try {
      final cubit = context.watch<RestaurantsCubit>();
      final state = cubit.state;
      final match = state.whenOrNull(
        loaded: (restaurants, _, _) {
          for (final r in restaurants) {
            if (r.id == order.restaurantId) return r;
          }
          return null;
        },
      );
      return (match, match?.name ?? cubit.getRestaurantNameById(order.restaurantId));
    } catch (_) {
      return (null, order.restaurantId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (restaurant, restaurantName) = _findRestaurant(context);
    final shortOrderId = order.orderId.length > 8
        ? order.orderId.substring(order.orderId.length - 8).toUpperCase()
        : order.orderId.toUpperCase();
    final formattedDate = DateFormat(
      'dd MMM yyyy, hh:mm a',
    ).format(order.orderPlacedAt);
    const amber = Color(0xFFD97706);
    final hero = AppHeroPalette.of(context, accentOverride: amber);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 18),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.0,
          offsetY: 16,
          child: AppHeroSurface(
            radius: 26,
            accentOverride: amber,
            child: Padding(
              padding: EdgeInsets.all(18.r),
              child: Row(
                children: [
                  Container(
                    width: 48.r,
                    height: 48.r,
                    decoration: BoxDecoration(
                      color: hero.chipBg,
                      borderRadius: BorderRadius.circular(15).r,
                      border: Border.all(color: hero.chipBorder),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: (restaurant?.logoUrl ?? '').trim().isNotEmpty
                        ? AppNetworkImage(
                            url: restaurant!.logoUrl,
                            width: 48.r,
                            height: 48.r,
                            radius: 15,
                            fit: BoxFit.cover,
                            fallback: Icon(
                              Icons.restaurant_rounded,
                              size: 23.r,
                              color: hero.chipFg,
                            ),
                          )
                        : Icon(
                            Icons.restaurant_rounded,
                            size: 23.r,
                            color: hero.chipFg,
                          ),
                  ),
                  13.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 2.5.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: hero.chipBg,
                            borderRadius: BorderRadius.circular(10).r,
                            border: Border.all(color: hero.chipBorder),
                          ),
                          child: AppText(
                            'DELIVERED',
                            style: AppTextStyles.labelSmall(context).copyWith(
                              color: hero.chipFg,
                              fontSize: 8.5.sp,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        5.verticalSpace,
                        AppText(
                          restaurantName,
                          style: AppTextStyles.titleMedium(context).copyWith(
                            color: hero.onHero,
                            fontWeight: FontWeight.w900,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        2.verticalSpace,
                        AppText(
                          '#$shortOrderId · $formattedDate',
                          style: AppTextStyles.labelSmall(
                            context,
                          ).copyWith(color: hero.onHeroMuted, fontSize: 10.sp),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (!largeText) ...[
                    8.horizontalSpace,
                    BlocBuilder<ReviewEditorCubit, ReviewEditorState>(
                      builder: (context, state) {
                        final avg =
                            (state.orderRating + state.restaurantRating) / 2;
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 7.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: hero.ctaBg,
                            borderRadius: BorderRadius.circular(14).r,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                size: 16.r,
                                color: hero.ctaFg,
                              ),
                              4.horizontalSpace,
                              AppText(
                                avg.toStringAsFixed(1),
                                style: AppTextStyles.labelLarge(context)
                                    .copyWith(
                                      color: hero.ctaFg,
                                      fontWeight: FontWeight.w900,
                                    ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
