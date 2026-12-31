import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/features/discovery/bloc/cubit/discovery_cubit.dart';
import 'package:bite_food_delivery/features/discovery/presentation/pages/discovery_screen.dart';
import 'package:bite_food_delivery/features/favourites/presentation/pages/favourites_screen.dart';

class DiscoveryScope extends StatelessWidget {
  const DiscoveryScope({super.key, this.category = '', this.savedOnly = false});
  final String category;
  final bool savedOnly;
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => Di.sl<DiscoveryCubit>()
      ..category(category)
      ..load(),
    child: savedOnly ? const FavouriteScreen() : const DiscoveryScreen(),
  );
}
