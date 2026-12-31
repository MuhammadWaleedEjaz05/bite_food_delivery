import 'dart:ui';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/categories/bloc/cubit/categories_cubit.dart';
import 'package:bite_food_delivery/features/categories/bloc/states/categories_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/custom_app_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllCategoryHeaderSection extends StatelessWidget {
  const AllCategoryHeaderSection({
    super.key,
    this.scrollOffset,
    this.visibleCount,
  });

  final ValueListenable<double>? scrollOffset;
  final int? visibleCount;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final state = context.watch<CategoriesCubit>().state;
    final count =
        visibleCount ??
        state.whenOrNull(loaded: (categories, _, _) => categories.length);
    final toolbarHeight =
        70.r * MediaQuery.textScalerOf(context).scale(1).clamp(1, 2);

    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      leadingWidth: 66.r,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 16.r),
        child: const CustomBackButton(),
      ),
      titleSpacing: 6.r,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: toolbarHeight,
      flexibleSpace: _FrostedCategoryBar(scrollOffset: scrollOffset),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'EXPLORE CUISINES',
            style: AppTextStyles.labelSmall(context).copyWith(
              color: context.appColors.primary,
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
            ),
            maxLines: 1,
          ),
          AppText(
            AppLocalizations.of(context)!.allCategories,
            style: AppTextStyles.headlineMedium(
              context,
            ).copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.5),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
      actions: [
        if (count != null)
          Padding(
            padding: EdgeInsetsDirectional.only(end: 20.r),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 240),
                transitionBuilder: (child, anim) => ScaleTransition(
                  scale: anim,
                  child: FadeTransition(opacity: anim, child: child),
                ),
                child: Container(
                  key: ValueKey(count),
                  padding: EdgeInsets.symmetric(
                    horizontal: 11.w,
                    vertical: 6.h,
                  ).r,
                  decoration: BoxDecoration(
                    color: context.appColors.primary.withValues(
                      alpha: dark ? 0.22 : 0.12,
                    ),
                    borderRadius: BorderRadius.circular(14).r,
                    border: Border.all(
                      color: context.appColors.primary.withValues(
                        alpha: dark ? 0.28 : 0.16,
                      ),
                      width: 1.r,
                    ),
                  ),
                  child: AppText(
                    '$count',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: context.appColors.primary,
                      fontWeight: FontWeight.w900,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _FrostedCategoryBar extends StatelessWidget {
  const _FrostedCategoryBar({required this.scrollOffset});
  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final listener = scrollOffset;
    if (listener == null) return const SizedBox.shrink();
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ValueListenableBuilder<double>(
      valueListenable: listener,
      builder: (context, offset, _) {
        final t = (offset / 40.0).clamp(0.0, 1.0);
        if (t <= 0.01) return const SizedBox.shrink();
        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16 * t, sigmaY: 16 * t),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.appColors.surface.withValues(
                  alpha: (dark ? 0.78 : 0.86) * t,
                ),
                border: Border(
                  bottom: BorderSide(
                    color: context.appColors.outlineVariant.withValues(
                      alpha: (dark ? 0.32 : 0.45) * t,
                    ),
                    width: 0.8,
                  ),
                ),
              ),
              child: const SizedBox.expand(),
            ),
          ),
        );
      },
    );
  }
}
