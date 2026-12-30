import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'home_motion.dart';

class HomeIntro extends StatefulWidget {
  const HomeIntro({
    super.key,
    required this.headline,
    required this.subtitle,
    this.openCount,
  });

  final String headline;
  final String subtitle;
  final int? openCount;

  @override
  State<HomeIntro> createState() => _HomeIntroState();
}

class _HomeIntroState extends State<HomeIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _radarController;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _radarController = AnimationController(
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
      _radarController.repeat();
    } else if (!run && _running) {
      _running = false;
      _radarController
        ..stop()
        ..value = 0.28;
    }
  }

  @override
  void dispose() {
    _radarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final count = widget.openCount;
    final statusLabel = count != null && count > 0
        ? (count == 1 ? '1 KITCHEN OPEN' : '$count KITCHENS OPEN')
        : 'LIVE LOCAL MENU';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeHeroEntrance(
          delayFraction: 0.0,
          offsetY: 14,
          child: Container(
            constraints: BoxConstraints(maxWidth: 0.85.sw),
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h).r,
            decoration: BoxDecoration(
              color: context.appColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(20).r,
              border: Border.all(
                color: dark
                    ? Colors.white.withValues(alpha: 0.1)
                    : context.appColors.outlineVariant.withValues(alpha: 0.55),
                width: 1.r,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: dark ? 0.24 : 0.04),
                  blurRadius: 10.r,
                  offset: Offset(0, 3.h),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 14.r,
                  height: 14.r,
                  child: AnimatedBuilder(
                    animation: _radarController,
                    builder: (context, _) {
                      final p1 = _radarController.value;
                      final p2 = (p1 + 0.5) % 1.0;
                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          _RadarRing(progress: p1),
                          _RadarRing(progress: p2),
                          Container(
                            width: 6.5.r,
                            height: 6.5.r,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF00C853),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                7.horizontalSpace,
                Flexible(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: AppText(
                      statusLabel,
                      key: ValueKey(statusLabel),
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: context.appColors.onSurface,
                        fontWeight: FontWeight.w800,
                        fontSize: 9.5.sp,
                        letterSpacing: 0.85,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        10.verticalSpace,
        HomeHeroEntrance(
          delayFraction: 0.08,
          offsetY: 18,
          child: AppText(
            widget.headline,
            style: AppTextStyles.headlineLarge(context).copyWith(
              fontWeight: FontWeight.w900,
              fontSize: 27.sp,
              height: 1.08,
              letterSpacing: -0.75,
            ),
          ),
        ),
        5.verticalSpace,
        HomeHeroEntrance(
          delayFraction: 0.14,
          offsetY: 14,
          child: AppText(
            widget.subtitle,
            style: AppTextStyles.bodyMedium(context).copyWith(
              color: context.appColors.onSurfaceVariant,
              fontSize: 13.sp,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _RadarRing extends StatelessWidget {
  const _RadarRing({required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) {
    final size = 6.r + 12.r * progress;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(
            0xFF00C853,
          ).withValues(alpha: ((1.0 - progress) * 0.65).clamp(0.0, 0.7)),
          width: 1.2,
        ),
      ),
    );
  }
}
