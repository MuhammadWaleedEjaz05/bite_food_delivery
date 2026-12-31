import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartCheckoutSection extends StatelessWidget {
  const CartCheckoutSection({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<CartCubit, CartState>(
    builder: (context, state) {
      return state.maybeWhen(
        loaded: (cart, pending, _) {
          final dark = Theme.of(context).brightness == Brightness.dark;
          final busy = pending.isNotEmpty;
          final enabled = state.validForCheckout && !busy;
          final t = AppLocalizations.of(context)!;

          return SafeArea(
        top: false,
        child: Padding(
          padding: context.contentInsets(top: 8, bottom: 12),
          child: Opacity(
            opacity: enabled || busy ? 1.0 : 0.55,
            child: AppBouncingTap(
              onTap: enabled
                  ? () => AppNavigation.push(context, '/checkout_screen')
                  : null,
              pressedScale: 0.96,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28).r,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: HomeShimmerSweep(
                    radius: 28,
                    intensity: 0.24,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 11.h,
                      ).r,
                      decoration: BoxDecoration(
                        color: const Color(0xFF141418).withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(28).r,
                        border: Border.all(
                          color: Colors.white.withValues(
                            alpha: dark ? 0.14 : 0.08,
                          ),
                          width: 1.r,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: dark ? 0.42 : 0.28,
                            ),
                            blurRadius: 22.r,
                            offset: Offset(0, 8.h),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 220),
                            transitionBuilder: (child, anim) => ScaleTransition(
                              scale: anim,
                              child: FadeTransition(
                                opacity: anim,
                                child: child,
                              ),
                            ),
                            child: Container(
                              key: ValueKey(state.totalItems),
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 6.h,
                              ).r,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(14).r,
                              ),
                              child: AppText(
                                '${state.totalItems}',
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 12.sp,
                                    ),
                              ),
                            ),
                          ),
                          12.horizontalSpace,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppText(
                                  t.subtotal.toUpperCase(),
                                  style: AppTextStyles.labelSmall(context)
                                      .copyWith(
                                        color: Colors.white.withValues(
                                          alpha: 0.62,
                                        ),
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.7,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                AppText(
                                  context.priceLabel(state.totalAmount),
                                  style: AppTextStyles.labelLarge(context)
                                      .copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          10.horizontalSpace,
                          Flexible(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.w,
                                vertical: 10.h,
                              ).r,
                              decoration: BoxDecoration(
                                color: AppPastelColors.neonLime,
                                borderRadius: BorderRadius.circular(22).r,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (busy) ...[
                                    SizedBox(
                                      width: 14.r,
                                      height: 14.r,
                                      child: const CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Color(0xFF141416),
                                      ),
                                    ),
                                    6.horizontalSpace,
                                  ],
                                  Flexible(
                                    child: AppText(
                                      t.checkout,
                                      style: AppTextStyles.labelMedium(context)
                                          .copyWith(
                                            color: const Color(0xFF141416),
                                            fontWeight: FontWeight.w900,
                                          ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  5.horizontalSpace,
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 16.r,
                                    color: const Color(0xFF141416),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
        },
        orElse: () => const SizedBox.shrink(),
      );
    },
  );
}
