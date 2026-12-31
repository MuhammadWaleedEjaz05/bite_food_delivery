import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/cart/presentation/widgets/cart_line_card.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_scroll_reveal.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/core/extensions/price_format.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartItemsSection extends StatelessWidget {
  const CartItemsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<CartCubit, CartState>(
    builder: (context, state) {
      return state.maybeWhen(
        loaded: (cart, pending, _) {
          final t = AppLocalizations.of(context)!;
          return SliverPadding(
            padding: context.contentInsets(top: 4, bottom: 14),
            sliver: SliverList.separated(
              itemCount: cart.cartItems.length,
              separatorBuilder: (_, _) => 14.verticalSpace,
              itemBuilder: (context, index) {
                final line = cart.cartItems[index];
                final busy = pending.contains(line.documentID);
                Future<void> change(int quantity) =>
                    context.read<CartCubit>().updateCartItem(
                      cartID: cart.cartID,
                      cartItem: line.copyWith(quantity: quantity),
                    );
            final sizeLabel = (line.selectedSize ?? '').trim();
            final flavors =
                (line.selectedFlavors ?? const <String>[]).isNotEmpty
                ? line.selectedFlavors!.join(', ')
                : (line.selectedFlavor ?? '').trim();
            final optionParts = <String>[
              if (sizeLabel.isNotEmpty) 'Size: $sizeLabel',
              if (flavors.isNotEmpty) flavors,
            ];

            final card = CartLineCard(
              key: ValueKey(line.documentID),
              name: line.product.name,
              options: optionParts.join(' · '),
              imageUrl: line.product.images.firstOrNull ?? '',
              price: context.priceLabel(line.totalPrice),
              quantity: line.quantity,
              quantityLabel: t.quantityLabel,
              increaseLabel: t.increaseQuantity,
              decreaseLabel: line.quantity == 1
                  ? t.removeFromCart
                  : t.decreaseQuantity,
              busy: busy,
              onIncrease: busy || line.quantity >= 99
                  ? null
                  : () => change(line.quantity + 1),
              onDecrease: busy ? null : () => change(line.quantity - 1),
              onRemove: busy ? null : () => change(0),
            );

            return HomeHeroEntrance(
              delayFraction: (index * 0.06).clamp(0.0, 0.35),
              offsetY: 18,
              child: HomeScrollReveal(
                key: ValueKey('cart_reveal_${line.documentID}'),
                index: index,
                builder: (context, _) => Dismissible(
                  key: ValueKey('dismiss_${line.documentID}'),
                  direction: busy
                      ? DismissDirection.none
                      : DismissDirection.endToStart,
                  background: Container(
                    alignment: AlignmentDirectional.centerEnd,
                    padding: EdgeInsetsDirectional.only(end: 22.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE53935),
                      borderRadius: BorderRadius.circular(24).r,
                    ),
                    child: Icon(
                      Icons.delete_rounded,
                      color: Colors.white,
                      size: 26.r,
                    ),
                  ),
                  confirmDismiss: (_) async {
                    await change(0);
                    return false;
                  },
                  child: card,
                ),
              ),
            );
          },
        ),
      );
        },
        orElse: () => const SliverToBoxAdapter(),
      );
    },
  );
}
