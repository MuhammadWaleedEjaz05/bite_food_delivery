import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/review_editor_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/states/review_editor_state.dart';
import 'package:bite_food_delivery/features/reviews/presentation/widgets/star_rating_bar.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ReviewStarsSection extends StatelessWidget {
  const ReviewStarsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<ReviewEditorCubit>();

    return SliverPadding(
      padding: context.contentInsets(bottom: 18),
      sliver: SliverToBoxAdapter(
        child: BlocBuilder<ReviewEditorCubit, ReviewEditorState>(
          builder: (context, state) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HomeHeroEntrance(
                delayFraction: 0.08,
                offsetY: 16,
                child: _InteractiveRatingCard(
                  icon: Icons.fastfood_rounded,
                  iconAccent: colors.primary,
                  title: t.rateOrder,
                  rating: state.orderRating,
                  onChanged: cubit.setOrderRating,
                ),
              ),
              14.verticalSpace,
              HomeHeroEntrance(
                delayFraction: 0.16,
                offsetY: 16,
                child: _InteractiveRatingCard(
                  icon: Icons.storefront_rounded,
                  iconAccent: const Color(0xFF5B5CE6),
                  title: t.rateRestaurant,
                  rating: state.restaurantRating,
                  onChanged: cubit.setRestaurantRating,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InteractiveRatingCard extends StatelessWidget {
  const _InteractiveRatingCard({
    required this.icon,
    required this.iconAccent,
    required this.title,
    required this.rating,
    required this.onChanged,
  });

  final IconData icon;
  final Color iconAccent;
  final String title;
  final double rating;
  final ValueChanged<double> onChanged;

  (String, IconData, Color) _sentiment(double value) {
    if (value >= 4.8) {
      return (
        'Exceptional',
        Icons.auto_awesome_rounded,
        const Color(0xFF00A854),
      );
    }
    if (value >= 4.0) {
      return (
        'Delicious',
        Icons.sentiment_very_satisfied_rounded,
        const Color(0xFF2E9E5B),
      );
    }
    if (value >= 3.0) {
      return (
        'Pretty Good',
        Icons.sentiment_satisfied_rounded,
        const Color(0xFFE68A00),
      );
    }
    if (value >= 2.0) {
      return (
        'Could Be Better',
        Icons.sentiment_dissatisfied_rounded,
        const Color(0xFFEF6C00),
      );
    }
    return (
      'Disappointing',
      Icons.sentiment_very_dissatisfied_rounded,
      const Color(0xFFD32F2F),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final (label, sentimentIcon, sentimentColor) = _sentiment(rating);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: sentimentColor.withValues(alpha: dark ? 0.28 : 0.20),
          width: 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.28 : 0.045),
            blurRadius: 15.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 38.r,
                height: 38.r,
                decoration: BoxDecoration(
                  color: iconAccent.withValues(alpha: dark ? 0.22 : 0.12),
                  borderRadius: BorderRadius.circular(12).r,
                ),
                child: Icon(icon, size: 19.r, color: iconAccent),
              ),
              10.horizontalSpace,
              Expanded(
                child: AppText(
                  title,
                  style: AppTextStyles.titleMedium(
                    context,
                  ).copyWith(fontWeight: FontWeight.w900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              8.horizontalSpace,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h).r,
                decoration: BoxDecoration(
                  color: sentimentColor.withValues(alpha: dark ? 0.22 : 0.12),
                  borderRadius: BorderRadius.circular(10).r,
                ),
                child: AppText(
                  '${rating.toStringAsFixed(1)} / 5.0',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: sentimentColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 10.sp,
                  ),
                ),
              ),
            ],
          ),
          16.verticalSpace,
          FittedBox(
            fit: BoxFit.scaleDown,
            child: StarRatingBar(
              rating: rating,
              size: 36.r,
              spacing: 10,
              onRatingChanged: onChanged,
            ),
          ),
          14.verticalSpace,
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            transitionBuilder: (child, anim) => ScaleTransition(
              scale: anim,
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: Container(
              key: ValueKey(label),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h).r,
              decoration: BoxDecoration(
                color: sentimentColor.withValues(alpha: dark ? 0.20 : 0.11),
                borderRadius: BorderRadius.circular(14).r,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(sentimentIcon, size: 15.r, color: sentimentColor),
                  6.horizontalSpace,
                  Flexible(
                    child: AppText(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: sentimentColor,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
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
