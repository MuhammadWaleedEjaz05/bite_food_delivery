import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/core/bloc/cubit/onboarding_cubit.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/cubit/onboarding_cubit.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/states/onboarding_state.dart';
import 'package:bite_food_delivery/features/onboarding/presentation/sections/onboarding_actions_section.dart';
import 'package:bite_food_delivery/features/onboarding/presentation/sections/onboarding_carousel_section.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (_scrollController.hasClients) {
      _scrollOffset.value = _scrollController.offset.clamp(0.0, 320.0);
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCarouselCubit(),
      child: Scaffold(
        body: BlocBuilder<OnboardingCarouselCubit, OnboardingState>(
          buildWhen: (prev, curr) => prev.currentIndex != curr.currentIndex,
          builder: (context, state) {
            final accent = switch (state.currentIndex) {
              1 => const Color(0xFFF59E0B),
              2 => const Color(0xFF0EA5E9),
              _ => context.appColors.primary,
            };

            return Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: HomeAmbientBackdrop(
                    scrollOffset: _scrollOffset,
                    accentColor: accent,
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: CustomScrollView(
                    key: const PageStorageKey('onboarding_screen'),
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    slivers: [
                      SliverToBoxAdapter(
                        child: _OnboardingTopBar(state: state),
                      ),
                      const OnboardingCarouselSection(),
                      const OnboardingActionsSection(),
                    ],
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

class _OnboardingTopBar extends StatelessWidget {
  const _OnboardingTopBar({required this.state});
  final OnboardingState state;

  void _skip(BuildContext context) {
    context.read<OnboardingCubit>().completeOnboarding();
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final step = (state.currentIndex + 1).toString().padLeft(2, '0');
    final total = state.totalPages.toString().padLeft(2, '0');

    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return Padding(
      padding: context.contentInsets(top: 10, bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: dark
                    ? const Color(0xFF1A1A24)
                    : colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(18).r,
                border: Border.all(
                  color: colors.outlineVariant.withValues(
                    alpha: dark ? 0.32 : 0.45,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.22 : 0.04),
                    blurRadius: 10.r,
                    offset: Offset(0, 3.h),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7.r,
                    height: 7.r,
                    decoration: BoxDecoration(
                      color: dark
                          ? Color.lerp(colors.primary, Colors.white, 0.42)
                          : colors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  6.horizontalSpace,
                  AppText(
                    'BITE',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!largeText) ...[
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHighest.withValues(
                        alpha: dark ? 0.42 : 0.65,
                      ),
                      borderRadius: BorderRadius.circular(14).r,
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: AppText(
                        '$step / $total',
                        key: ValueKey(step),
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: colors.onSurface,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.7,
                        ),
                      ),
                    ),
                  ),
                ],
                if (!state.isLastPage) ...[
                  if (!largeText) 8.horizontalSpace,
                  AppBouncingTap(
                    onTap: () => _skip(context),
                    pressedScale: 0.94,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: dark
                            ? const Color(0xFF1A1A24)
                            : colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16).r,
                        border: Border.all(
                          color: colors.outlineVariant.withValues(
                            alpha: dark ? 0.30 : 0.45,
                          ),
                        ),
                      ),
                      child: AppText(
                        t.skip,
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: colors.onSurfaceVariant,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
