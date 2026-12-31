import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/login_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/remember_me_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_social_button.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_switch_prompt.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class LoginActionsSection extends StatelessWidget {
  const LoginActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return SliverPadding(
      padding: context.contentInsets(top: 0, bottom: 28),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.24,
          offsetY: 20,
          child: BlocConsumer<UserAuthCubit, UserAuthState>(
            listener: (context, state) {
              state.whenOrNull(
                error: (message) => AppFeedback.showError(context, message),
              );
            },
            builder: (context, authState) {
              final isLoading = authState.maybeWhen(
                loading: () => true,
                orElse: () => false,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: HomeShimmerSweep(
                      radius: 26,
                      intensity: 0.34,
                      child: SizedBox(
                        width: double.infinity,
                        child: AppPrimaryButton(
                          label: t.logIn,
                          busy: isLoading,
                          borderRadius: 26,
                          trailing: Icon(
                            Icons.arrow_forward_rounded,
                            size: 18.r,
                            color: isLoading
                                ? colors.onSurface.withValues(alpha: 0.38)
                                : colors.onPrimary,
                          ),
                          onTap: () => context.read<LoginFormCubit>().submit(
                            context.read<UserAuthCubit>(),
                            context.read<RememberMeCubit>(),
                          ),
                        ),
                      ),
                    ),
                  ),
                  22.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          color: colors.outlineVariant.withValues(
                            alpha: dark ? 0.34 : 0.72,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 12.w),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest.withValues(
                            alpha: dark ? 0.36 : 0.70,
                          ),
                          borderRadius: BorderRadius.circular(12).r,
                        ),
                        child: AppText(
                          t.or.toUpperCase(),
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: colors.onSurfaceVariant,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: colors.outlineVariant.withValues(
                            alpha: dark ? 0.34 : 0.72,
                          ),
                        ),
                      ),
                    ],
                  ),
                  18.verticalSpace,
                  AuthSocialButton(
                    svgAsset: 'assets/svgs/google.svg',
                    label: 'Continue with Google',
                    isLoading: isLoading,
                    onTap: () {
                      context.read<UserAuthCubit>().signInWithGoogle();
                    },
                  ),
                  22.verticalSpace,
                  AuthSwitchPrompt(
                    promptText: t.dontHaveAnAccount,
                    actionText: t.signUp,
                    onTap: () => AppNavigation.push(context, '/signup_screen'),
                  ),
                  SafeArea(top: false, child: 8.verticalSpace),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
