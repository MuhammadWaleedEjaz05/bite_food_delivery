import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RestaurantCartSection extends StatelessWidget {
  const RestaurantCartSection({super.key});

  CartEntity? _watchCart(BuildContext context) {
    try {
      final state = context.watch<CartCubit>().state;
      return state.whenOrNull(
        loaded: (cart, _, _) => cart.totalItems > 0 ? cart : null,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cart = _watchCart(context);
    final label = AppLocalizations.of(context)!.viewCartAction;
    final hasItems = cart != null;

    return SafeArea(
      top: false,
      child: Padding(
        padding: context.contentInsets(top: 8, bottom: 12),
        child: AppBouncingTap(
          onTap: () => AppNavigation.push(context, '/cart_screen'),
          pressedScale: 0.96,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28).r,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: HomeShimmerSweep(
                radius: 28,
                intensity: 0.24,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 13.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: hasItems
                        ? const Color(0xFF141418).withValues(alpha: 0.94)
                        : context.appColors.primary,
                    borderRadius: BorderRadius.circular(28).r,
                    border: Border.all(
                      color: hasItems
                          ? Colors.white.withValues(alpha: dark ? 0.14 : 0.08)
                          : Colors.white.withValues(alpha: 0.18),
                      width: 1.r,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:
                            (hasItems
                                    ? Colors.black
                                    : context.appColors.primary)
                                .withValues(alpha: hasItems ? 0.34 : 0.32),
                        blurRadius: 22.r,
                        offset: Offset(0, 8.h),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: hasItems
                        ? MainAxisAlignment.spaceBetween
                        : MainAxisAlignment.center,
                    children: [
                      if (hasItems) ...[
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          transitionBuilder: (child, anim) => ScaleTransition(
                            scale: anim,
                            child: FadeTransition(opacity: anim, child: child),
                          ),
                          child: Container(
                            key: ValueKey(cart.totalItems),
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 5.h,
                            ).r,
                            decoration: BoxDecoration(
                              color: AppPastelColors.neonLime,
                              borderRadius: BorderRadius.circular(14).r,
                            ),
                            child: AppText(
                              '${cart.totalItems}',
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: const Color(0xFF141416),
                                fontWeight: FontWeight.w900,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: AppText(
                            label,
                            style: AppTextStyles.labelLarge(context).copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        8.horizontalSpace,
                        AppText(
                          context.priceLabel(cart.totalPrice),
                          style: AppTextStyles.labelLarge(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                          maxLines: 1,
                        ),
                        6.horizontalSpace,
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 18.r,
                          color: AppPastelColors.neonLime,
                        ),
                      ] else ...[
                        Icon(
                          Icons.shopping_bag_outlined,
                          size: 18.r,
                          color: Colors.white,
                        ),
                        8.horizontalSpace,
                        Flexible(
                          child: AppText(
                            label,
                            style: AppTextStyles.labelLarge(context).copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        6.horizontalSpace,
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 17.r,
                          color: Colors.white,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
