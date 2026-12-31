import 'dart:ui';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/checkout/bloc/cubit/checkout_cubit.dart';
import 'package:bite_food_delivery/features/checkout/bloc/states/checkout_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutActionSection extends StatelessWidget {
  const CheckoutActionSection({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<CheckoutCubit, CheckoutState>(
        listenWhen: (previous, current) =>
            previous.orderId != current.orderId && current.orderId != null,
        listener: (context, state) {
          context.read<OrderCubit>().loadOrderById(
            state.orderId!,
            notifyPlaced: true,
          );
        },
        builder: (context, state) {
          if (state.orderId != null || state.cardPending) {
            return const SizedBox.shrink();
          }
          final dark = Theme.of(context).brightness == Brightness.dark;
          final cart = context.watch<CartCubit>().state;
          final addresses = context.watch<AddressCubit>().state;
          final address = addresses.whenOrNull(
            loaded: (_, selectedAddress) => selectedAddress,
          );
          final loadedCart = cart.whenOrNull(loaded: (c, _, _) => c);
          final ready =
              loadedCart != null &&
              cart.validForCheckout &&
              address != null &&
              address.userID == loadedCart.userID;
          final c = context.read<CheckoutCubit>();
          final t = AppLocalizations.of(context)!;
          final VoidCallback? action;
          if (state.quote != null) {
            action = ready || state.failed ? c.place : null;
          } else if (ready) {
            action = () => c.review(loadedCart.cartID, address.addressID);
          } else {
            action = null;
          }

          final hasQuote = state.quote != null;
          final metaLabel = hasQuote ? t.total : t.subtotal;
          final metaAmount = hasQuote
              ? context.priceLabel(state.quote!.totalMinor / 100)
              : loadedCart != null
              ? context.priceLabel(loadedCart.totalPrice)
              : null;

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
                    padding: context.contentInsets(top: 10, bottom: 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (metaAmount != null) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                metaLabel.toUpperCase(),
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: context.appColors.onSurfaceVariant,
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.75,
                                    ),
                              ),
                              AppText(
                                metaAmount,
                                style: AppTextStyles.titleMedium(
                                  context,
                                ).copyWith(fontWeight: FontWeight.w900),
                              ),
                            ],
                          ),
                          10.verticalSpace,
                        ],
                        HomeShimmerSweep(
                          radius: 26,
                          intensity: 0.3,
                          child: AppPrimaryButton(
                            label: hasQuote ? t.order : t.checkoutReview,
                            busy: state.busy,
                            backgroundColor: hasQuote
                                ? AppPastelColors.neonLime
                                : null,
                            foregroundColor: hasQuote
                                ? const Color(0xFF141416)
                                : null,
                            borderRadius: 26,
                            onTap: action,
                          ),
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
