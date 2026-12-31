import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/forgot_password_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/forgot_password_form_state.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordFormSection extends StatefulWidget {
  const ForgotPasswordFormSection({super.key});

  @override
  State<ForgotPasswordFormSection> createState() =>
      _ForgotPasswordFormSectionState();
}

class _ForgotPasswordFormSectionState extends State<ForgotPasswordFormSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shakeController;
  String? _lastEmailError;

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

  void _maybeShake(ForgotPasswordFormState state) {
    final addedErr =
        state.emailError != null && state.emailError != _lastEmailError;
    _lastEmailError = state.emailError;

    if (addedErr && shouldRunContinuousMotion(context)) {
      _shakeController.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final formCubit = context.read<ForgotPasswordFormCubit>();

    return SliverPadding(
      padding: context.contentInsets(top: 0, bottom: 18),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.12,
          offsetY: 18,
          child: BlocConsumer<ForgotPasswordFormCubit, ForgotPasswordFormState>(
            listener: (context, state) => _maybeShake(state),
            builder: (context, state) {
              final looksValid =
                  state.email.contains('@') && state.email.contains('.');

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
                      Row(
                        children: [
                          Icon(
                            Icons.alternate_email_rounded,
                            size: 15.r,
                            color: colors.primary,
                          ),
                          6.horizontalSpace,
                          Expanded(
                            child: AppText(
                              'ACCOUNT EMAIL',
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: colors.onSurfaceVariant,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.0,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 220),
                            transitionBuilder: (child, anim) => ScaleTransition(
                              scale: anim,
                              child: FadeTransition(
                                opacity: anim,
                                child: child,
                              ),
                            ),
                            child: looksValid
                                ? Container(
                                    key: const ValueKey('valid'),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8.w,
                                      vertical: 3.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: colors.primary.withValues(
                                        alpha: dark ? 0.22 : 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(12).r,
                                    ),
                                    child: AppText(
                                      'Valid format',
                                      style: AppTextStyles.labelSmall(context)
                                          .copyWith(
                                            color: colors.primary,
                                            fontSize: 9.5.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                  )
                                : const SizedBox.shrink(
                                    key: ValueKey('invalid'),
                                  ),
                          ),
                        ],
                      ),
                      14.verticalSpace,
                      AuthTextField(
                        label: t.email,
                        hintText: 'name@example.com',
                        initialValue: state.email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.email],
                        onFieldSubmitted: (_) => formCubit.submit(
                          context.read<UserAuthCubit>(),
                        ),
                        onChanged: formCubit.setEmail,
                        errorText: state.emailError,
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      12.verticalSpace,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 14.r,
                            color: colors.onSurfaceVariant,
                          ),
                          7.horizontalSpace,
                          Expanded(
                            child: AppText(
                              "We'll send a reset link if an account uses this email.",
                              style: AppTextStyles.bodySmall(context).copyWith(
                                color: colors.onSurfaceVariant,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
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
