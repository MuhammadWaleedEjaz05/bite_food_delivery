import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DiscoveryCategoryBanner extends StatefulWidget {
  const DiscoveryCategoryBanner({
    super.key,
    required this.category,
    required this.restaurantCount,
    required this.foodCount,
    required this.clearLabel,
    required this.onClear,
  });

  final String category;
  final int restaurantCount;
  final int foodCount;
  final String clearLabel;
  final VoidCallback onClear;

  @override
  State<DiscoveryCategoryBanner> createState() =>
      _DiscoveryCategoryBannerState();
}

class _DiscoveryCategoryBannerState extends State<DiscoveryCategoryBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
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
    final visual = categoryVisualFor(widget.category);
    final accent = visual.accent;
    final hero = AppHeroPalette.of(context, accentOverride: accent);
    final parts = <String>[
      if (widget.restaurantCount > 0)
        widget.restaurantCount == 1
            ? '1 restaurant'
            : '${widget.restaurantCount} restaurants',
      if (widget.foodCount > 0)
        widget.foodCount == 1 ? '1 dish' : '${widget.foodCount} dishes',
    ];
    final subtitle = parts.isEmpty ? 'Curated picks' : parts.join(' · ');

    return AnimatedSize(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24).r,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.14),
              blurRadius: 18.r,
              offset: Offset(0, 7.h),
            ),
            BoxShadow(
              color: accent.withValues(alpha: 0.18),
              blurRadius: 24.r,
              offset: Offset(0, 8.h),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => CustomPaint(
                  painter: _CategoryBannerPainter(
                    hero: hero,
                    phase: _controller.value * math.pi * 2,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15.r),
              child: Row(
                children: [
                  Container(
                    width: 48.r,
                    height: 48.r,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16).r,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.28),
                        width: 1.r,
                      ),
                    ),
                    child: Icon(visual.icon, color: Colors.white, size: 25.r),
                  ),
                  13.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          widget.category,
                          style: AppTextStyles.titleLarge(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            height: 1.1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        4.verticalSpace,
                        AppText(
                          subtitle,
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: Colors.white.withValues(alpha: 0.88),
                            fontWeight: FontWeight.w600,
                            fontSize: 11.5.sp,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  8.horizontalSpace,
                  AppBouncingTap(
                    onTap: widget.onClear,
                    pressedScale: 0.92,
                    child: HomeShimmerSweep(
                      radius: 18,
                      intensity: 0.3,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 11.w,
                          vertical: 7.h,
                        ).r,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18).r,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.close_rounded,
                              size: 14.r,
                              color: const Color(0xFF141416),
                            ),
                            3.horizontalSpace,
                            AppText(
                              widget.clearLabel,
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: const Color(0xFF141416),
                                fontWeight: FontWeight.w800,
                                fontSize: 11.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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

class _CategoryBannerPainter extends CustomPainter {
  const _CategoryBannerPainter({required this.hero, required this.phase});
  final AppHeroPalette hero;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bg = Paint()..shader = hero.gradient.createShader(rect);
    canvas.drawRect(rect, bg);

    final sheen = Paint()..shader = hero.sheenGradient.createShader(rect);
    canvas.drawRect(rect, sheen);

    final c = Offset(
      size.width * 0.88 + math.sin(phase) * 14,
      size.height * 0.28 + math.cos(phase) * 10,
    );
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white.withValues(alpha: hero.isDark ? 0.14 : 0.22);
    canvas.drawCircle(c, size.height * 0.58, ring);
    canvas.drawCircle(c, size.height * 0.94, ring);
  }

  @override
  bool shouldRepaint(covariant _CategoryBannerPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.hero.primary != hero.primary;
}
