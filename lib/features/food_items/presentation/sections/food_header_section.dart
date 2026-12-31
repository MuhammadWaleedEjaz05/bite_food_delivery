import 'dart:math' as math;
import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/favourites/presentation/sections/catalog_favourite_section.dart';
import 'package:bite_food_delivery/features/food_items/bloc/cubit/food_details_cubit.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Studio-grade collapsing 3D turntable hero stage with rotating orbital rings,
/// floating bokeh embers, synchronized breathing ground shadow, tap-to-zoom pop,
/// elastic drag-to-spin physics, multi-image swipe parallax, and curved sheet lip.
class FoodHeaderSection extends StatefulWidget {
  const FoodHeaderSection({super.key});

  @override
  State<FoodHeaderSection> createState() => _FoodHeaderSectionState();
}

class _FoodHeaderSectionState extends State<FoodHeaderSection>
    with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final AnimationController _orbitController;
  late final AnimationController _zoomController;
  late final Animation<double> _zoomScale;
  PageController? _galleryController;

  bool _running = false;
  double _rotationY = 0.0;
  double _tiltX = 0.0;
  double _galleryPage = 0.0;
  int _activeImage = 0;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    );
    _zoomController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _zoomScale = Tween<double>(begin: 1.0, end: 1.12).animate(
      CurvedAnimation(parent: _zoomController, curve: Curves.easeOutBack),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final images = context.read<FoodDetailsCubit>().arguments.item.images;
    if (images.length > 1 && _galleryController == null) {
      _galleryController = PageController()
        ..addListener(() {
          final controller = _galleryController;
          if (!mounted || controller == null || !controller.hasClients) return;
          final next = controller.page ?? 0.0;
          if ((next - _galleryPage).abs() > 0.005) {
            setState(() => _galleryPage = next);
          }
        });
    }
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _floatController.repeat(reverse: true);
      _orbitController.repeat();
    } else if (!run && _running) {
      _running = false;
      _floatController
        ..stop()
        ..value = 0.5;
      _orbitController
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    _orbitController.dispose();
    _zoomController.dispose();
    _galleryController?.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _rotationY += details.delta.dx * 0.016;
      _tiltX = (_tiltX - details.delta.dy * 0.009).clamp(-0.26, 0.26);
    });
  }

  void _onPanEnd() {
    if (_tiltX != 0.0) {
      setState(() => _tiltX = 0.0);
    }
  }

  void _onDishTap() {
    if (!shouldRunContinuousMotion(context)) return;
    if (_zoomController.value < 0.5) {
      _zoomController.forward();
    } else {
      _zoomController.reverse();
    }
  }

  Widget _buildDishVisual({
    required String url,
    required bool dark,
    required CategoryVisual visual,
  }) {
    final art = AppNetworkImage(
      url: url,
      width: 264.r,
      height: 214.r,
      radius: 26,
      fit: BoxFit.contain,
      fallback: _DishFallback(visual: visual),
    );
    if (dark) return art;
    return ColorFiltered(
      colorFilter: const ColorFilter.mode(
        Color(0xFFFAF5F0),
        BlendMode.multiply,
      ),
      child: art,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FoodDetailsCubit>();
    final item = cubit.arguments.item;
    final visual = categoryVisualFor(item.category);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final expandedHeight = 276.r;
    final topPadding = MediaQuery.paddingOf(context).top;
    final collapsedHeight = kToolbarHeight + topPadding + 10.r;
    final stageBg = dark ? visual.darkBg : const Color(0xFFFAF5F0);
    final images = item.images.where((e) => e.trim().isNotEmpty).toList();
    final hasGallery = images.length > 1;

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
          final hintOpacity = (1.0 - collapseT * 2.4).clamp(0.0, 1.0);

          return Stack(
            fit: StackFit.expand,
            children: [
              // Interactive 3D Studio Stage
              FlexibleSpaceBar(
                stretchModes: const [StretchMode.zoomBackground],
                collapseMode: CollapseMode.parallax,
                background: GestureDetector(
                  onTap: _onDishTap,
                  onPanUpdate: hasGallery ? null : _onPanUpdate,
                  onPanEnd: hasGallery ? null : (_) => _onPanEnd(),
                  onPanCancel: hasGallery ? null : _onPanEnd,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0, -0.05),
                        radius: 0.95,
                        colors: [
                          dark
                              ? Color.lerp(stageBg, visual.accent, 0.32)!
                              : Colors.white,
                          stageBg,
                        ],
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Rotating orbital dashed ring + drifting studio bokeh embers
                        Positioned.fill(
                          child: IgnorePointer(
                            child: AnimatedBuilder(
                              animation: _orbitController,
                              builder: (context, _) => CustomPaint(
                                painter: _StudioStagePainter(
                                  phase: _orbitController.value * math.pi * 2,
                                  accent: visual.accent,
                                  dark: dark,
                                  tiltOffset: Offset(
                                    _rotationY * 14,
                                    _tiltX * 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Synchronized breathing radial ground shadow
                        Positioned(
                          bottom: 34.r,
                          child: AnimatedBuilder(
                            animation: _floatController,
                            builder: (context, _) {
                              final lift = _floatController.value;
                              final scale = 1.08 - 0.18 * lift;
                              final alpha = (dark ? 0.38 : 0.16) - 0.06 * lift;
                              return Transform.scale(
                                scale: scale,
                                child: Container(
                                  width: 196.r,
                                  height: 44.r,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.elliptical(196.r, 44.r),
                                    ),
                                    gradient: RadialGradient(
                                      colors: [
                                        (dark ? Colors.black : visual.accent)
                                            .withValues(
                                              alpha: alpha.clamp(0.04, 0.45),
                                            ),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        // Hero Dish (3D spin turntable OR swipeable parallax gallery)
                        Padding(
                          padding: EdgeInsets.only(
                            top: topPadding + 18.r,
                            bottom: 28.r,
                          ),
                          child: hasGallery && _galleryController != null
                              ? PageView.builder(
                                  controller: _galleryController,
                                  physics: const BouncingScrollPhysics(
                                    parent: AlwaysScrollableScrollPhysics(),
                                  ),
                                  itemCount: images.length,
                                  onPageChanged: (i) =>
                                      setState(() => _activeImage = i),
                                  itemBuilder: (context, index) {
                                    final delta = (_galleryPage - index).clamp(
                                      -1.0,
                                      1.0,
                                    );
                                    return Center(
                                      child: AnimatedBuilder(
                                        animation: Listenable.merge([
                                          _floatController,
                                          _zoomScale,
                                        ]),
                                        builder: (context, child) {
                                          final bob =
                                              -5.0 +
                                              10.0 * _floatController.value;
                                          return Transform.translate(
                                            offset: Offset(delta * -34, bob),
                                            child: Transform.scale(
                                              scale:
                                                  (1.0 - delta.abs() * 0.14) *
                                                  _zoomScale.value,
                                              child: child,
                                            ),
                                          );
                                        },
                                        child: _buildDishVisual(
                                          url: images[index],
                                          dark: dark,
                                          visual: visual,
                                        ),
                                      ),
                                    );
                                  },
                                )
                              : AnimatedBuilder(
                                  animation: Listenable.merge([
                                    _floatController,
                                    _zoomScale,
                                  ]),
                                  builder: (context, child) {
                                    final bob =
                                        -6.0 + 12.0 * _floatController.value;
                                    return Transform.translate(
                                      offset: Offset(0, bob),
                                      child: Transform(
                                        alignment: Alignment.center,
                                        transform: Matrix4.identity()
                                          ..setEntry(3, 2, 0.0012)
                                          ..rotateX(_tiltX)
                                          ..rotateY(_rotationY)
                                          ..scaleByDouble(
                                            _zoomScale.value,
                                            _zoomScale.value,
                                            1.0,
                                            1.0,
                                          ),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: _buildDishVisual(
                                    url: images.firstOrNull ?? '',
                                    dark: dark,
                                    visual: visual,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Gallery dots OR animated rotating Spin 360° pill above sheet lip
              if (hintOpacity > 0.02)
                PositionedDirectional(
                  start: 20.r,
                  end: 20.r,
                  bottom: 32.r,
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: hintOpacity,
                      child: Row(
                        mainAxisAlignment: hasGallery
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.end,
                        children: hasGallery
                            ? [
                                for (var i = 0; i < images.length; i++) ...[
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 240),
                                    curve: Curves.easeOutCubic,
                                    width: i == _activeImage ? 22.r : 6.r,
                                    height: 6.r,
                                    decoration: BoxDecoration(
                                      color: i == _activeImage
                                          ? visual.accent
                                          : context.appColors.outlineVariant
                                                .withValues(alpha: 0.6),
                                      borderRadius: BorderRadius.circular(10).r,
                                    ),
                                  ),
                                  if (i < images.length - 1) 6.horizontalSpace,
                                ],
                              ]
                            : [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 5.h,
                                  ).r,
                                  decoration: BoxDecoration(
                                    color:
                                        (dark
                                                ? const Color(0xFF14141A)
                                                : Colors.white)
                                            .withValues(alpha: 0.92),
                                    borderRadius: BorderRadius.circular(18).r,
                                    border: Border.all(
                                      color: context.appColors.outlineVariant
                                          .withValues(alpha: dark ? 0.35 : 0.5),
                                      width: 1.r,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: dark ? 0.28 : 0.06,
                                        ),
                                        blurRadius: 10.r,
                                        offset: Offset(0, 3.h),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      RotationTransition(
                                        turns: _orbitController,
                                        child: Icon(
                                          Icons.sync_rounded,
                                          size: 13.r,
                                          color: visual.accent,
                                        ),
                                      ),
                                      5.horizontalSpace,
                                      AppText(
                                        'Spin 360°',
                                        style: AppTextStyles.labelSmall(context)
                                            .copyWith(
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                      ),
                    ),
                  ),
                ),
              // Curved bottom sheet lip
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
              // Frosted sticky top bar fading in when collapsed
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
                            alpha: (dark ? 0.85 : 0.90) * titleOpacity,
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
                    _HeaderOrb(
                      child: AppBouncingTap(
                        onTap: () => AppNavigation.back(context),
                        pressedScale: 0.88,
                        child: SizedBox(
                          width: 42.r,
                          height: 42.r,
                          child: Icon(
                            Icons.arrow_back_rounded,
                            size: 19.r,
                            color: context.appColors.onSurface,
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
                              fontSize: 16.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                    10.horizontalSpace,
                    _HeaderOrb(
                      child: CatalogFavouriteSection(
                        id: item.id,
                        food: true,
                        initialValue: item.isFavorite ?? false,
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

class _StudioStagePainter extends CustomPainter {
  const _StudioStagePainter({
    required this.phase,
    required this.accent,
    required this.dark,
    required this.tiltOffset,
  });

  final double phase;
  final Color accent;
  final bool dark;
  final Offset tiltOffset;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.48) + tiltOffset;
    final outerR = size.shortestSide * 0.40;
    final innerR = size.shortestSide * 0.30;

    // Soft ambient accent halo directly behind the dish
    canvas.drawCircle(
      center,
      outerR * 1.15,
      Paint()
        ..shader = RadialGradient(
          colors: [
            accent.withValues(alpha: dark ? 0.24 : 0.11),
            accent.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: outerR * 1.15)),
    );

    // Slowly rotating orbital dashed ring
    final dashPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..color = accent.withValues(alpha: dark ? 0.28 : 0.18);
    const segments = 24;
    const sweep = (math.pi * 2) / segments;
    for (var i = 0; i < segments; i++) {
      final start = phase + i * sweep;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerR),
        start,
        sweep * 0.48,
        false,
        dashPaint,
      );
    }

    // Subtle crisp inner solid ring
    canvas.drawCircle(
      center,
      innerR,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..color = accent.withValues(alpha: dark ? 0.18 : 0.10),
    );

    // Floating studio bokeh sparkle dots orbiting slowly
    const particleCount = 6;
    for (var i = 0; i < particleCount; i++) {
      final angle = phase * (i.isEven ? 1.0 : -0.7) + i * 1.05;
      final r = innerR + (i % 3) * (size.shortestSide * 0.09);
      final px = center.dx + math.cos(angle) * r;
      final py = center.dy + math.sin(angle) * r * 0.78;
      final dotR = (i % 2 == 0 ? 4.2 : 2.6);
      final alpha = (0.28 + 0.18 * math.sin(phase * 2 + i)).clamp(0.1, 0.55);
      canvas.drawCircle(
        Offset(px, py),
        dotR,
        Paint()..color = accent.withValues(alpha: dark ? alpha : alpha * 0.75),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StudioStagePainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.accent != accent ||
      oldDelegate.dark != dark ||
      oldDelegate.tiltOffset != tiltOffset;
}

class _HeaderOrb extends StatelessWidget {
  const _HeaderOrb({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            color: context.appColors.surfaceContainerLow.withValues(
              alpha: dark ? 0.82 : 0.90,
            ),
            shape: BoxShape.circle,
            border: Border.all(
              color: context.appColors.outlineVariant.withValues(
                alpha: dark ? 0.35 : 0.55,
              ),
              width: 1.r,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: dark ? 0.3 : 0.06),
                blurRadius: 10.r,
                offset: Offset(0, 3.h),
              ),
            ],
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _DishFallback extends StatelessWidget {
  const _DishFallback({required this.visual});
  final CategoryVisual visual;

  @override
  Widget build(BuildContext context) => Container(
    width: 152.r,
    height: 152.r,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          visual.accent.withValues(alpha: 0.24),
          visual.accent.withValues(alpha: 0.08),
        ],
      ),
      border: Border.all(
        color: visual.accent.withValues(alpha: 0.26),
        width: 1.4,
      ),
    ),
    child: Icon(visual.icon, size: 68.r, color: visual.accent),
  );
}
