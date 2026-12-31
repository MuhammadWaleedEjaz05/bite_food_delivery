import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/delivery_location_button.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_cart_button.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_selector_modal.dart';

class HomeHeaderSection extends StatelessWidget {
  const HomeHeaderSection({super.key, this.scrollOffset});

  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final toolbarHeight =
        68.r * MediaQuery.textScalerOf(context).scale(1).clamp(1, 2);

    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: toolbarHeight,
      titleSpacing: 20.r,
      flexibleSpace: _FrostedHeaderBackground(scrollOffset: scrollOffset),
      title: BlocBuilder<AddressCubit, AddressState>(
        builder: (context, state) => DeliveryLocationButton(
          label: AppLocalizations.of(context)!.homeDeliverTo,
          address: state.maybeWhen(
            loaded: (_, selectedAddress) =>
                selectedAddress?.street ??
                AppLocalizations.of(context)!.selectDeliveryAddress,
            selected: (selectedAddress) => selectedAddress.street,
            orElse: () => AppLocalizations.of(context)!.selectDeliveryAddress,
          ),
          onTap: () => showAddressSelectorModal(context),
        ),
      ),
      actions: [
        BlocBuilder<CartCubit, CartState>(
          builder: (context, state) => HomeCartButton(
            count: state.totalItems,
            label: AppLocalizations.of(context)!.cart,
            onTap: () => AppNavigation.push(context, '/cart_screen'),
          ),
        ),
      ],
    );
  }
}

class _FrostedHeaderBackground extends StatelessWidget {
  const _FrostedHeaderBackground({required this.scrollOffset});
  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final listener = scrollOffset;
    if (listener == null) return const SizedBox.shrink();
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ValueListenableBuilder<double>(
      valueListenable: listener,
      builder: (context, offset, _) {
        final t = (offset / 44.0).clamp(0.0, 1.0);
        if (t <= 0.01) return const SizedBox.shrink();
        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16 * t, sigmaY: 16 * t),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.appColors.surface.withValues(
                  alpha: (dark ? 0.78 : 0.84) * t,
                ),
                border: Border(
                  bottom: BorderSide(
                    color: context.appColors.outlineVariant.withValues(
                      alpha: (dark ? 0.32 : 0.45) * t,
                    ),
                    width: 0.8,
                  ),
                ),
              ),
              child: const SizedBox.expand(),
            ),
          ),
        );
      },
    );
  }
}
