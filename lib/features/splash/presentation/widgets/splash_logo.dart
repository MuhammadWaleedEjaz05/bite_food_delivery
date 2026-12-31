import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class SplashLogo extends StatelessWidget {
  final double entranceProgress;
  final double ambientPhase;

  const SplashLogo({
    super.key,
    required this.entranceProgress,
    required this.ambientPhase,
  });

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    final phase = ambientPhase * math.pi * 2;

    final pop = Curves.easeOutBack.transform(entranceProgress.clamp(0.0, 1.0));
    final wordmarkT = Curves.easeOutCubic.transform(
      ((entranceProgress - 0.18) / 0.62).clamp(0.0, 1.0),
    );
    final taglineT = Curves.easeOutCubic.transform(
      ((entranceProgress - 0.38) / 0.62).clamp(0.0, 1.0),
    );
    final floatY = math.sin(phase * 2) * 4.0;
    final orbitSize = 188.r;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Opacity(
            opacity: entranceProgress.clamp(0.0, 1.0),
            child: Transform.scale(
              scale: 0.72 + 0.28 * pop,
              child: SizedBox(
                width: orbitSize,
                height: orbitSize,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(orbitSize, orbitSize),
                      painter: _SplashOrbitPainter(
                        phase: phase,
                        primaryColor: hero.orbitPrimary,
                        secondaryColor: hero.orbitSecondary,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, floatY),
                      child: HomeShimmerSweep(
                        radius: 64,
                        intensity: 0.36,
                        child: Container(
                          width: 108.r,
                          height: 108.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: hero.medallionGradient,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.18),
                                blurRadius: 24.r,
                                offset: Offset(0, 8.h),
                              ),
                            ],
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/svgs/logo.svg',
                              height: 56.r,
                              width: 56.r,
                              colorFilter: ColorFilter.mode(
                                hero.onMedallion,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          22.verticalSpace,
          Opacity(
            opacity: wordmarkT,
            child: Transform.translate(
              offset: Offset(0, 14 * (1.0 - wordmarkT)),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText(
                      'BITE',
                      style: AppTextStyles.headlineLarge(context).copyWith(
                        color: hero.onHero,
                        fontWeight: FontWeight.w900,
                        fontSize: 42.sp,
                        letterSpacing: 10.0,
                        height: 1.0,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 4.h),
                      child: Container(
                        width: 10.r,
                        height: 10.r,
                        decoration: BoxDecoration(
                          color: hero.dotColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          12.verticalSpace,
          Opacity(
            opacity: taglineT,
            child: Transform.translate(
              offset: Offset(0, 10 * (1.0 - taglineT)),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: hero.chipBg,
                  borderRadius: BorderRadius.circular(20).r,
                  border: Border.all(color: hero.chipBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.restaurant_rounded,
                      size: 13.r,
                      color: hero.chipFg,
                    ),
                    6.horizontalSpace,
                    Flexible(
                      child: AppText(
                        'LOCAL FAVORITES • DELIVERED',
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: hero.chipFg,
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.4,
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
        ],
      ),
    );
  }
}

class _SplashOrbitPainter extends CustomPainter {
  const _SplashOrbitPainter({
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
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..color = primaryColor;
    const outerSegs = 16;
    const outerStep = (math.pi * 2) / outerSegs;
    for (var i = 0; i < outerSegs; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerR),
        phase + i * outerStep,
        outerStep * 0.44,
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
        innerStep * 0.40,
        false,
        innerPaint,
      );
    }

    final limeBead = Offset(
      center.dx + math.cos(phase) * outerR,
      center.dy + math.sin(phase) * outerR,
    );
    canvas.drawCircle(
      limeBead,
      4.0,
      Paint()..color = primaryColor.withValues(alpha: 0.96),
    );

    final coralAngle = -phase * 1.4 + math.pi;
    final coralBead = Offset(
      center.dx + math.cos(coralAngle) * innerR,
      center.dy + math.sin(coralAngle) * innerR,
    );
    canvas.drawCircle(
      coralBead,
      3.0,
      Paint()..color = secondaryColor.withValues(alpha: 0.92),
    );
  }

  @override
  bool shouldRepaint(covariant _SplashOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor;
}
