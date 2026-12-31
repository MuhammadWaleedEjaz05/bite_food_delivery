import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingSlide extends StatefulWidget {
  final String assetName;
  final String title;
  final String description;
  final Color? accentColor;
  final Color? pastelColor;
  final IconData? icon;
  final String? badgeText;
  final IconData? badgeIcon;
  final String? chipText;
  final List<FloatingGarnishData> garnishes;

  const OnboardingSlide({
    super.key,
    required this.assetName,
    required this.title,
    required this.description,
    this.accentColor,
    this.pastelColor,
    this.icon,
    this.badgeText,
    this.badgeIcon,
    this.chipText,
    this.garnishes = const [],
  });

  @override
  State<OnboardingSlide> createState() => _OnboardingSlideState();
}

class _OnboardingSlideState extends State<OnboardingSlide>
    with TickerProviderStateMixin {
  late final AnimationController _ambientController;
  late final AnimationController _tiltSpringController;
  late final AnimationController _tapSquashController;

  double _tiltX = 0.0;
  double _tiltY = 0.0;
  double _springStartX = 0.0;
  double _springStartY = 0.0;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );

    _tiltSpringController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 620),
    )..addListener(_onSpringTick);

    _tapSquashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _ambientController.repeat();
    } else if (!run && _running) {
      _running = false;
      _ambientController
        ..stop()
        ..value = 0.0;
    }
  }

  void _onSpringTick() {
    final t = Curves.elasticOut.transform(_tiltSpringController.value);
    if (!mounted) return;
    setState(() {
      _tiltX = _springStartX * (1.0 - t);
      _tiltY = _springStartY * (1.0 - t);
    });
  }

  @override
  void dispose() {
    _ambientController.dispose();
    _tiltSpringController
      ..removeListener(_onSpringTick)
      ..dispose();
    _tapSquashController.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_tiltSpringController.isAnimating) {
      _tiltSpringController.stop();
    }
    setState(() {
      _tiltY = (_tiltY + details.delta.dx * 0.003).clamp(-0.22, 0.22);
      _tiltX = (_tiltX - details.delta.dy * 0.003).clamp(-0.22, 0.22);
    });
  }

  void _onPanEnd(DragEndDetails _) {
    _springStartX = _tiltX;
    _springStartY = _tiltY;
    _tiltSpringController.forward(from: 0.0);
  }

  void _onTapDish() {
    _tapSquashController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final accent = widget.accentColor ?? widget.pastelColor ?? colors.primary;
    final hero = AppHeroPalette.of(context, accentOverride: accent);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final stage = GestureDetector(
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      onTap: _onTapDish,
      child: SizedBox(
        width: double.infinity,
        height: largeText ? 260.h : null,
        child: AnimatedBuilder(
          animation: Listenable.merge([
            _ambientController,
            _tapSquashController,
          ]),
          builder: (context, _) {
            final phase = _ambientController.value * math.pi * 2;
            final floatValue = math.sin(phase * 3);
            final squash = _tapSquashController.value;
            final scaleX = 1.0 + math.sin(squash * math.pi) * 0.14;
            final scaleY = 1.0 - math.sin(squash * math.pi) * 0.11;

            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0014)
                ..rotateX(_tiltX)
                ..rotateY(_tiltY),
              child: AppHeroSurface(
                radius: 34,
                accentOverride: accent,
                child: SizedBox.expand(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Smooth specular tilt sheen (zero banding)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment(
                                  -1.0 + _tiltY * 2.2,
                                  -1.0 + _tiltX * 2.2,
                                ),
                                end: Alignment(
                                  1.0 + _tiltY * 2.2,
                                  1.0 + _tiltX * 2.2,
                                ),
                                colors: [
                                  Colors.white.withValues(alpha: 0.10),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      CustomPaint(
                        size: Size(220.r, 220.r),
                        painter: _StageOrbitPainter(
                          phase: phase,
                          primaryColor: hero.orbitPrimary,
                          secondaryColor: hero.orbitSecondary,
                        ),
                      ),
                      if (!largeText)
                        for (var i = 0; i < widget.garnishes.length; i++)
                          _buildOrbitingGarnish(
                            widget.garnishes[i],
                            phase,
                            i,
                            hero,
                          ),
                      Transform.translate(
                        offset: Offset(
                          -_tiltY * 18,
                          floatValue * 4.5 + _tiltX * 14,
                        ),
                        child: Transform.scale(
                          scaleX: scaleX,
                          scaleY: scaleY,
                          child: Container(
                            width: 112.r,
                            height: 112.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: hero.medallionGradient,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.16),
                                  blurRadius: 20.r,
                                  offset: Offset(0, 8.h),
                                ),
                              ],
                            ),
                            child: Center(
                              child: widget.icon != null
                                  ? Icon(
                                      widget.icon,
                                      size: 54.r,
                                      color: hero.onMedallion,
                                    )
                                  : (widget.assetName.endsWith('.svg')
                                        ? SvgPicture.asset(
                                            widget.assetName,
                                            height: 52.r,
                                            width: 52.r,
                                            fit: BoxFit.contain,
                                            colorFilter: ColorFilter.mode(
                                              hero.onMedallion,
                                              BlendMode.srcIn,
                                            ),
                                          )
                                        : Image.asset(
                                            widget.assetName,
                                            height: 52.r,
                                            width: 52.r,
                                            fit: BoxFit.contain,
                                          )),
                            ),
                          ),
                        ),
                      ),
                      if (widget.badgeText != null)
                        Positioned(
                          top: 16.h,
                          left: 16.w,
                          right: 16.w,
                          child: Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 5.h,
                              ),
                              decoration: BoxDecoration(
                                color: hero.chipBg,
                                borderRadius: BorderRadius.circular(18).r,
                                border: Border.all(color: hero.chipBorder),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (widget.badgeIcon != null) ...[
                                    Icon(
                                      widget.badgeIcon,
                                      size: 13.r,
                                      color: hero.chipFg,
                                    ),
                                    5.horizontalSpace,
                                  ],
                                  Flexible(
                                    child: AppText(
                                      widget.badgeText!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.labelSmall(context)
                                          .copyWith(
                                            color: hero.chipFg,
                                            fontSize: 9.5.sp,
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: 0.85,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (widget.chipText != null && !largeText)
                        Positioned(
                          bottom: 16.h,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 5.h,
                            ),
                            decoration: BoxDecoration(
                              color: hero.chipBg,
                              borderRadius: BorderRadius.circular(16).r,
                              border: Border.all(color: hero.chipBorder),
                            ),
                            child: AppText(
                              widget.chipText!,
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: hero.onHero,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          if (largeText) stage else Expanded(child: stage),
          22.verticalSpace,
          AppText(
            widget.title,
            style: AppTextStyles.headlineLarge(
              context,
            ).copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.6),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          10.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: AppText(
              widget.description,
              style: AppTextStyles.bodyMedium(
                context,
              ).copyWith(color: colors.onSurfaceVariant, height: 1.45),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrbitingGarnish(
    FloatingGarnishData garnish,
    double phase,
    int index,
    AppHeroPalette hero,
  ) {
    final mult = 1.0 + (index % 3) * 0.35;
    final yOffset = math.sin(phase * 2.5 + index * 1.6) * 6.5 * mult;

    return Positioned(
      top: garnish.top != null ? garnish.top! + yOffset : null,
      bottom: garnish.bottom != null ? garnish.bottom! - yOffset : null,
      left: garnish.left != null ? garnish.left! + (_tiltY * 18 * mult) : null,
      right: garnish.right != null
          ? garnish.right! - (_tiltY * 18 * mult)
          : null,
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: hero.isDark
              ? const Color(0xFF232330)
              : Colors.white.withValues(alpha: 0.94),
          shape: BoxShape.circle,
          border: Border.all(
            color: hero.isDark
                ? garnish.color.withValues(alpha: 0.45)
                : Colors.white,
            width: 1.1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: hero.isDark ? 0.28 : 0.10),
              blurRadius: 10.r,
              offset: Offset(0, 3.h),
            ),
          ],
        ),
        child: Icon(garnish.icon, size: 16.r, color: garnish.color),
      ),
    );
  }
}

class _StageOrbitPainter extends CustomPainter {
  const _StageOrbitPainter({
    required this.phase,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final double phase;
  final Color primaryColor;
  final Color secondaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerR = size.width * 0.47;
    final innerR = size.width * 0.37;

    final outerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..color = primaryColor;
    const outerSegs = 16;
    const outerStep = (math.pi * 2) / outerSegs;
    for (var i = 0; i < outerSegs; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerR),
        phase + i * outerStep,
        outerStep * 0.45,
        false,
        outerPaint,
      );
    }

    final innerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..color = secondaryColor;
    const innerSegs = 12;
    const innerStep = (math.pi * 2) / innerSegs;
    for (var i = 0; i < innerSegs; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: innerR),
        -phase * 1.4 + i * innerStep,
        innerStep * 0.42,
        false,
        innerPaint,
      );
    }

    final bead = Offset(
      center.dx + math.cos(phase) * outerR,
      center.dy + math.sin(phase) * outerR,
    );
    canvas.drawCircle(
      bead,
      4.0,
      Paint()..color = primaryColor.withValues(alpha: 0.96),
    );
  }

  @override
  bool shouldRepaint(covariant _StageOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor;
}

class FloatingGarnishData {
  final IconData icon;
  final Color color;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;

  const FloatingGarnishData({
    required this.icon,
    required this.color,
    this.top,
    this.bottom,
    this.left,
    this.right,
  });
}
