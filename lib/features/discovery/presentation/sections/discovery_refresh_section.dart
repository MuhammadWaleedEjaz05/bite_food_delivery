import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/features/discovery/bloc/cubit/discovery_cubit.dart';

class DiscoveryRefreshSection extends StatelessWidget {
  const DiscoveryRefreshSection({super.key});
  @override
  Widget build(BuildContext context) => CupertinoSliverRefreshControl(
    onRefresh: context.read<DiscoveryCubit>().load,
  );
}
