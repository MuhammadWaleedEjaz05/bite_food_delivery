import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/features/checkout/bloc/cubit/checkout_cubit.dart';
import 'package:bite_food_delivery/features/checkout/presentation/pages/checkout_screen.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';

class CheckoutScope extends StatelessWidget {
  const CheckoutScope({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => Di.sl<CheckoutCubit>(),
    child: MultiBlocListener(
      listeners: [
        BlocListener<CartCubit, CartState>(
          listener: (context, state) =>
              context.read<CheckoutCubit>().invalidate(),
        ),
        BlocListener<AddressCubit, AddressState>(
          listener: (context, state) =>
              context.read<CheckoutCubit>().invalidate(),
        ),
      ],
      child: const CheckoutScreen(),
    ),
  );
}
