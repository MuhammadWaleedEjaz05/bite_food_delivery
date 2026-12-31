import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/features/app_update/bloc/cubit/update_check_cubit.dart';
import 'package:bite_food_delivery/features/app_update/bloc/states/update_check_state.dart';
import 'package:bite_food_delivery/features/app_update/presentation/widgets/update_dialog.dart';

class DashboardBodySection extends StatelessWidget {
  const DashboardBodySection({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) =>
      BlocListener<UpdateCheckCubit, UpdateCheckState>(
        listener: (context, state) {
          state.whenOrNull(
            required: (latestVersion, updateUrl) {
              BiteUpdateDialog.show(
                context,
                latestVersion: latestVersion,
                updateUrl: updateUrl,
              );
            },
          );
        },
        child: child,
      );
}
