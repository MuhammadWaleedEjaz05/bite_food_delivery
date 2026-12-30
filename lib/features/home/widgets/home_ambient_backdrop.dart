import 'dart:math' as math;
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'home_motion.dart';

/// Atmospheric slowly drifting gradient mesh painted behind the top of Home.
/// Fades and parallax-shifts smoothly as the user scrolls down.
class HomeAmbientBackdrop extends StatefulWidget {
  const HomeAmbientBackdrop({
    super.key,
    required this.scrollOffset,
    this.accentColor,
  });

  final ValueListenable<double> scrollOffset;
  final Color? accentColor;

  @override
  State<HomeAmbientBackdrop> createState() => _HomeAmbientBackdropState();
}

class _HomeAmbientBackdropState extends State<HomeAmbientBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbitController;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 11),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _orbitController.repeat();
    } else if (!run && _running) {
      _running = false;
      _orbitController
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final primary = widget.accentColor ?? context.appColors.primary;
    final secondary = dark ? const Color(0xFFFF9800) : const Color(0xFFFFB74D);

    return IgnorePointer(
      child: RepaintBoundary(
        child: ValueListenableBuilder<double>(
          valueListenable: widget.scrollOffset,
          builder: (context, offset, _) {
            final fade = (1.0 - (offset / 320.0)).clamp(0.0, 1.0);
            if (fade <= 0.01) return const SizedBox.shrink();
            return Opacity(
              opacity: fade,
              child: Transform.translate(
                offset: Offset(0, -offset * 0.25),
                child: SizedBox(
                  height: 360,
                  width: double.infinity,
                  child: AnimatedBuilder(
                    animation: _orbitController,
                    builder: (context, _) => CustomPaint(
                      painter: _AmbientMeshPainter(
                        phase: _orbitController.value * math.pi * 2,
                        primary: primary,
                        secondary: secondary,
                        dark: dark,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AmbientMeshPainter extends CustomPainter {
  const _AmbientMeshPainter({
    required this.phase,
    required this.primary,
    required this.secondary,
    required this.dark,
  });

  final double phase;
  final Color primary;
  final Color secondary;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final orb1Center = Offset(
      size.width * 0.82 + math.sin(phase) * 26,
      size.height * 0.16 + math.cos(phase * 0.9) * 18,
    );
    final orb2Center = Offset(
      size.width * 0.14 + math.cos(phase * 0.8) * 22,
      size.height * 0.42 + math.sin(phase * 1.1) * 20,
    );
    final orb1Radius = size.width * 0.62;
    final orb2Radius = size.width * 0.52;

    final paint1 = Paint()
      ..shader = RadialGradient(
        colors: [
          primary.withValues(alpha: dark ? 0.22 : 0.13),
          primary.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: orb1Center, radius: orb1Radius));

    final paint2 = Paint()
      ..shader = RadialGradient(
        colors: [
          secondary.withValues(alpha: dark ? 0.14 : 0.11),
          secondary.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: orb2Center, radius: orb2Radius));

    canvas.drawCircle(orb1Center, orb1Radius, paint1);
    canvas.drawCircle(orb2Center, orb2Radius, paint2);
  }

  @override
  bool shouldRepaint(covariant _AmbientMeshPainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.primary != primary ||
      oldDelegate.dark != dark;
}
