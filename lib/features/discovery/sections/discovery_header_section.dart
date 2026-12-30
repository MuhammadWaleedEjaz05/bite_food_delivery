import 'dart:ui';
import 'package:bite_food_delivery/app/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/features/discovery/bloc/discovery_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/custom_app_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/discovery_header_actions.dart';

class DiscoveryHeaderSection extends StatelessWidget {
  const DiscoveryHeaderSection({
    super.key,
    this.savedOnly = false,
    this.scrollOffset,
  });

  final bool savedOnly;
  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = context.watch<DiscoveryCubit>().state;
    final hasCategory = !savedOnly && state.category.isNotEmpty;
    final titleText = savedOnly
        ? t.favorites
        : hasCategory
        ? state.category
        : t.discoverTab;
    final eyebrow = savedOnly
        ? 'SAVED COLLECTION'
        : hasCategory
        ? t.discoverTab.toUpperCase()
        : null;
    final toolbarHeight =
        68.r * MediaQuery.textScalerOf(context).scale(1).clamp(1, 2);

    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      leadingWidth: savedOnly || Navigator.of(context).canPop() ? 66.r : 0,
      leading: savedOnly || Navigator.of(context).canPop()
          ? Padding(
              padding: EdgeInsetsDirectional.only(start: 16.r),
              child: const CustomBackButton(),
            )
          : null,
      titleSpacing: savedOnly || Navigator.of(context).canPop() ? 6.r : 20.r,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: toolbarHeight,
      flexibleSpace: _FrostedDiscoveryBar(scrollOffset: scrollOffset),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (eyebrow != null)
            AppText(
              eyebrow,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: context.appColors.primary,
                fontSize: 9.5.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
              ),
              maxLines: 1,
            ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.2),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            ),
            child: AppText(
              titleText,
              key: ValueKey(titleText),
              style: AppTextStyles.headlineMedium(
                context,
              ).copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.5),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      actions: [
        DiscoveryHeaderActions(
          savedOnly: savedOnly,
          onTap: () => AppNavigation.push(
            context,
            savedOnly ? '/cart_screen' : '/favourite',
          ),
        ),
      ],
    );
  }
}

class _FrostedDiscoveryBar extends StatelessWidget {
  const _FrostedDiscoveryBar({required this.scrollOffset});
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
