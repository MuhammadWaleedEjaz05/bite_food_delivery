import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/core/bloc/cubit/onboarding_cubit.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/cubit/onboarding_cubit.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/states/onboarding_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingActionsSection extends StatelessWidget {
  const OnboardingActionsSection({super.key});

  void _finishOnboarding(BuildContext context) {
    context.read<OnboardingCubit>().completeOnboarding();
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return SliverPadding(
      padding: context.contentInsets(top: 18, bottom: 26),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.20,
          offsetY: 18,
          child: BlocBuilder<OnboardingCarouselCubit, OnboardingState>(
            builder: (context, state) {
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
                          label: state.isLastPage ? t.getStarted : t.next,
                          borderRadius: 26,
                          trailing: Icon(
                            state.isLastPage
                                ? Icons.check_rounded
                                : Icons.arrow_forward_rounded,
                            size: 18.r,
                            color: colors.onPrimary,
                          ),
                          onTap: () {
                            if (state.isLastPage) {
                              _finishOnboarding(context);
                            } else {
                              context
                                  .read<OnboardingCarouselCubit>()
                                  .nextPage();
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                  14.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.swipe_rounded,
                        size: 13.r,
                        color: colors.onSurfaceVariant.withValues(alpha: 0.72),
                      ),
                      6.horizontalSpace,
                      Flexible(
                        child: AppText(
                          state.isLastPage
                              ? 'Ready whenever you are'
                              : 'Swipe or drag the card to tilt',
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: colors.onSurfaceVariant.withValues(
                              alpha: 0.78,
                            ),
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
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
