import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/signup_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/signup_form_state.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SignupFormSection extends StatefulWidget {
  const SignupFormSection({super.key});

  @override
  State<SignupFormSection> createState() => _SignupFormSectionState();
}

class _SignupFormSectionState extends State<SignupFormSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shakeController;
  String? _lastErrSignature;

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

  String _errSignature(SignupFormState s) => [
    s.fullNameError ?? '',
    s.emailError ?? '',
    s.phoneError ?? '',
    s.passwordError ?? '',
    s.confirmPasswordError ?? '',
  ].join('|');

  void _maybeShake(SignupFormState state) {
    final sig = _errSignature(state);
    final hasAnyErr = sig.replaceAll('|', '').isNotEmpty;
    if (hasAnyErr &&
        sig != _lastErrSignature &&
        shouldRunContinuousMotion(context)) {
      _shakeController.forward(from: 0.0);
    }
    _lastErrSignature = sig;
  }

  int _passwordStrength(String value) {
    if (value.isEmpty) return 0;
    var score = 0;
    if (value.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(value) && RegExp(r'[a-z]').hasMatch(value)) {
      score++;
    }
    if (RegExp(r'\d').hasMatch(value)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score++;
    return score.clamp(1, 4);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final formCubit = context.read<SignupFormCubit>();

    return SliverPadding(
      padding: context.contentInsets(top: 0, bottom: 18),
      sliver: SliverToBoxAdapter(
        child: BlocConsumer<SignupFormCubit, SignupFormState>(
          listener: (context, state) => _maybeShake(state),
          builder: (context, state) {
            final personalDone =
                (state.fullName.trim().isNotEmpty ? 1 : 0) +
                (state.email.contains('@') && state.email.contains('.')
                    ? 1
                    : 0) +
                (state.phoneNumber.trim().isNotEmpty ? 1 : 0);

            final showMatchStatus = state.confirmPassword.isNotEmpty;
            final passwordsMatch =
                state.password.isNotEmpty &&
                state.confirmPassword == state.password;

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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HomeHeroEntrance(
                    delayFraction: 0.10,
                    offsetY: 18,
                    child: _FormGroupCard(
                      dark: dark,
                      colors: colors,
                      eyebrowIcon: Icons.badge_outlined,
                      eyebrow: 'PERSONAL DETAILS',
                      trailing: _StatusBadge(
                        label: '$personalDone/3',
                        active: personalDone == 3,
                        dark: dark,
                      ),
                      children: [
                        AuthTextField(
                          label: t.fullName,
                          hintText: 'John Doe',
                          initialValue: state.fullName,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.name],
                          onChanged: formCubit.setFullName,
                          errorText: state.fullNameError,
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                        ),
                        14.verticalSpace,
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
                        14.verticalSpace,
                        AuthTextField(
                          label: t.phoneNumber,
                          hintText: '+1 234 567 8900',
                          initialValue: state.phoneNumber,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.telephoneNumber],
                          onChanged: formCubit.setPhoneNumber,
                          errorText: state.phoneError,
                          prefixIcon: const Icon(Icons.phone_outlined),
                        ),
                      ],
                    ),
                  ),
                  14.verticalSpace,
                  HomeHeroEntrance(
                    delayFraction: 0.18,
                    offsetY: 20,
                    child: _FormGroupCard(
                      dark: dark,
                      colors: colors,
                      eyebrowIcon: Icons.shield_outlined,
                      eyebrow: 'SECURITY',
                      trailing: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: showMatchStatus
                            ? _StatusBadge(
                                key: ValueKey(passwordsMatch),
                                label: passwordsMatch ? 'Match' : 'Mismatch',
                                active: passwordsMatch,
                                error: !passwordsMatch,
                                dark: dark,
                              )
                            : const SizedBox.shrink(key: ValueKey('no_match')),
                      ),
                      children: [
                        AuthTextField(
                          label: t.password,
                          hintText: '••••••••',
                          isPassword: true,
                          isPasswordVisible: state.isPasswordVisible,
                          onTogglePassword: formCubit.togglePasswordVisibility,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.newPassword],
                          onChanged: formCubit.setPassword,
                          errorText: state.passwordError,
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.topLeft,
                          child: state.password.isEmpty
                              ? const SizedBox.shrink()
                              : Padding(
                                  padding: EdgeInsets.only(top: 10.h),
                                  child: _PasswordStrengthMeter(
                                    score: _passwordStrength(state.password),
                                    lengthOk: state.password.trim().length >= 8,
                                  ),
                                ),
                        ),
                        14.verticalSpace,
                        AuthTextField(
                          label: t.confirmPassword,
                          hintText: '••••••••',
                          isPassword: true,
                          isPasswordVisible: state.isConfirmPasswordVisible,
                          onTogglePassword:
                              formCubit.toggleConfirmPasswordVisibility,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.newPassword],
                          onFieldSubmitted: (_) => formCubit.submit(
                            context.read<UserAuthCubit>(),
                          ),
                          onChanged: formCubit.setConfirmPassword,
                          errorText: state.confirmPasswordError,
                          prefixIcon: const Icon(Icons.verified_user_outlined),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FormGroupCard extends StatelessWidget {
  const _FormGroupCard({
    required this.dark,
    required this.colors,
    required this.eyebrowIcon,
    required this.eyebrow,
    required this.children,
    this.trailing,
  });

  final bool dark;
  final ColorScheme colors;
  final IconData eyebrowIcon;
  final String eyebrow;
  final Widget? trailing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(18.r),
    decoration: BoxDecoration(
      color: dark ? const Color(0xFF181822) : colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(24).r,
      border: Border.all(
        color: colors.outlineVariant.withValues(alpha: dark ? 0.30 : 0.45),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: dark ? 0.28 : 0.05),
          blurRadius: 18.r,
          offset: Offset(0, 6.h),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(eyebrowIcon, size: 15.r, color: colors.primary),
            6.horizontalSpace,
            Expanded(
              child: AppText(
                eyebrow,
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.0,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            ?trailing,
          ],
        ),
        14.verticalSpace,
        ...children,
      ],
    ),
  );
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    super.key,
    required this.label,
    required this.active,
    required this.dark,
    this.error = false,
  });

  final String label;
  final bool active;
  final bool error;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final bg = error
        ? colors.error.withValues(alpha: dark ? 0.20 : 0.12)
        : active
        ? colors.primary.withValues(alpha: dark ? 0.22 : 0.12)
        : colors.surfaceContainerHighest.withValues(alpha: dark ? 0.45 : 0.72);
    final fg = error
        ? colors.error
        : active
        ? colors.primary
        : colors.onSurfaceVariant;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12).r,
      ),
      child: AppText(
        label,
        style: AppTextStyles.labelSmall(
          context,
        ).copyWith(color: fg, fontSize: 9.5.sp, fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _PasswordStrengthMeter extends StatelessWidget {
  const _PasswordStrengthMeter({required this.score, required this.lengthOk});

  final int score;
  final bool lengthOk;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    final (label, activeColor) = switch (score) {
      <= 1 => ('Weak', colors.error),
      2 => ('Fair', const Color(0xFFF59E0B)),
      3 => ('Good', const Color(0xFF10B981)),
      _ => ('Strong', const Color(0xFF16A34A)),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: List.generate(4, (index) {
            final filled = index < score;
            return Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.only(end: index == 3 ? 0 : 6.w),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  height: 4.5.h,
                  decoration: BoxDecoration(
                    color: filled
                        ? activeColor
                        : colors.outlineVariant.withValues(
                            alpha: dark ? 0.30 : 0.45,
                          ),
                    borderRadius: BorderRadius.circular(4).r,
                  ),
                ),
              ),
            );
          }),
        ),
        6.verticalSpace,
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 8.w,
          runSpacing: 2.h,
          children: [
            AppText(
              label,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: activeColor,
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            AppText(
              lengthOk ? '8+ chars met' : 'Min 8 characters',
              style: AppTextStyles.labelSmall(context).copyWith(
                color: lengthOk
                    ? const Color(0xFF16A34A)
                    : colors.onSurfaceVariant,
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
