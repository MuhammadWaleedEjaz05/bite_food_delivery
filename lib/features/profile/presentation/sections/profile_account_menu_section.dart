import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_group.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ProfileAccountMenuSection extends StatelessWidget {
  const ProfileAccountMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isLoggedIn = context.watch<UserAuthCubit>().state.maybeWhen(
      loggedIn: (_) => true,
      orElse: () => false,
    );

    if (!isLoggedIn) return const SliverToBoxAdapter(child: SizedBox.shrink());

    return SliverPadding(
      padding: context.contentInsets(bottom: 18),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.14,
          offsetY: 16,
          child: ProfileMenuGroup(
            title: 'Account',
            children: [
              ProfileMenuTile(
                icon: Icons.person_outline_rounded,
                iconColor: context.appColors.primary,
                title: t.personalInfo,
                onTap: () => AppNavigation.push(context, '/person_info_screen'),
              ),
              ProfileMenuTile(
                icon: Icons.location_on_outlined,
                iconColor: const Color(0xFF00A854),
                title: t.address,
                onTap: () => AppNavigation.push(context, '/address_screen'),
              ),
              ProfileMenuTile(
                icon: Icons.credit_card_outlined,
                iconColor: const Color(0xFF5B5CE6),
                title: t.paymentMethod,
                onTap: () => AppNavigation.push(context, '/payment_screen'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
