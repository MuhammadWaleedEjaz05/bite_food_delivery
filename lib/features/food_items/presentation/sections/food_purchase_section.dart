import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/food_items/bloc/cubit/food_details_cubit.dart';
import 'package:bite_food_delivery/features/food_items/bloc/states/food_details_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_fly_to_cart.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_stepper_pill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FoodPurchaseSection extends StatelessWidget {
  const FoodPurchaseSection({super.key});

  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<FoodDetailsCubit, FoodDetailsState>(
    listenWhen: (previous, current) =>
        previous.result != current.result &&
        current.result == FoodActionResult.added,
    listener: (context, state) {
      AppFlyToCart.fly(context);
    },
    builder: (context, state) {
      final cubit = context.read<FoodDetailsCubit>();
      final dark = Theme.of(context).brightness == Brightness.dark;
      final strings = AppLocalizations.of(context)!;
      final message = switch (state.result) {
        FoodActionResult.added => strings.itemAddedToCart,
        FoodActionResult.failed => strings.cartAddFailed,
        FoodActionResult.signInRequired => strings.signInToOrder,
        FoodActionResult.unavailable => strings.itemUnavailable,
        FoodActionResult.idle => null,
      };

      return ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              color: context.appColors.surface.withValues(
                alpha: dark ? 0.86 : 0.90,
              ),
              border: Border(
                top: BorderSide(
                  color: context.appColors.outlineVariant.withValues(
                    alpha: dark ? 0.35 : 0.45,
                  ),
                  width: 0.9,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: dark ? 0.36 : 0.08),
                  blurRadius: 20.r,
                  offset: Offset(0, -6.h),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: context.contentInsets(top: 12, bottom: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (message != null)
                      Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: AppFeedback(
                          message: message,
                          actionLabel:
                              state.result == FoodActionResult.signInRequired
                              ? strings.login
                              : state.result == FoodActionResult.added
                              ? strings.viewCartAction
                              : null,
                          onAction:
                              state.result == FoodActionResult.signInRequired
                              ? () =>
                                    AppNavigation.push(context, '/login_screen')
                              : state.result == FoodActionResult.added
                              ? () =>
                                    AppNavigation.push(context, '/cart_screen')
                              : null,
                        ),
                      ),
                    Row(
                      children: [
                        AppStepperPill(
                          quantity: state.quantity,
                          onDecrease: state.submitting || state.quantity <= 1
                              ? null
                              : () => cubit.setQuantity(state.quantity - 1),
                          onIncrease: state.submitting || state.quantity >= 99
                              ? null
                              : () => cubit.setQuantity(state.quantity + 1),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: HomeShimmerSweep(
                            radius: 26,
                            intensity: 0.32,
                            child: AppPrimaryButton(
                              label: !cubit.available
                                  ? strings.itemUnavailable
                                  : state.submitting
                                  ? strings.savingItem
                                  : '${strings.addToCart} · ${context.priceLabel(cubit.total)}',
                              busy: state.submitting,
                              backgroundColor: AppPastelColors.neonLime,
                              foregroundColor: const Color(0xFF141416),
                              borderRadius: 26,
                              onTap: cubit.available ? cubit.addToCart : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
