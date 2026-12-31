import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_edit_dialog.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_group.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PersonInfoDetailsSection extends StatelessWidget {
  const PersonInfoDetailsSection({super.key});

  void _showEdit(
    BuildContext context, {
    required String title,
    required String initialValue,
    required String fieldKey,
    required IconData icon,
    required Color accentColor,
  }) {
    showDialog(
      context: context,
      builder: (_) => BlocProvider.value(
        value: context.read<UserAuthCubit>(),
        child: ProfileEditDialog(
          title: title,
          initialValue: initialValue,
          fieldKey: fieldKey,
          icon: icon,
          accentColor: accentColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return SliverPadding(
      padding: context.contentInsets(bottom: 32),
      sliver: SliverToBoxAdapter(
        child: BlocBuilder<UserAuthCubit, UserAuthState>(
          builder: (context, state) {
            final user = state.whenOrNull(loggedIn: (u) => u);
            final fullName = user?.fullName ?? t.guestUser;
            final email = user?.email ?? '';
            final phone = user?.phoneNumber ?? '';
            final bio = user?.bio ?? '';

            return Column(
              children: [
                HomeHeroEntrance(
                  delayFraction: 0.14,
                  offsetY: 16,
                  child: ProfileMenuGroup(
                    title: 'Profile Details',
                    children: [
                      ProfileMenuTile(
                        icon: Icons.badge_outlined,
                        iconColor: colors.primary,
                        title: t.fullName,
                        subtitle: fullName,
                        onTap: () => _showEdit(
                          context,
                          title: t.fullName,
                          initialValue: fullName,
                          fieldKey: 'fullName',
                          icon: Icons.badge_outlined,
                          accentColor: colors.primary,
                        ),
                      ),
                      ProfileMenuTile(
                        icon: Icons.email_outlined,
                        iconColor: const Color(0xFF5B5CE6),
                        title: t.email,
                        subtitle: email.isEmpty ? 'No email added' : email,
                        badgeText: email.isEmpty ? 'Add' : null,
                        onTap: () => _showEdit(
                          context,
                          title: t.email,
                          initialValue: email,
                          fieldKey: 'email',
                          icon: Icons.email_outlined,
                          accentColor: const Color(0xFF5B5CE6),
                        ),
                      ),
                      ProfileMenuTile(
                        icon: Icons.phone_outlined,
                        iconColor: const Color(0xFF00A854),
                        title: t.phone,
                        subtitle: phone.isEmpty ? 'No phone added' : phone,
                        badgeText: phone.isEmpty ? 'Add' : null,
                        onTap: () => _showEdit(
                          context,
                          title: t.phone,
                          initialValue: phone,
                          fieldKey: 'phoneNumber',
                          icon: Icons.phone_outlined,
                          accentColor: const Color(0xFF00A854),
                        ),
                      ),
                      ProfileMenuTile(
                        icon: Icons.notes_outlined,
                        iconColor: const Color(0xFFE68A00),
                        title: 'Bio',
                        subtitle: bio.isEmpty ? 'No bio added' : bio,
                        badgeText: bio.isEmpty ? 'Add' : null,
                        onTap: () => _showEdit(
                          context,
                          title: 'Bio',
                          initialValue: bio,
                          fieldKey: 'bio',
                          icon: Icons.notes_outlined,
                          accentColor: const Color(0xFFE68A00),
                        ),
                      ),
                    ],
                  ),
                ),
                16.verticalSpace,
                HomeHeroEntrance(
                  delayFraction: 0.24,
                  offsetY: 16,
                  child: Container(
                    padding: EdgeInsets.all(15.r),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(22).r,
                      border: Border.all(
                        color: dark
                            ? Colors.white.withValues(alpha: 0.08)
                            : colors.outlineVariant.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40.r,
                          height: 40.r,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF00A854,
                            ).withValues(alpha: dark ? 0.20 : 0.12),
                            borderRadius: BorderRadius.circular(13).r,
                          ),
                          child: Icon(
                            Icons.shield_outlined,
                            size: 20.r,
                            color: const Color(0xFF00A854),
                          ),
                        ),
                        12.horizontalSpace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                'ACCOUNT SYNC',
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: const Color(0xFF00A854),
                                      fontSize: 9.5.sp,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.75,
                                    ),
                              ),
                              4.verticalSpace,
                              AppText(
                                'Changes save to your Bite account and are used for order updates and delivery contact.',
                                style: AppTextStyles.bodySmall(context)
                                    .copyWith(
                                      color: colors.onSurfaceVariant,
                                      height: 1.4,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
