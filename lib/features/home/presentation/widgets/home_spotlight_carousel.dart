import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'home_motion.dart';

/// Cinematic 3D perspective carousel spotlighting real open restaurants.
/// Falls back to an animated editorial hero banner when none are loaded yet.
class HomeSpotlightCarousel extends StatefulWidget {
  const HomeSpotlightCarousel({super.key, required this.restaurants});

  final List<RestaurantEntity> restaurants;

  @override
  State<HomeSpotlightCarousel> createState() => _HomeSpotlightCarouselState();
}

class _HomeSpotlightCarouselState extends State<HomeSpotlightCarousel>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _kenBurnsController;
  late final AnimationController _progressController;
  double _page = 0.0;
  int _activeIndex = 0;
  bool _userDragging = false;
  bool _continuous = false;

  static const _autoAdvanceDuration = Duration(milliseconds: 4600);

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92)
      ..addListener(_handleScroll);
    _kenBurnsController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    );
    _progressController =
        AnimationController(vsync: this, duration: _autoAdvanceDuration)
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              _advancePage();
            }
          });
  }

  void _handleScroll() {
    final next = _pageController.hasClients
        ? (_pageController.page ?? _activeIndex.toDouble())
        : 0.0;
    if ((next - _page).abs() > 0.002) {
      setState(() => _page = next);
    }
  }

  void _advancePage() {
    if (!mounted ||
        !_pageController.hasClients ||
        _userDragging ||
        widget.restaurants.length < 2) {
      return;
    }
    final next = (_activeIndex + 1) % widget.restaurants.length;
    unawaited(
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  void _syncAnimationState() {
    final shouldRun = shouldRunContinuousMotion(context);
    if (shouldRun && !_continuous) {
      _continuous = true;
      _kenBurnsController.repeat(reverse: true);
      if (widget.restaurants.length > 1) _progressController.forward(from: 0.0);
    } else if (!shouldRun && _continuous) {
      _continuous = false;
      _kenBurnsController
        ..stop()
        ..value = 0.0;
      _progressController
        ..stop()
        ..value = 0.35;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimationState();
  }

  @override
  void didUpdateWidget(covariant HomeSpotlightCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_continuous) {
      if (widget.restaurants.length > 1 && !_progressController.isAnimating) {
        _progressController.forward(from: 0.0);
      } else if (widget.restaurants.length <= 1) {
        _progressController
          ..stop()
          ..value = 0.0;
      }
    }
    if (_activeIndex >= widget.restaurants.length) {
      _activeIndex = 0;
      _page = 0.0;
    }
  }

  @override
  void dispose() {
    _pageController.removeListener(_handleScroll);
    _pageController.dispose();
    _kenBurnsController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.restaurants;
    final scaleFactor = MediaQuery.textScalerOf(
      context,
    ).scale(1).clamp(1.0, 1.5);
    final cardHeight = 168.r * (0.92 + 0.14 * scaleFactor);

    if (items.isEmpty) {
      return _EditorialFallbackHero(height: cardHeight);
    }

    if (items.length == 1) {
      return SizedBox(
        height: cardHeight,
        child: _SpotlightRestaurantCard(
          restaurant: items.first,
          rank: 0,
          parallaxDelta: 0.0,
          kenBurns: _kenBurnsController,
          isActive: true,
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: cardHeight,
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollStartNotification &&
                  notification.dragDetails != null) {
                _userDragging = true;
                _progressController.stop();
              } else if (notification is ScrollEndNotification) {
                _userDragging = false;
                if (_continuous && items.length > 1) {
                  _progressController.forward(from: 0.0);
                }
              }
              return false;
            },
            child: PageView.builder(
              controller: _pageController,
              padEnds: items.length == 1,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              itemCount: items.length,
              onPageChanged: (index) {
                setState(() => _activeIndex = index);
                if (_continuous && items.length > 1) {
                  _progressController.forward(from: 0.0);
                }
              },
              itemBuilder: (context, index) {
                final delta = (_page - index).clamp(-1.0, 1.0);
                final scale = 1.0 - delta.abs() * 0.075;
                final rotateY = delta * 0.16;
                return Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: items.length > 1 ? 10.r : 0,
                  ),
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.0012)
                      ..rotateY(rotateY)
                      ..scaleByDouble(scale, scale, 1.0, 1.0),
                    child: _SpotlightRestaurantCard(
                      restaurant: items[index],
                      rank: index,
                      parallaxDelta: delta,
                      kenBurns: _kenBurnsController,
                      isActive: index == _activeIndex,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        if (items.length > 1) ...[
          12.verticalSpace,
          AnimatedBuilder(
            animation: _progressController,
            builder: (context, _) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  _ProgressDot(
                    active: i == _activeIndex,
                    progress: i == _activeIndex
                        ? (_continuous ? _progressController.value : 0.65)
                        : 0.0,
                  ),
                  if (i < items.length - 1) 6.horizontalSpace,
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _ProgressDot extends StatelessWidget {
  const _ProgressDot({required this.active, required this.progress});

  final bool active;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final trackColor = context.appColors.outlineVariant.withValues(alpha: 0.55);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      width: active ? 28.r : 7.r,
      height: 5.5.r,
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: BorderRadius.circular(10).r,
      ),
      clipBehavior: Clip.antiAlias,
      alignment: AlignmentDirectional.centerStart,
      child: active
          ? FractionallySizedBox(
              widthFactor: progress.clamp(0.12, 1.0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.appColors.primary,
                  borderRadius: BorderRadius.circular(10).r,
                ),
                child: const SizedBox.expand(),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}

class _SpotlightRestaurantCard extends StatefulWidget {
  const _SpotlightRestaurantCard({
    required this.restaurant,
    required this.rank,
    required this.parallaxDelta,
    required this.kenBurns,
    required this.isActive,
  });

  final RestaurantEntity restaurant;
  final int rank;
  final double parallaxDelta;
  final Animation<double> kenBurns;
  final bool isActive;

  @override
  State<_SpotlightRestaurantCard> createState() =>
      _SpotlightRestaurantCardState();
}

class _SpotlightRestaurantCardState extends State<_SpotlightRestaurantCard> {
  double _tiltX = 0.0;
  double _tiltY = 0.0;
  Offset _glare = Offset.zero;
  bool _tilting = false;

  void _updateTilt(Offset local, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final nx = ((local.dx - size.width / 2) / (size.width / 2)).clamp(
      -1.0,
      1.0,
    );
    final ny = ((local.dy - size.height / 2) / (size.height / 2)).clamp(
      -1.0,
      1.0,
    );
    setState(() {
      _tilting = true;
      _tiltY = nx * 0.085;
      _tiltX = -ny * 0.085;
      _glare = Offset(nx, ny);
    });
  }

  void _resetTilt() {
    if (!_tilting) return;
    setState(() {
      _tilting = false;
      _tiltX = 0.0;
      _tiltY = 0.0;
      _glare = Offset.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.restaurant;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final isFast = r.deliveryTime <= 25;
    final badgeLabel = widget.rank == 0
        ? 'TOP PICK'
        : isFast
        ? 'FAST DELIVERY'
        : 'TRENDING';
    final badgeIcon = widget.rank == 0
        ? Icons.auto_awesome_rounded
        : isFast
        ? Icons.bolt_rounded
        : Icons.local_fire_department_rounded;
    final ratingLabel = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toString(),
      decimalDigits: 1,
    ).format(r.rating);
    final etaLabel = AppLocalizations.of(
      context,
    )!.deliveryMinutes(r.deliveryTime.round());

    return LayoutBuilder(
      builder: (context, constraints) => GestureDetector(
        onLongPressStart: (d) =>
            _updateTilt(d.localPosition, constraints.biggest),
        onLongPressMoveUpdate: (d) =>
            _updateTilt(d.localPosition, constraints.biggest),
        onLongPressEnd: (_) => _resetTilt(),
        onLongPressCancel: _resetTilt,
        child: AnimatedContainer(
          duration: Duration(milliseconds: _tilting ? 70 : 280),
          curve: Curves.easeOutCubic,
          transformAlignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(_tiltX)
            ..rotateY(_tiltY),
          child: AppBouncingTap(
            onTap: () =>
                AppNavigation.push(context, '/restaurant_screen', arguments: r),
            pressedScale: 0.97,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28).r,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(
                      context.appColors.primary,
                      const Color(0xFF141416),
                      dark ? 0.45 : 0.25,
                    )!,
                    const Color(0xFF141416),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.42 : 0.14),
                    blurRadius: 20.r,
                    offset: Offset(0, 8.h),
                  ),
                  BoxShadow(
                    color: context.appColors.primary.withValues(
                      alpha: dark ? 0.16 : 0.06,
                    ),
                    blurRadius: 28.r,
                    offset: Offset(0, 10.h),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Parallax + Ken Burns Cover Photography
                  AnimatedBuilder(
                    animation: widget.kenBurns,
                    builder: (context, child) {
                      final zoom = widget.isActive
                          ? 1.06 + 0.07 * widget.kenBurns.value
                          : 1.06;
                      return Transform.translate(
                        offset: Offset(widget.parallaxDelta * 26.0, 0),
                        child: Transform.scale(scale: zoom, child: child),
                      );
                    },
                    child: AppNetworkImage(
                      url: r.logoUrl,
                      width: double.infinity,
                      height: double.infinity,
                      radius: 0,
                      fit: BoxFit.cover,
                      fallback: _SpotlightArtFallback(
                        primary: context.appColors.primary,
                      ),
                    ),
                  ),
                  // Editorial scrim for sharp white headline contrast
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.35, 1.0],
                        colors: [
                          Colors.black.withValues(alpha: 0.28),
                          Colors.black.withValues(alpha: 0.14),
                          Colors.black.withValues(alpha: 0.80),
                        ],
                      ),
                    ),
                  ),
                  // Touch-reactive specular light sheen
                  if (_tilting)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: Alignment(_glare.dx, _glare.dy),
                              radius: 0.9,
                              colors: [
                                Colors.white.withValues(alpha: 0.22),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  // Foreground editorial content
                  Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top Row: Spotlight badge + rating chip
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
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
                                      color: AppPastelColors.neonLime,
                                      borderRadius: BorderRadius.circular(18).r,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          badgeIcon,
                                          size: 13.r,
                                          color: const Color(0xFF141416),
                                        ),
                                        4.horizontalSpace,
                                        Flexible(
                                          child: AppText(
                                            badgeLabel,
                                            style:
                                                AppTextStyles.labelSmall(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFF141416,
                                                  ),
                                                  fontSize: 9.5.sp,
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: 0.6,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            8.horizontalSpace,
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 9.w,
                                vertical: 5.h,
                              ).r,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18).r,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.star_rounded,
                                    size: 13.r,
                                    color: const Color(0xFFFF9800),
                                  ),
                                  3.horizontalSpace,
                                  AppText(
                                    ratingLabel,
                                    style: AppTextStyles.labelSmall(context)
                                        .copyWith(
                                          color: const Color(0xFF141416),
                                          fontWeight: FontWeight.w900,
                                          fontSize: 10.5.sp,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        // Bottom Row: Title + meta + shimmering CTA pill
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AppText(
                                    r.name,
                                    style: AppTextStyles.headlineMedium(context)
                                        .copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 20.sp,
                                          height: 1.1,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  5.verticalSpace,
                                  Row(
                                    children: [
                                      Flexible(
                                        child: AppText(
                                          '${r.category} · $etaLabel',
                                          style:
                                              AppTextStyles.labelSmall(
                                                context,
                                              ).copyWith(
                                                color: Colors.white.withValues(
                                                  alpha: 0.88,
                                                ),
                                                fontWeight: FontWeight.w600,
                                                fontSize: 11.5.sp,
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            10.horizontalSpace,
                            HomeShimmerSweep(
                              radius: 22,
                              intensity: 0.36,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 14.w,
                                  vertical: 9.h,
                                ).r,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(22).r,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    AppText(
                                      AppLocalizations.of(context)!.order,
                                      style: AppTextStyles.labelSmall(context)
                                          .copyWith(
                                            color: const Color(0xFF141416),
                                            fontWeight: FontWeight.w900,
                                            fontSize: 11.5.sp,
                                          ),
                                    ),
                                    4.horizontalSpace,
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 14.r,
                                      color: const Color(0xFF141416),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SpotlightArtFallback extends StatelessWidget {
  const _SpotlightArtFallback({required this.primary});
  final Color primary;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _EditorialGeometryPainter(primary: primary));
}

class _EditorialFallbackHero extends StatefulWidget {
  const _EditorialFallbackHero({required this.height});
  final double height;

  @override
  State<_EditorialFallbackHero> createState() => _EditorialFallbackHeroState();
}

class _EditorialFallbackHeroState extends State<_EditorialFallbackHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _controller.repeat();
    } else if (!run && _running) {
      _running = false;
      _controller
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = context.appColors.primary;
    return AppBouncingTap(
      onTap: () => AppNavigation.push(context, '/all_restaurants_screen'),
      child: Container(
        height: widget.height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28).r,
          boxShadow: [
            BoxShadow(
              color: primary.withValues(alpha: 0.25),
              blurRadius: 22.r,
              offset: Offset(0, 10.h),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => CustomPaint(
                painter: _EditorialGeometryPainter(
                  primary: primary,
                  phase: _controller.value * math.pi * 2,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ).r,
                    decoration: BoxDecoration(
                      color: AppPastelColors.neonLime,
                      borderRadius: BorderRadius.circular(18).r,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bolt_rounded,
                          size: 13.r,
                          color: const Color(0xFF141416),
                        ),
                        4.horizontalSpace,
                        AppText(
                          'FRESHLY MADE',
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: const Color(0xFF141416),
                            fontWeight: FontWeight.w900,
                            fontSize: 9.5.sp,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        AppLocalizations.of(context)!.openRestaurants,
                        style: AppTextStyles.headlineMedium(context).copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      6.verticalSpace,
                      HomeShimmerSweep(
                        radius: 22,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 8.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22).r,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppText(
                                AppLocalizations.of(context)!.seeAll,
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: const Color(0xFF141416),
                                      fontWeight: FontWeight.w900,
                                    ),
                              ),
                              4.horizontalSpace,
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 14.r,
                                color: const Color(0xFF141416),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditorialGeometryPainter extends CustomPainter {
  const _EditorialGeometryPainter({required this.primary, this.phase = 0.0});

  final Color primary;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bg = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(primary, const Color(0xFFFF7A00), 0.15)!,
          Color.lerp(primary, const Color(0xFF141416), 0.58)!,
          const Color(0xFF121218),
        ],
      ).createShader(rect);
    canvas.drawRect(rect, bg);

    final c1 = Offset(
      size.width * 0.85 + math.cos(phase) * 14,
      size.height * 0.25 + math.sin(phase) * 10,
    );
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = Colors.white.withValues(alpha: 0.14);
    canvas.drawCircle(c1, size.height * 0.42, ringPaint);
    canvas.drawCircle(c1, size.height * 0.68, ringPaint);

    final glow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFDFFF32).withValues(alpha: 0.22),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: c1, radius: size.height * 0.7));
    canvas.drawCircle(c1, size.height * 0.7, glow);
  }

  @override
  bool shouldRepaint(covariant _EditorialGeometryPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.primary != primary;
}
