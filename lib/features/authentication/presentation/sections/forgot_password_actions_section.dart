import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/forgot_password_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_switch_prompt.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordActionsSection extends StatelessWidget {
  const ForgotPasswordActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return SliverPadding(
      padding: context.contentInsets(top: 0, bottom: 28),
      sliver: SliverToBoxAdapter(
        child: BlocConsumer<UserAuthCubit, UserAuthState>(
          listener: (context, state) {
            final formCubit = context.read<ForgotPasswordFormCubit>();
            state.whenOrNull(
              initial: () {
                if (formCubit.state.isSubmitted) {
                  AppFeedback.showSuccess(context, t.passwordResetLinkSent);
                  AppNavigation.back(context);
                }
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
                HomeHeroEntrance(
                  delayFraction: 0.20,
                  offsetY: 18,
                  child: SizedBox(
                    width: double.infinity,
                    child: HomeShimmerSweep(
                      radius: 26,
                      intensity: 0.34,
                      child: SizedBox(
                        width: double.infinity,
                        child: AppPrimaryButton(
                          label: t.sendResetLink,
                          busy: isLoading,
                          borderRadius: 26,
                          trailing: Icon(
                            Icons.send_rounded,
                            size: 16.r,
                            color: isLoading
                                ? colors.onSurface.withValues(alpha: 0.38)
                                : colors.onPrimary,
                          ),
                          onTap: () => context
                              .read<ForgotPasswordFormCubit>()
                              .submit(context.read<UserAuthCubit>()),
                        ),
                      ),
                    ),
                  ),
                ),
                20.verticalSpace,
                const HomeHeroEntrance(
                  delayFraction: 0.28,
                  offsetY: 20,
                  child: _RecoveryStepsCard(),
                ),
                20.verticalSpace,
                HomeHeroEntrance(
                  delayFraction: 0.34,
                  offsetY: 18,
                  child: AuthSwitchPrompt(
                    promptText: 'Remembered your password?',
                    actionText: t.logIn,
                    onTap: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      } else {
                        AppNavigation.push(context, '/login_screen');
                      }
                    },
                  ),
                ),
                SafeArea(top: false, child: 8.verticalSpace),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RecoveryStepsCard extends StatelessWidget {
  const _RecoveryStepsCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF16161F) : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: dark ? 0.28 : 0.42),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.24 : 0.04),
            blurRadius: 16.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.route_rounded, size: 15.r, color: colors.primary),
              6.horizontalSpace,
              Expanded(
                child: AppText(
                  'HOW IT WORKS',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          14.verticalSpace,
          _StepRow(
            icon: Icons.mark_email_read_outlined,
            tint: colors.primary,
            title: 'Enter your email',
            subtitle: 'Use the email address linked to your Bite account.',
            showConnector: true,
          ),
          const _StepRow(
            icon: Icons.inbox_outlined,
            tint: Color(0xFF0EA5E9),
            title: 'Check your inbox',
            subtitle: 'Open the reset email (check spam or junk too).',
            showConnector: true,
          ),
          const _StepRow(
            icon: Icons.password_rounded,
            tint: Color(0xFF10B981),
            title: 'Set a new password',
            subtitle: 'Choose a fresh password, then return here to log in.',
            showConnector: false,
          ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.icon,
    required this.tint,
    required this.title,
    required this.subtitle,
    required this.showConnector,
  });

  final IconData icon;
  final Color tint;
  final String title;
  final String subtitle;
  final bool showConnector;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 34.r,
                height: 34.r,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: dark ? 0.18 : 0.12),
                  borderRadius: BorderRadius.circular(11).r,
                ),
                child: Icon(icon, size: 17.r, color: tint),
              ),
              if (showConnector)
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: EdgeInsets.symmetric(vertical: 4.h),
                    color: colors.outlineVariant.withValues(
                      alpha: dark ? 0.34 : 0.45,
                    ),
                  ),
                ),
            ],
          ),
          12.horizontalSpace,
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: showConnector ? 14.h : 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    title,
                    style: AppTextStyles.labelLarge(context).copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  2.verticalSpace,
                  AppText(
                    subtitle,
                    style: AppTextStyles.bodySmall(
                      context,
                    ).copyWith(color: colors.onSurfaceVariant, height: 1.35),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
