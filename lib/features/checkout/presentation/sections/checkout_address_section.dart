import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_selector_modal.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/checkout/bloc/cubit/checkout_cubit.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutAddressSection extends StatelessWidget {
  const CheckoutAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final addresses = context.watch<AddressCubit>().state;
    final cart = context.watch<CartCubit>().state;
    final checkout = context.watch<CheckoutCubit>().state;
    final address = addresses.whenOrNull(
      loaded: (_, selectedAddress) => selectedAddress,
    );
    final loadedCart = cart.whenOrNull(loaded: (c, _, _) => c);
    final owned =
        address != null &&
        loadedCart != null &&
        address.userID == loadedCart.userID;
    final t = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final canChange =
        !checkout.busy &&
        !checkout.cardPending &&
        checkout.orderId == null &&
        !(checkout.failed && checkout.quote != null);
    final step = checkout.orderId != null
        ? 2
        : checkout.quote != null
        ? 1
        : 0;
    final addressLine =
        checkout.quote?.deliveryAddress ??
        (owned
            ? '${address.street}, ${address.city}, ${address.country}'
            : t.selectAnAddress);
    final addressLabel = owned ? address.label : null;

    return SliverPadding(
      padding: context.contentInsets(top: 6, bottom: 14),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Animated 3-Step Checkout Progress Bar
            HomeHeroEntrance(
              delayFraction: 0.0,
              offsetY: 12,
              child: _CheckoutProgressTrack(step: step),
            ),
            16.verticalSpace,
            // Elevated Horizontal Delivery Address Card
            HomeHeroEntrance(
              delayFraction: 0.08,
              offsetY: 16,
              child: AppBouncingTap(
                onTap: canChange
                    ? () => showAddressSelectorModal(context)
                    : null,
                pressedScale: 0.98,
                child: Container(
                  padding: EdgeInsets.all(15.r),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(24).r,
                    border: Border.all(
                      color: dark
                          ? Colors.white.withValues(alpha: 0.08)
                          : colors.outlineVariant.withValues(alpha: 0.5),
                      width: 1.r,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: dark ? 0.32 : 0.05,
                        ),
                        blurRadius: 16.r,
                        offset: Offset(0, 6.h),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _PulsingAddressPin(
                        active: owned || checkout.quote != null,
                      ),
                      13.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 6.w,
                              runSpacing: 4.h,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                AppText(
                                  t.deliveryAddress2,
                                  style: AppTextStyles.labelSmall(context)
                                      .copyWith(
                                        color: colors.primary,
                                        fontSize: 9.5.sp,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.75,
                                      ),
                                ),
                                if (addressLabel != null &&
                                    addressLabel.trim().isNotEmpty &&
                                    checkout.quote == null)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 7.w,
                                      vertical: 2.h,
                                    ).r,
                                    decoration: BoxDecoration(
                                      color: colors.surfaceContainerHighest,
                                      borderRadius: BorderRadius.circular(8).r,
                                    ),
                                    child: AppText(
                                      addressLabel,
                                      style: AppTextStyles.labelSmall(context)
                                          .copyWith(
                                            fontSize: 9.5.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ),
                              ],
                            ),
                            5.verticalSpace,
                            AppText(
                              addressLine,
                              style: AppTextStyles.bodyMedium(context).copyWith(
                                fontWeight: FontWeight.w700,
                                height: 1.32,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      if (canChange) ...[
                        8.horizontalSpace,
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 6.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: colors.primary.withValues(
                              alpha: dark ? 0.20 : 0.10,
                            ),
                            borderRadius: BorderRadius.circular(14).r,
                          ),
                          child: AppText(
                            t.change,
                            style: AppTextStyles.labelSmall(context).copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w800,
                              fontSize: 10.5.sp,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            // Compact Cart Items Preview Strip (eliminates empty void before quote)
            if (loadedCart != null &&
                loadedCart.cartItems.isNotEmpty &&
                checkout.orderId == null) ...[
              12.verticalSpace,
              HomeHeroEntrance(
                delayFraction: 0.14,
                offsetY: 16,
                child: _CartPreviewStrip(cart: loadedCart),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CheckoutProgressTrack extends StatelessWidget {
  const _CheckoutProgressTrack({required this.step});
  final int step;

  @override
  Widget build(BuildContext context) {
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    const labels = ['Address', 'Review', 'Confirmed'];

    if (largeText) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h).r,
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16).r,
        ),
        child: AppText(
          'Step ${step + 1} of 3 · ${labels[step]}',
          style: AppTextStyles.labelMedium(
            context,
          ).copyWith(color: colors.primary, fontWeight: FontWeight.w800),
        ),
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h).r,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.45),
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            Flexible(
              flex: i == 2 ? 5 : 4,
              child: _StepDot(
                index: i,
                label: labels[i],
                done: i < step || step == 2,
                active: i == step && step < 2,
              ),
            ),
            if (i < labels.length - 1)
              Expanded(
                flex: 2,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w).r,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4).r,
                    child: Container(
                      height: 3.h,
                      color: colors.outlineVariant.withValues(
                        alpha: dark ? 0.35 : 0.5,
                      ),
                      alignment: AlignmentDirectional.centerStart,
                      child: AnimatedFractionallySizedBox(
                        duration: const Duration(milliseconds: 360),
                        curve: Curves.easeOutCubic,
                        widthFactor: i < step ? 1.0 : 0.0,
                        child: ColoredBox(
                          color: step == 2
                              ? const Color(0xFF00C853)
                              : colors.primary,
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({
    required this.index,
    required this.label,
    required this.done,
    required this.active,
  });

  final int index;
  final String label;
  final bool done;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final bg = done
        ? const Color(0xFF00C853)
        : active
        ? colors.primary
        : colors.surfaceContainerHighest;
    final fg = done || active ? Colors.white : colors.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutBack,
          width: 22.r,
          height: 22.r,
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          child: Center(
            child: done
                ? Icon(Icons.check_rounded, size: 13.r, color: Colors.white)
                : AppText(
                    '${index + 1}',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: fg,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
          ),
        ),
        4.horizontalSpace,
        Flexible(
          child: AppText(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.labelSmall(context).copyWith(
              color: done || active
                  ? colors.onSurface
                  : colors.onSurfaceVariant,
              fontWeight: done || active ? FontWeight.w800 : FontWeight.w600,
              fontSize: 10.5.sp,
            ),
          ),
        ),
      ],
    );
  }
}

class _PulsingAddressPin extends StatefulWidget {
  const _PulsingAddressPin({required this.active});
  final bool active;

  @override
  State<_PulsingAddressPin> createState() => _PulsingAddressPinState();
}

class _PulsingAddressPinState extends State<_PulsingAddressPin>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _pulse.repeat();
    } else if (!run && _running) {
      _running = false;
      _pulse
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final primary = context.appColors.primary;
    return SizedBox(
      width: 44.r,
      height: 44.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, _) {
              final t = _pulse.value;
              return Transform.scale(
                scale: 0.9 + t * 0.36,
                child: Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: primary.withValues(
                      alpha: ((1.0 - t) * (dark ? 0.28 : 0.16)).clamp(0.0, 0.3),
                    ),
                  ),
                ),
              );
            },
          ),
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: dark ? 0.22 : 0.12),
              borderRadius: BorderRadius.circular(14).r,
            ),
            child: Icon(
              widget.active
                  ? Icons.location_on_rounded
                  : Icons.add_location_alt_outlined,
              size: 21.r,
              color: primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _CartPreviewStrip extends StatelessWidget {
  const _CartPreviewStrip({required this.cart});
  final CartEntity cart;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final previewItems = cart.cartItems.take(3).toList();
    final firstName = cart.cartItems.first.product.name;
    final extraCount = cart.cartItems.length - 1;
    final summary = extraCount > 0
        ? '$firstName + $extraCount more'
        : firstName;
    final stageBg = dark ? const Color(0xFF21212B) : const Color(0xFFFAF6F2);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h).r,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.45),
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 34.r + (previewItems.length - 1) * 18.r,
            height: 36.r,
            child: Stack(
              children: [
                for (var i = 0; i < previewItems.length; i++)
                  PositionedDirectional(
                    start: i * 18.r,
                    child: Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: stageBg,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: colors.surfaceContainerLow,
                          width: 2,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: dark
                          ? AppNetworkImage(
                              url:
                                  previewItems[i].product.images.firstOrNull ??
                                  '',
                              width: 36.r,
                              height: 36.r,
                              radius: 18,
                              fit: BoxFit.cover,
                            )
                          : ColorFiltered(
                              colorFilter: const ColorFilter.mode(
                                Color(0xFFFAF6F2),
                                BlendMode.multiply,
                              ),
                              child: AppNetworkImage(
                                url:
                                    previewItems[i]
                                        .product
                                        .images
                                        .firstOrNull ??
                                    '',
                                width: 36.r,
                                height: 36.r,
                                radius: 18,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
              ],
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  cart.totalItems == 1
                      ? '1 ITEM IN ORDER'
                      : '${cart.totalItems} ITEMS IN ORDER',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.65,
                  ),
                ),
                2.verticalSpace,
                AppText(
                  summary,
                  style: AppTextStyles.labelMedium(
                    context,
                  ).copyWith(fontWeight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
