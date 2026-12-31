import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/signup_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_switch_prompt.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SignupActionsSection extends StatelessWidget {
  const SignupActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return SliverPadding(
      padding: context.contentInsets(top: 0, bottom: 28),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.26,
          offsetY: 20,
          child: BlocConsumer<UserAuthCubit, UserAuthState>(
            listener: (context, state) {
              state.whenOrNull(
                created: () {
                  AppFeedback.showSuccess(
                    context,
                    'Account created successfully! Please log in.',
                  );
                  AppNavigation.back(context);
                },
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
                          label: t.signUp,
                          busy: isLoading,
                          borderRadius: 26,
                          trailing: Icon(
                            Icons.arrow_forward_rounded,
                            size: 18.r,
                            color: isLoading
                                ? colors.onSurface.withValues(alpha: 0.38)
                                : colors.onPrimary,
                          ),
                          onTap: () => context.read<SignupFormCubit>().submit(
                            context.read<UserAuthCubit>(),
                          ),
                        ),
                      ),
                    ),
                  ),
                  18.verticalSpace,
                  AuthSwitchPrompt(
                    promptText: 'Already have an account?',
                    actionText: t.logIn,
                    onTap: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      } else {
                        AppNavigation.push(context, '/login_screen');
                      }
                    },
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
