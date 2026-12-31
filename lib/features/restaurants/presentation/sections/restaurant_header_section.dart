import 'dart:math' as math;
import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/favourites/presentation/sections/catalog_favourite_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurant_menu_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Full-bleed collapsing parallax hero header with frosted floating actions,
/// Ken Burns motion, live status beacon, and curved bottom sheet lip.
class RestaurantHeaderSection extends StatefulWidget {
  const RestaurantHeaderSection({super.key});

  @override
  State<RestaurantHeaderSection> createState() =>
      _RestaurantHeaderSectionState();
}

class _RestaurantHeaderSectionState extends State<RestaurantHeaderSection>
    with TickerProviderStateMixin {
  late final AnimationController _kenBurns;
  late final AnimationController _radar;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _kenBurns = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );
    _radar = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _kenBurns.repeat(reverse: true);
      _radar.repeat();
    } else if (!run && _running) {
      _running = false;
      _kenBurns
        ..stop()
        ..value = 0.0;
      _radar
        ..stop()
        ..value = 0.25;
    }
  }

  @override
  void dispose() {
    _kenBurns.dispose();
    _radar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = context.read<RestaurantMenuCubit>().restaurant;
    final t = AppLocalizations.of(context)!;
    final visual = categoryVisualFor(item.category);
    final expandedHeight = 264.r;
    final topPadding = MediaQuery.paddingOf(context).top;
    final collapsedHeight = kToolbarHeight + topPadding + 10.r;

    return SliverAppBar(
      pinned: true,
      stretch: true,
      automaticallyImplyLeading: false,
      expandedHeight: expandedHeight,
      toolbarHeight: kToolbarHeight + 10.r,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final currentHeight = constraints.biggest.height;
          final maxDelta = (expandedHeight + topPadding) - collapsedHeight;
          final collapseT = maxDelta > 0
              ? (1.0 - ((currentHeight - collapsedHeight) / maxDelta)).clamp(
                  0.0,
                  1.0,
                )
              : 0.0;
          final titleOpacity = ((collapseT - 0.55) / 0.35).clamp(0.0, 1.0);
          final heroBadgesOpacity = (1.0 - collapseT * 2.1).clamp(0.0, 1.0);
          final dark = Theme.of(context).brightness == Brightness.dark;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Collapsing Parallax Cover Image
              FlexibleSpaceBar(
                stretchModes: const [
                  StretchMode.zoomBackground,
                  StretchMode.blurBackground,
                ],
                collapseMode: CollapseMode.parallax,
                background: ClipRect(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AnimatedBuilder(
                        animation: _kenBurns,
                        builder: (context, child) => Transform.scale(
                          scale: 1.04 + 0.07 * _kenBurns.value,
                          child: child,
                        ),
                        child: AppNetworkImage(
                          url: item.logoUrl,
                          width: double.infinity,
                          height: double.infinity,
                          radius: 0,
                          fit: BoxFit.cover,
                          fallback: _HeroFallbackArt(visual: visual),
                        ),
                      ),
                      // Multi-stop editorial contrast scrim
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.0, 0.36, 0.68, 1.0],
                            colors: [
                              Colors.black.withValues(alpha: 0.48),
                              Colors.black.withValues(alpha: 0.08),
                              Colors.black.withValues(alpha: 0.35),
                              Colors.black.withValues(alpha: 0.72),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Live status & category badges floating just above the sheet lip
              if (heroBadgesOpacity > 0.02)
                PositionedDirectional(
                  start: 20.r,
                  end: 20.r,
                  bottom: 34.r,
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: heroBadgesOpacity,
                      child: Row(
                        children: [
                          _LiveStatusPill(
                            open: item.isOpen,
                            label: item.isOpen
                                ? t.restaurantOpen.toUpperCase()
                                : t.restaurantClosed.toUpperCase(),
                            radar: _radar,
                          ),
                          if (item.category.isNotEmpty) ...[
                            8.horizontalSpace,
                            Flexible(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(18).r,
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 10,
                                    sigmaY: 10,
                                  ),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 5.h,
                                    ).r,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.90,
                                      ),
                                      borderRadius: BorderRadius.circular(18).r,
                                    ),
                                    child: AppText(
                                      item.category,
                                      style: AppTextStyles.labelSmall(context)
                                          .copyWith(
                                            color: const Color(0xFF141416),
                                            fontWeight: FontWeight.w800,
                                            fontSize: 10.sp,
                                          ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              // Curved bottom sheet lip anchored cleanly to bottom of hero
              Positioned(
                left: 0,
                right: 0,
                bottom: -1,
                child: IgnorePointer(
                  child: Container(
                    height: 24.r,
                    decoration: BoxDecoration(
                      color: context.appColors.surface,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28.r),
                      ),
                    ),
                  ),
                ),
              ),
              // Frosted sticky top bar backdrop fading in as hero collapses
              if (collapseT > 0.35)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: collapsedHeight,
                  child: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 16 * titleOpacity,
                        sigmaY: 16 * titleOpacity,
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: context.appColors.surface.withValues(
                            alpha: (dark ? 0.84 : 0.90) * titleOpacity,
                          ),
                          border: Border(
                            bottom: BorderSide(
                              color: context.appColors.outlineVariant
                                  .withValues(alpha: 0.35 * titleOpacity),
                              width: 0.8,
                            ),
                          ),
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                ),
              // Floating Back / Collapsing Title / Favourite controls
              Positioned(
                top: topPadding + 8.r,
                left: 16.r,
                right: 16.r,
                height: 46.r,
                child: Row(
                  children: [
                    _FloatingCircleControl(
                      glassOpacity: 1.0 - titleOpacity,
                      child: AppBouncingTap(
                        onTap: () => AppNavigation.back(context),
                        pressedScale: 0.88,
                        child: SizedBox(
                          width: 42.r,
                          height: 42.r,
                          child: Icon(
                            Icons.arrow_back_rounded,
                            size: 19.r,
                            color: Color.lerp(
                              Colors.white,
                              context.appColors.onSurface,
                              titleOpacity,
                            ),
                          ),
                        ),
                      ),
                    ),
                    10.horizontalSpace,
                    Expanded(
                      child: Opacity(
                        opacity: titleOpacity,
                        child: Transform.translate(
                          offset: Offset(0, 8 * (1.0 - titleOpacity)),
                          child: AppText(
                            item.name,
                            style: AppTextStyles.titleMedium(context).copyWith(
                              fontWeight: FontWeight.w900,
                              fontSize: 16.5.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                    10.horizontalSpace,
                    _FloatingCircleControl(
                      glassOpacity: 1.0 - titleOpacity,
                      child: IconTheme.merge(
                        data: IconThemeData(
                          color: Color.lerp(
                            Colors.white,
                            context.appColors.onSurface,
                            titleOpacity,
                          ),
                        ),
                        child: CatalogFavouriteSection(
                          id: item.id,
                          food: false,
                          initialValue: item.isFavorite,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FloatingCircleControl extends StatelessWidget {
  const _FloatingCircleControl({
    required this.glassOpacity,
    required this.child,
  });

  final double glassOpacity;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bg = Color.lerp(
      context.appColors.surfaceContainerLow,
      const Color(0xFF101016).withValues(alpha: 0.56),
      glassOpacity.clamp(0.0, 1.0),
    )!;
    final border = Color.lerp(
      context.appColors.outlineVariant.withValues(alpha: 0.5),
      Colors.white.withValues(alpha: 0.22),
      glassOpacity.clamp(0.0, 1.0),
    )!;

    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: Border.all(color: border, width: 1.r),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _LiveStatusPill extends StatelessWidget {
  const _LiveStatusPill({
    required this.open,
    required this.label,
    required this.radar,
  });

  final bool open;
  final String label;
  final Animation<double> radar;

  @override
  Widget build(BuildContext context) {
    final dotColor = open ? const Color(0xFF00E676) : const Color(0xFFFF5252);
    return ClipRRect(
      borderRadius: BorderRadius.circular(18).r,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h).r,
          decoration: BoxDecoration(
            color: const Color(0xFF101016).withValues(alpha: 0.68),
            borderRadius: BorderRadius.circular(18).r,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.20),
              width: 0.9.r,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 12.r,
                height: 12.r,
                child: AnimatedBuilder(
                  animation: radar,
                  builder: (context, _) {
                    final t = open ? radar.value : 0.0;
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        if (open)
                          Container(
                            width: 6.r + 10.r * t,
                            height: 6.r + 10.r * t,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: dotColor.withValues(
                                  alpha: ((1.0 - t) * 0.7).clamp(0.0, 0.7),
                                ),
                                width: 1.2,
                              ),
                            ),
                          ),
                        Container(
                          width: 6.5.r,
                          height: 6.5.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: dotColor,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              6.horizontalSpace,
              AppText(
                label,
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 9.5.sp,
                  letterSpacing: 0.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroFallbackArt extends StatelessWidget {
  const _HeroFallbackArt({required this.visual});
  final CategoryVisual visual;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      CustomPaint(painter: _HeroArtPainter(accent: visual.accent)),
      PositionedDirectional(
        end: 18.r,
        bottom: 32.r,
        child: Transform.rotate(
          angle: -math.pi / 16,
          child: Icon(
            visual.icon,
            size: 132.r,
            color: Colors.white.withValues(alpha: 0.14),
          ),
        ),
      ),
    ],
  );
}

class _HeroArtPainter extends CustomPainter {
  const _HeroArtPainter({required this.accent});
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(accent, const Color(0xFF141418), 0.18)!,
            Color.lerp(accent, const Color(0xFF141418), 0.65)!,
            const Color(0xFF0E0E13),
          ],
        ).createShader(rect),
    );
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = Colors.white.withValues(alpha: 0.12);
    final c = Offset(size.width * 0.84, size.height * 0.42);
    canvas.drawCircle(c, size.height * 0.42, ring);
    canvas.drawCircle(c, size.height * 0.72, ring);
  }

  @override
  bool shouldRepaint(covariant _HeroArtPainter oldDelegate) =>
      oldDelegate.accent != accent;
}
