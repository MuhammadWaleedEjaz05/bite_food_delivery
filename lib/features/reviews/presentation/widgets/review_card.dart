import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:bite_food_delivery/features/reviews/presentation/widgets/star_rating_bar.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ReviewCard extends StatelessWidget {
  final RatingAndReviewEntity review;
  final String? restaurantName;

  const ReviewCard({super.key, required this.review, this.restaurantName});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;
    final shortOrderId = review.orderId.length > 8
        ? review.orderId.substring(0, 8)
        : review.orderId;
    final dateStr = review.createdAt != null
        ? DateFormat('dd MMM yyyy, hh:mm a').format(review.createdAt!)
        : null;
    final avg = (review.orderRating + review.restaurantRating) / 2;
    const teal = Color(0xFF009688);
    const gold = Color(0xFFFFB300);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.28 : 0.04),
            blurRadius: 14.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: teal.withValues(alpha: dark ? 0.20 : 0.12),
                  borderRadius: BorderRadius.circular(14).r,
                ),
                child: Icon(Icons.rate_review_rounded, size: 21.r, color: teal),
              ),
              12.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      restaurantName ?? '${t.orderDetails} #$shortOrderId',
                      style: AppTextStyles.titleMedium(
                        context,
                      ).copyWith(fontWeight: FontWeight.w900),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (dateStr != null) ...[
                      2.verticalSpace,
                      AppText(
                        dateStr,
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: colors.onSurfaceVariant,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (!largeText) ...[
                8.horizontalSpace,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 9.w,
                    vertical: 5.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: gold.withValues(alpha: dark ? 0.20 : 0.14),
                    borderRadius: BorderRadius.circular(12).r,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star_rounded, size: 15.r, color: gold),
                      3.horizontalSpace,
                      AppText(
                        avg.toStringAsFixed(1),
                        style: AppTextStyles.labelMedium(
                          context,
                        ).copyWith(fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          12.verticalSpace,
          Divider(
            color: colors.outlineVariant.withValues(alpha: dark ? 0.24 : 0.42),
            height: 1,
          ),
          12.verticalSpace,
          Wrap(
            spacing: 10.w,
            runSpacing: 8.h,
            children: [
              _RatingPill(
                label: t.orderRating,
                rating: review.orderRating,
                color: gold,
              ),
              _RatingPill(
                label: t.restaurantRating,
                rating: review.restaurantRating,
                color: gold,
              ),
            ],
          ),
          if (review.reviewText.isNotEmpty) ...[
            12.verticalSpace,
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(13.r),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest.withValues(
                  alpha: dark ? 0.36 : 0.50,
                ),
                borderRadius: BorderRadius.circular(16).r,
                border: const BorderDirectional(
                  start: BorderSide(color: teal, width: 3),
                ),
              ),
              child: AppText(
                review.reviewText,
                style: AppTextStyles.bodyMedium(context).copyWith(height: 1.4),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({
    required this.label,
    required this.rating,
    required this.color,
  });

  final String label;
  final double rating;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h).r,
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(
          alpha: dark ? 0.42 : 0.58,
        ),
        borderRadius: BorderRadius.circular(12).r,
      ),
      child: Wrap(
        spacing: 5.w,
        runSpacing: 2.h,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          AppText(
            label,
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          StarRatingBar(rating: rating, size: 13.r, spacing: 1),
          AppText(
            rating.toStringAsFixed(1),
            style: AppTextStyles.labelSmall(
              context,
            ).copyWith(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
