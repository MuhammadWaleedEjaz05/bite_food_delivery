import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/cubit/onboarding_cubit.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/states/onboarding_state.dart';
import 'package:bite_food_delivery/features/onboarding/presentation/widgets/onboarding_page_indicator.dart';
import 'package:bite_food_delivery/features/onboarding/presentation/widgets/onboarding_slide.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingCarouselSection extends StatelessWidget {
  const OnboardingCarouselSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<OnboardingCarouselCubit>();
    final primary = context.appColors.primary;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final carouselHeight = 490.h + (textScale - 1.0).clamp(0.0, 1.0) * 260.h;

    final slides = [
      OnboardingSlide(
        assetName: 'assets/svgs/logo.svg',
        icon: Icons.lunch_dining_rounded,
        accentColor: primary,
        badgeText: '01 • FAVORITES',
        badgeIcon: Icons.local_fire_department_rounded,
        chipText: 'Freshly curated picks',
        title: t.allYourFavorites,
        description: t.getAllYourLovedFoodsInOnePlace,
        garnishes: [
          FloatingGarnishData(
            icon: Icons.local_fire_department_rounded,
            color: const Color(0xFFFF6D3B),
            top: 64.h,
            left: 22.w,
          ),
          FloatingGarnishData(
            icon: Icons.auto_awesome_rounded,
            color: const Color(0xFFFBBF24),
            top: 68.h,
            right: 22.w,
          ),
          FloatingGarnishData(
            icon: Icons.fastfood_rounded,
            color: const Color(0xFF34D399),
            bottom: 62.h,
            right: 22.w,
          ),
        ],
      ),
      OnboardingSlide(
        assetName: 'assets/svgs/logo.svg',
        icon: Icons.soup_kitchen_rounded,
        accentColor: const Color(0xFFF59E0B),
        badgeText: '02 • KITCHENS',
        badgeIcon: Icons.star_rounded,
        chipText: 'Browse local menus',
        title: t.orderFromChoosenChef,
        description:
            'Explore dishes from neighborhood kitchens and customize every order your way.',
        garnishes: [
          FloatingGarnishData(
            icon: Icons.star_rounded,
            color: const Color(0xFFFBBF24),
            top: 64.h,
            right: 22.w,
          ),
          FloatingGarnishData(
            icon: Icons.eco_rounded,
            color: const Color(0xFF34D399),
            bottom: 62.h,
            left: 22.w,
          ),
          FloatingGarnishData(
            icon: Icons.restaurant_menu_rounded,
            color: const Color(0xFFFB923C),
            top: 68.h,
            left: 22.w,
          ),
        ],
      ),
      OnboardingSlide(
        assetName: 'assets/svgs/logo.svg',
        icon: Icons.delivery_dining_rounded,
        accentColor: const Color(0xFF0EA5E9),
        badgeText: '03 • DELIVERY',
        badgeIcon: Icons.radar_rounded,
        chipText: 'Follow every step',
        title: t.freeDeliveryOffers,
        description:
            'Check out smoothly and follow each order status update from kitchen to doorstep.',
        garnishes: [
          FloatingGarnishData(
            icon: Icons.radar_rounded,
            color: const Color(0xFF38BDF8),
            top: 64.h,
            left: 22.w,
          ),
          FloatingGarnishData(
            icon: Icons.location_on_rounded,
            color: const Color(0xFFFB7185),
            top: 68.h,
            right: 22.w,
          ),
          FloatingGarnishData(
            icon: Icons.verified_rounded,
            color: const Color(0xFF34D399),
            bottom: 62.h,
            right: 22.w,
          ),
        ],
      ),
    ];

    return SliverToBoxAdapter(
      child: HomeHeroEntrance(
        delayFraction: 0.0,
        offsetY: 18,
        child: Column(
          children: [
            6.verticalSpace,
            SizedBox(
              height: carouselHeight,
              child: PageView.builder(
                controller: cubit.pageController,
                physics: const BouncingScrollPhysics(),
                itemCount: slides.length,
                onPageChanged: cubit.setPage,
                itemBuilder: (context, index) => slides[index],
              ),
            ),
            16.verticalSpace,
            BlocBuilder<OnboardingCarouselCubit, OnboardingState>(
              buildWhen: (previous, current) =>
                  previous.currentIndex != current.currentIndex,
              builder: (context, state) => OnboardingPageIndicator(
                count: slides.length,
                currentIndex: state.currentIndex,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
