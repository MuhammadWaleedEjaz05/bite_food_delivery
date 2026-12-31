import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/review_editor_cubit.dart';
import 'package:bite_food_delivery/features/reviews/presentation/widgets/review_text_field.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ReviewCommentSection extends StatelessWidget {
  const ReviewCommentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<ReviewEditorCubit>();

    return SliverPadding(
      padding: context.contentInsets(bottom: 20),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.22,
          offsetY: 16,
          child: Container(
            padding: EdgeInsets.all(18.r),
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
                  color: Colors.black.withValues(alpha: dark ? 0.26 : 0.04),
                  blurRadius: 14.r,
                  offset: Offset(0, 5.h),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'WRITTEN NOTE',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.85,
                  ),
                ),
                5.verticalSpace,
                AppText(
                  t.tellUsYourExperience,
                  style: AppTextStyles.titleMedium(
                    context,
                  ).copyWith(fontWeight: FontWeight.w900),
                ),
                3.verticalSpace,
                AppText(
                  t.feedbackOptional,
                  style: AppTextStyles.bodySmall(
                    context,
                  ).copyWith(color: colors.onSurfaceVariant),
                ),
                12.verticalSpace,
                ReviewTextField(
                  hintText: t.tellUsYourExperience,
                  onChanged: cubit.setComment,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
