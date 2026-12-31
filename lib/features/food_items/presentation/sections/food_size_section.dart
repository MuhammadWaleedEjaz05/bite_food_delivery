import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/food_items/bloc/cubit/food_details_cubit.dart';
import 'package:bite_food_delivery/features/food_items/bloc/states/food_details_state.dart';
import 'package:bite_food_delivery/features/food_items/presentation/widgets/food_options_heading.dart';

class FoodSizeSection extends StatelessWidget {
  const FoodSizeSection({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<FoodDetailsCubit, FoodDetailsState>(
        builder: (context, state) {
          final cubit = context.read<FoodDetailsCubit>();
          final sizes = cubit.arguments.item.sizes;
          if (sizes.isEmpty) {
            return const SliverToBoxAdapter();
          }
          return SliverPadding(
            padding: context.contentInsets(bottom: 16),
            sliver: SliverToBoxAdapter(
              child: HomeHeroEntrance(
                delayFraction: 0.12,
                offsetY: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FoodOptionsHeading(
                      label: AppLocalizations.of(context)!.chooseYourSize,
                      badge: 'REQUIRED',
                    ),
                    10.verticalSpace,
                    Wrap(
                      spacing: 10.r,
                      runSpacing: 10.r,
                      children: [
                        for (final size in sizes)
                          _SizeOptionCard(
                            label: size,
                            selected: state.selectedSize == size,
                            onTap: state.submitting
                                ? null
                                : () => cubit.selectSize(size),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
}

class _SizeOptionCard extends StatelessWidget {
  const _SizeOptionCard({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.92,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        constraints: BoxConstraints(minWidth: 74.r),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h).r,
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(18).r,
          border: Border.all(
            color: selected
                ? colors.primary
                : colors.outlineVariant.withValues(alpha: dark ? 0.36 : 0.56),
            width: selected ? 1.6 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? colors.primary.withValues(alpha: dark ? 0.34 : 0.24)
                  : Colors.black.withValues(alpha: dark ? 0.22 : 0.04),
              blurRadius: selected ? 14.r : 8.r,
              offset: Offset(0, selected ? 5.h : 2.h),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: selected
                  ? Padding(
                      key: const ValueKey('dot'),
                      padding: EdgeInsetsDirectional.only(end: 6.r),
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: 14.r,
                        color: Colors.white,
                      ),
                    )
                  : const SizedBox.shrink(key: ValueKey('empty')),
            ),
            Flexible(
              child: AppText(
                label,
                style: AppTextStyles.labelLarge(context).copyWith(
                  color: selected ? Colors.white : colors.onSurface,
                  fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
