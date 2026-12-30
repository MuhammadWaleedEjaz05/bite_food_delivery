import 'dart:math' as math;
import 'package:bite_food_delivery/app/theme/app_hero_palette.dart';
import 'package:material_ui/material_ui.dart';

class SplashBackground extends StatelessWidget {
  final double entranceProgress;
  final double ambientPhase;

  const SplashBackground({
    super.key,
    required this.entranceProgress,
    required this.ambientPhase,
  });

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    final phase = ambientPhase * math.pi * 2;

    return RepaintBoundary(
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: hero.gradient),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: hero.sheenGradient),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _SplashShockwaveAndDustPainter(
                  phase: phase,
                  entrance: entranceProgress,
                  primaryColor: hero.orbitPrimary,
                  secondaryColor: hero.orbitSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashShockwaveAndDustPainter extends CustomPainter {
  const _SplashShockwaveAndDustPainter({
    required this.phase,
    required this.entrance,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final double phase;
  final double entrance;
  final Color primaryColor;
  final Color secondaryColor;

  static const _stars = <Offset>[
    Offset(0.12, 0.14),
    Offset(0.84, 0.18),
    Offset(0.22, 0.30),
    Offset(0.90, 0.42),
    Offset(0.08, 0.56),
    Offset(0.78, 0.66),
    Offset(0.26, 0.76),
    Offset(0.62, 0.10),
    Offset(0.46, 0.88),
    Offset(0.88, 0.84),
    Offset(0.16, 0.88),
    Offset(0.36, 0.18),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.46);
    final maxR = size.width * 0.72;

    for (var i = 0; i < 2; i++) {
      final cycle = ((phase / (math.pi * 2)) + i * 0.5) % 1.0;
      final r = 56 + cycle * (maxR - 56);
      final alpha = (1.0 - cycle) * 0.22 * entrance;
      if (alpha > 0.005) {
        canvas.drawCircle(
          center,
          r,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = (i == 0 ? primaryColor : secondaryColor).withValues(
              alpha: alpha,
            ),
        );
      }
    }

    for (var i = 0; i < _stars.length; i++) {
      final s = _stars[i];
      final twinkle = 0.45 + 0.55 * math.sin(phase * 2 + i * 1.3);
      final pos = Offset(
        size.width * s.dx,
        size.height * s.dy + math.sin(phase + i) * 4,
      );
      final radius = (i % 3 == 0 ? 2.4 : 1.5);
      canvas.drawCircle(
        pos,
        radius,
        Paint()
          ..color = (i.isEven ? primaryColor : secondaryColor).withValues(
            alpha: 0.42 * twinkle * entrance,
          ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SplashShockwaveAndDustPainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.entrance != entrance ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor;
}
