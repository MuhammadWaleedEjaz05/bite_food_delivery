import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_editor_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_editor_state.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressSaveSection extends StatelessWidget {
  final bool isUpdate;
  final String? addressId;

  const AddressSaveSection({super.key, required this.isUpdate, this.addressId});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<AddressEditorCubit>();
    final dark = Theme.of(context).brightness == Brightness.dark;

    return BlocConsumer<AddressEditorCubit, AddressEditorState>(
      listenWhen: (prev, curr) =>
          prev.isSaved != curr.isSaved ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        if (state.isSaved) {
          AppNavigation.back(context);
        } else if (state.errorMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) => ClipRect(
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
                  color: Colors.black.withValues(alpha: dark ? 0.34 : 0.08),
                  blurRadius: 18.r,
                  offset: Offset(0, -6.h),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: context.contentInsets(top: 12, bottom: 12),
                child: HomeShimmerSweep(
                  radius: 26,
                  intensity: 0.32,
                  child: AppPrimaryButton(
                    label: isUpdate ? t.updateAddress : t.saveAddress,
                    busy: state.isSubmitting,
                    borderRadius: 26,
                    onTap: () {
                      String? userId;
                      try {
                        userId = context.read<UserAuthCubit>().state.whenOrNull(
                          loggedIn: (user) => user.id,
                        );
                      } catch (_) {
                        userId = null;
                      }
                      userId ??= Di.sl.isRegistered<AuthRepository>()
                          ? Di.sl<AuthRepository>().currentUserId
                          : null;
                      cubit.save(
                        addressCubit: context.read<AddressCubit>(),
                        userId: userId ?? '',
                        addressId: addressId,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
