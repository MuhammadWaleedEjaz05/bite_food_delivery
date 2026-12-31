import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_network_image.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'dart:math' as math;

class ProfileAvatar extends StatefulWidget {
  final String? photoUrl;
  final String fullName;
  final double radius;
  final VoidCallback? onEditTap;
  final bool showOrbit;
  final bool onDarkSurface;

  const ProfileAvatar({
    super.key,
    this.photoUrl,
    required this.fullName,
    this.radius = 45,
    this.onEditTap,
    this.showOrbit = false,
    this.onDarkSurface = false,
  });

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbit;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = widget.showOrbit && shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _orbit.repeat();
    } else if (!run && _running) {
      _running = false;
      _orbit
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void didUpdateWidget(covariant ProfileAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    final run = widget.showOrbit && shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _orbit.repeat();
    } else if (!run && _running) {
      _running = false;
      _orbit
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final hero = AppHeroPalette.of(context);
    final diameter = widget.radius * 2;
    final initial = widget.fullName.trim().isNotEmpty
        ? widget.fullName.trim().substring(0, 1).toUpperCase()
        : 'U';

    final Widget avatarChild;
    if (widget.photoUrl != null && widget.photoUrl!.trim().isNotEmpty) {
      avatarChild = AppNetworkImage(
        url: widget.photoUrl!,
        width: diameter.r,
        height: diameter.r,
        radius: widget.radius,
      );
    } else {
      avatarChild = Container(
        width: diameter.r,
        height: diameter.r,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: widget.onDarkSurface
                ? hero.medallionGradient
                : [
                    colors.primary.withValues(alpha: 0.22),
                    colors.primary.withValues(alpha: 0.08),
                  ],
          ),
          shape: BoxShape.circle,
          border: Border.all(
            color: widget.onDarkSurface
                ? Colors.white.withValues(alpha: hero.isDark ? 0.24 : 0.60)
                : colors.primary.withValues(alpha: 0.30),
            width: 2,
          ),
        ),
        alignment: Alignment.center,
        padding: EdgeInsets.all((widget.radius * 0.22).r),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: AppText(
            initial,
            style: AppTextStyles.headlineLarge(context).copyWith(
              fontSize: (widget.radius * 0.85).r,
              height: 1.0,
              color: widget.onDarkSurface ? hero.onMedallion : colors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      );
    }

    final core = widget.showOrbit
        ? SizedBox(
            width: (diameter + 16).r,
            height: (diameter + 16).r,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _orbit,
                  builder: (context, _) => CustomPaint(
                    size: Size((diameter + 16).r, (diameter + 16).r),
                    painter: _AvatarOrbitPainter(
                      phase: _orbit.value * math.pi * 2,
                      color: widget.onDarkSurface
                          ? hero.orbitPrimary
                          : colors.primary.withValues(alpha: 0.36),
                    ),
                  ),
                ),
                avatarChild,
              ],
            ),
          )
        : avatarChild;

    if (widget.onEditTap == null) return core;

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        core,
        Positioned(
          right: widget.showOrbit ? 4.r : 0,
          bottom: widget.showOrbit ? 4.r : 0,
          child: AppBouncingTap(
            onTap: widget.onEditTap,
            pressedScale: 0.88,
            child: Container(
              padding: const EdgeInsets.all(6).r,
              decoration: BoxDecoration(
                color: widget.onDarkSurface ? hero.ctaBg : colors.primary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: widget.onDarkSurface ? hero.baseColor : colors.surface,
                  width: 1.8,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.20),
                    blurRadius: 6.r,
                    offset: Offset(0, 2.h),
                  ),
                ],
              ),
              child: Icon(
                Icons.camera_alt_rounded,
                size: 13.r,
                color: widget.onDarkSurface ? hero.ctaFg : colors.onPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AvatarOrbitPainter extends CustomPainter {
  const _AvatarOrbitPainter({required this.phase, required this.color});
  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.48;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..color = color;
    const segments = 12;
    const step = (math.pi * 2) / segments;
    for (var i = 0; i < segments; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        phase + i * step,
        step * 0.48,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AvatarOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
