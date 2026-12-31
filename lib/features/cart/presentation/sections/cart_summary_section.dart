import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import '../widgets/cart_summary_card.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';

class CartSummarySection extends StatelessWidget {
  const CartSummarySection({super.key});
  @override
  Widget build(BuildContext context) => BlocBuilder<CartCubit, CartState>(
    builder: (context, state) {
      return state.maybeWhen(
        loaded: (cart, _, _) {
          final t = AppLocalizations.of(context)!;
          return SliverPadding(
            padding: context.contentInsets(bottom: 120),
            sliver: SliverToBoxAdapter(
              child: HomeHeroEntrance(
                delayFraction: 0.16,
                offsetY: 20,
                child: CartSummaryCard(
                  label: t.subtotal,
                  amount: context.priceLabel(cart.totalPrice),
                  note: t.cartEstimate,
                  itemCount: cart.totalItems,
                ),
              ),
            ),
          );
        },
        orElse: () => const SliverToBoxAdapter(),
      );
    },
  );
}
