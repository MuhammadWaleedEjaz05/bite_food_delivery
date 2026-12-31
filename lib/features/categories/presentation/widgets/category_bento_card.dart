import 'dart:math' as math;
import 'dart:ui';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Full-bleed editorial bento tile for the All Categories gallery.
/// Features edge-to-edge food photography, subtle Ken Burns motion,
/// viewport parallax, long-press 3D tilt, and radial specular glare.
class CategoryBentoCard extends StatefulWidget {
  const CategoryBentoCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.onTap,
    this.openCount = 0,
    this.featured = false,
    this.wide = false,
    this.height,
    this.imageParallax = 0.0,
    this.index = 0,
  });

  final String name;
  final String imageUrl;
  final VoidCallback onTap;
  final int openCount;
  final bool featured;
  final bool wide;
  final double? height;
  final double imageParallax;
  final int index;

  @override
  State<CategoryBentoCard> createState() => _CategoryBentoCardState();
}

class _CategoryBentoCardState extends State<CategoryBentoCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _kenBurns;
  bool _running = false;
  double _tiltX = 0.0;
  double _tiltY = 0.0;
  Offset _glare = Offset.zero;
  bool _tilting = false;

  @override
  void initState() {
    super.initState();
    _kenBurns = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 6800 + (widget.index % 3) * 1100),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context) && widget.featured;
    if (run && !_running) {
      _running = true;
      _kenBurns.repeat(reverse: true);
    } else if (!run && _running) {
      _running = false;
      _kenBurns
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _kenBurns.dispose();
    super.dispose();
  }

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
      _tiltY = nx * 0.095;
      _tiltX = -ny * 0.095;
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final displayName = widget.name.trim().toLowerCase() == 'deserts'
        ? 'Desserts'
        : widget.name;
    final visual = categoryVisualFor(displayName);
    final scaleFactor = MediaQuery.textScalerOf(
      context,
    ).scale(1).clamp(1.0, 1.5);
    final resolvedHeight =
        widget.height ??
        ((widget.featured
                ? 190.r
                : widget.wide
                ? 144.r
                : 174.r) *
            (0.88 + 0.16 * scaleFactor));
    final countLabel = widget.openCount > 0
        ? (widget.openCount == 1 ? '1 open' : '${widget.openCount} open')
        : null;
    final showRowBanner = widget.featured || widget.wide;

    return LayoutBuilder(
      builder: (context, constraints) => GestureDetector(
        onLongPressStart: (d) => _updateTilt(
          d.localPosition,
          Size(constraints.maxWidth, resolvedHeight),
        ),
        onLongPressMoveUpdate: (d) => _updateTilt(
          d.localPosition,
          Size(constraints.maxWidth, resolvedHeight),
        ),
        onLongPressEnd: (_) => _resetTilt(),
        onLongPressCancel: _resetTilt,
        child: AnimatedContainer(
          duration: Duration(milliseconds: _tilting ? 70 : 280),
          curve: Curves.easeOutCubic,
          transformAlignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateX(_tiltX)
            ..rotateY(_tiltY),
          child: AppBouncingTap(
            onTap: widget.onTap,
            pressedScale: 0.96,
            child: Container(
              height: resolvedHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  widget.featured ? 28 : 24,
                ).r,
                border: Border.all(
                  color: dark
                      ? Colors.white.withValues(alpha: 0.10)
                      : visual.accent.withValues(alpha: 0.16),
                  width: 1.r,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.42 : 0.12),
                    blurRadius: widget.featured ? 24.r : 18.r,
                    offset: Offset(0, widget.featured ? 10.h : 7.h),
                  ),
                  BoxShadow(
                    color: visual.accent.withValues(alpha: dark ? 0.14 : 0.04),
                    blurRadius: 24.r,
                    offset: Offset(0, 8.h),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: ClipRect(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Edge-to-edge Cover Photo with Ken Burns + Parallax
                    AnimatedBuilder(
                      animation: _kenBurns,
                      builder: (context, child) {
                        final zoom = widget.featured
                            ? 1.10 + 0.07 * _kenBurns.value
                            : 1.12;
                        return Transform.translate(
                          offset: Offset(
                            0,
                            widget.imageParallax.clamp(-12.0, 12.0),
                          ),
                          child: Transform.scale(scale: zoom, child: child),
                        );
                      },
                      child: AppNetworkImage(
                        url: widget.imageUrl,
                        width: double.infinity,
                        height: resolvedHeight,
                        radius: 0,
                        fit: BoxFit.cover,
                        fallback: _CategoryArtworkFallback(
                          visual: visual,
                          featured: widget.featured,
                          phaseSeed: widget.index,
                        ),
                      ),
                    ),
                    // Rich multi-stop editorial gradient scrim for sharp legibility
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0.0, 0.34, 0.62, 1.0],
                          colors: [
                            Colors.black.withValues(alpha: 0.24),
                            Colors.black.withValues(alpha: 0.06),
                            Colors.black.withValues(alpha: 0.38),
                            Color.lerp(
                              const Color(0xFF0E0E14),
                              visual.accent,
                              0.14,
                            )!.withValues(alpha: 0.88),
                          ],
                        ),
                      ),
                    ),
                    // Touch-reactive specular glare
                    if (_tilting)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: Alignment(_glare.dx, _glare.dy),
                                radius: 0.9,
                                colors: [
                                  Colors.white.withValues(alpha: 0.24),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    // Foreground layout
                    Padding(
                      padding: EdgeInsets.all(widget.featured ? 18.r : 14.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Top Row: Icon glass chip + live open badge / featured tag
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget.featured)
                                Flexible(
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
                                          visual.icon,
                                          size: 13.r,
                                          color: const Color(0xFF141416),
                                        ),
                                        4.horizontalSpace,
                                        Flexible(
                                          child: AppText(
                                            'SPOTLIGHT',
                                            style:
                                                AppTextStyles.labelSmall(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFF141416,
                                                  ),
                                                  fontSize: 9.5.sp,
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: 0.65,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              else
                                _FrostedIconBadge(
                                  icon: visual.icon,
                                  accent: visual.accent,
                                ),
                              if (countLabel != null) ...[
                                6.horizontalSpace,
                                Flexible(
                                  child: _FrostedCountPill(label: countLabel),
                                ),
                              ],
                            ],
                          ),
                          // Bottom Row: Title + subtle subtitle + arrow CTA
                          if (showRowBanner)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      AppText(
                                        displayName,
                                        style:
                                            AppTextStyles.headlineMedium(
                                              context,
                                            ).copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w900,
                                              fontSize: widget.featured
                                                  ? 23.sp
                                                  : 19.sp,
                                              height: 1.08,
                                            ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      4.verticalSpace,
                                      AppText(
                                        countLabel != null
                                            ? '$countLabel now'
                                            : 'Tap to explore menu',
                                        style: AppTextStyles.labelSmall(context)
                                            .copyWith(
                                              color: Colors.white.withValues(
                                                alpha: 0.85,
                                              ),
                                              fontWeight: FontWeight.w600,
                                              fontSize: 11.5.sp,
                                            ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                10.horizontalSpace,
                                HomeShimmerSweep(
                                  radius: 22,
                                  intensity: 0.34,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 13.w,
                                      vertical: 8.5.h,
                                    ).r,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(22).r,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(
                                          child: AppText(
                                            'Explore',
                                            style:
                                                AppTextStyles.labelSmall(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFF141416,
                                                  ),
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 11.5.sp,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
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
                            )
                          else
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      AppText(
                                        displayName,
                                        style:
                                            AppTextStyles.titleMedium(
                                              context,
                                            ).copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w900,
                                              fontSize: 16.5.sp,
                                              height: 1.12,
                                            ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      2.verticalSpace,
                                      AppText(
                                        'Explore dishes',
                                        style: AppTextStyles.labelSmall(context)
                                            .copyWith(
                                              color: Colors.white.withValues(
                                                alpha: 0.78,
                                              ),
                                              fontSize: 10.5.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                6.horizontalSpace,
                                Container(
                                  width: 30.r,
                                  height: 30.r,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 14.r,
                                    color: const Color(0xFF141416),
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
      ),
    );
  }
}

class _FrostedIconBadge extends StatelessWidget {
  const _FrostedIconBadge({required this.icon, required this.accent});
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(13).r,
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        width: 36.r,
        height: 36.r,
        decoration: BoxDecoration(
          color: const Color(0xFF121218).withValues(alpha: 0.52),
          borderRadius: BorderRadius.circular(13).r,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.24),
            width: 0.9.r,
          ),
        ),
        child: Icon(
          icon,
          size: 18.r,
          color: Color.lerp(accent, Colors.white, 0.45)!,
        ),
      ),
    ),
  );
}

class _FrostedCountPill extends StatelessWidget {
  const _FrostedCountPill({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(16).r,
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.5.h).r,
        decoration: BoxDecoration(
          color: const Color(0xFF101016).withValues(alpha: 0.62),
          borderRadius: BorderRadius.circular(16).r,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.20),
            width: 0.9.r,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 5.5.r,
              height: 5.5.r,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF00E676),
              ),
            ),
            4.horizontalSpace,
            Flexible(
              child: AppText(
                label,
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: Colors.white,
                  fontSize: 9.5.sp,
                  fontWeight: FontWeight.w800,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _CategoryArtworkFallback extends StatelessWidget {
  const _CategoryArtworkFallback({
    required this.visual,
    required this.featured,
    required this.phaseSeed,
  });

  final CategoryVisual visual;
  final bool featured;
  final int phaseSeed;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      CustomPaint(
        painter: _BentoArtPainter(
          accent: visual.accent,
          angle: phaseSeed * 0.7,
        ),
      ),
      PositionedDirectional(
        end: featured ? 24.r : -10.r,
        top: featured ? 18.r : 24.r,
        child: Transform.rotate(
          angle: -0.14 + (phaseSeed % 2 == 0 ? 0.08 : -0.06),
          child: Icon(
            visual.icon,
            size: featured ? 112.r : 88.r,
            color: Colors.white.withValues(alpha: 0.16),
          ),
        ),
      ),
    ],
  );
}

class _BentoArtPainter extends CustomPainter {
  const _BentoArtPainter({required this.accent, required this.angle});
  final Color accent;
  final double angle;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bg = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          accent,
          Color.lerp(accent, const Color(0xFF141418), 0.56)!,
          const Color(0xFF121218),
        ],
      ).createShader(rect);
    canvas.drawRect(rect, bg);

    final c = Offset(
      size.width * (0.78 + math.cos(angle) * 0.08),
      size.height * (0.28 + math.sin(angle) * 0.08),
    );
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white.withValues(alpha: 0.14);
    canvas.drawCircle(c, size.shortestSide * 0.44, ring);
    canvas.drawCircle(c, size.shortestSide * 0.74, ring);
  }

  @override
  bool shouldRepaint(covariant _BentoArtPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.angle != angle;
}
