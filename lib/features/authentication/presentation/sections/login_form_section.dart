import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/login_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/login_form_state.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/remember_me_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/remember_me_state.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class LoginFormSection extends StatefulWidget {
  const LoginFormSection({super.key});

  @override
  State<LoginFormSection> createState() => _LoginFormSectionState();
}

class _LoginFormSectionState extends State<LoginFormSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shakeController;
  String? _lastEmailError;
  String? _lastPasswordError;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _maybeShake(LoginFormState state) {
    final addedEmailErr =
        state.emailError != null && state.emailError != _lastEmailError;
    final addedPassErr =
        state.passwordError != null &&
        state.passwordError != _lastPasswordError;
    _lastEmailError = state.emailError;
    _lastPasswordError = state.passwordError;

    if ((addedEmailErr || addedPassErr) && shouldRunContinuousMotion(context)) {
      _shakeController.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final formCubit = context.read<LoginFormCubit>();

    return SliverPadding(
      padding: context.contentInsets(top: 0, bottom: 18),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.12,
          offsetY: 20,
          child: BlocConsumer<LoginFormCubit, LoginFormState>(
            listener: (context, state) => _maybeShake(state),
            builder: (context, state) {
              return AnimatedBuilder(
                animation: _shakeController,
                builder: (context, child) {
                  final p = _shakeController.value;
                  final decay = 1.0 - p;
                  final offsetX = math.sin(p * math.pi * 6) * 7.0 * decay;
                  return Transform.translate(
                    offset: Offset(offsetX, 0),
                    child: child,
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(18.r),
                  decoration: BoxDecoration(
                    color: dark
                        ? const Color(0xFF181822)
                        : colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(24).r,
                    border: Border.all(
                      color: colors.outlineVariant.withValues(
                        alpha: dark ? 0.30 : 0.45,
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: dark ? 0.28 : 0.05,
                        ),
                        blurRadius: 18.r,
                        offset: Offset(0, 6.h),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Crisp eyebrow header + reactive Saved email indicator
                      Row(
                        children: [
                          Icon(
                            Icons.key_rounded,
                            size: 14.r,
                            color: colors.primary,
                          ),
                          6.horizontalSpace,
                          Expanded(
                            child: AppText(
                              'CREDENTIALS',
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: colors.onSurfaceVariant,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.0,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          BlocBuilder<RememberMeCubit, RememberMeState>(
                            builder: (context, rememberState) =>
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  transitionBuilder: (child, anim) =>
                                      ScaleTransition(
                                        scale: anim,
                                        child: FadeTransition(
                                          opacity: anim,
                                          child: child,
                                        ),
                                      ),
                                  child: rememberState.isRememberMe
                                      ? Container(
                                          key: const ValueKey('saved'),
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8.w,
                                            vertical: 3.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: colors.primary.withValues(
                                              alpha: dark ? 0.22 : 0.12,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ).r,
                                          ),
                                          child: AppText(
                                            'Email saved',
                                            style:
                                                AppTextStyles.labelSmall(
                                                  context,
                                                ).copyWith(
                                                  color: colors.primary,
                                                  fontSize: 9.5.sp,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                          ),
                                        )
                                      : const SizedBox.shrink(
                                          key: ValueKey('not_saved'),
                                        ),
                                ),
                          ),
                        ],
                      ),
                      16.verticalSpace,
                      AuthTextField(
                        label: t.email,
                        hintText: 'name@example.com',
                        initialValue: state.email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        onChanged: formCubit.setEmail,
                        errorText: state.emailError,
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      16.verticalSpace,
                      AuthTextField(
                        label: t.password,
                        hintText: '••••••••',
                        isPassword: true,
                        isPasswordVisible: state.isPasswordVisible,
                        onTogglePassword: formCubit.togglePasswordVisibility,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        onFieldSubmitted: (_) => formCubit.submit(
                          context.read<UserAuthCubit>(),
                          context.read<RememberMeCubit>(),
                        ),
                        onChanged: formCubit.setPassword,
                        errorText: state.passwordError,
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                      ),
                      16.verticalSpace,
                      Container(
                        height: 1,
                        color: colors.outlineVariant.withValues(
                          alpha: dark ? 0.22 : 0.30,
                        ),
                      ),
                      14.verticalSpace,
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 10.w,
                          runSpacing: 8.h,
                          children: [
                            BlocBuilder<RememberMeCubit, RememberMeState>(
                              builder: (context, rememberState) =>
                                  _RememberEmailToggle(
                                    checked: rememberState.isRememberMe,
                                    label: t.rememberEmail,
                                    onChanged: (next) {
                                      context
                                          .read<RememberMeCubit>()
                                          .toggleRememberMe(
                                            next,
                                            email: state.email.trim(),
                                          );
                                    },
                                  ),
                            ),
                            AppBouncingTap(
                              onTap: () => AppNavigation.push(
                                context,
                                '/forgot_password_screen',
                              ),
                              pressedScale: 0.94,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4.w,
                                  vertical: 4.h,
                                ),
                                child: AppText(
                                  t.forgotPassword,
                                  style: AppTextStyles.bodyMedium(context)
                                      .copyWith(
                                        color: colors.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _RememberEmailToggle extends StatelessWidget {
  const _RememberEmailToggle({
    required this.checked,
    required this.label,
    required this.onChanged,
  });

  final bool checked;
  final String label;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      checked: checked,
      child: InkWell(
        onTap: () => onChanged(!checked),
        borderRadius: BorderRadius.circular(10).r,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 2.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                width: 22.r,
                height: 22.r,
                decoration: BoxDecoration(
                  color: checked
                      ? colors.primary
                      : (dark
                            ? Colors.white.withValues(alpha: 0.06)
                            : colors.surfaceContainerHighest.withValues(
                                alpha: 0.55,
                              )),
                  borderRadius: BorderRadius.circular(7).r,
                  border: Border.all(
                    color: checked
                        ? colors.primary
                        : colors.outlineVariant.withValues(
                            alpha: dark ? 0.45 : 0.65,
                          ),
                    width: 1.2,
                  ),
                ),
                child: AnimatedScale(
                  scale: checked ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOutBack,
                  child: Icon(
                    Icons.check_rounded,
                    size: 14.r,
                    color: colors.onPrimary,
                  ),
                ),
              ),
              8.horizontalSpace,
              Flexible(
                child: AppText(
                  label,
                  style: AppTextStyles.bodyMedium(context).copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
