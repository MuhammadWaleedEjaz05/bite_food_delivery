import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OrdersGuestCard extends StatefulWidget {
  const OrdersGuestCard({super.key});

  @override
  State<OrdersGuestCard> createState() => _OrdersGuestCardState();
}

class _OrdersGuestCardState extends State<OrdersGuestCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbit;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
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
    final t = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.30 : 0.05),
            blurRadius: 18.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 112.r,
            height: 112.r,
            child: AnimatedBuilder(
              animation: _orbit,
              builder: (context, child) {
                final angle = _orbit.value * math.pi * 2;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(112.r, 112.r),
                      painter: _GuestOrbitPainter(
                        phase: angle,
                        color: colors.primary.withValues(
                          alpha: dark ? 0.42 : 0.30,
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, math.sin(angle) * 4.0),
                      child: child,
                    ),
                  ],
                );
              },
              child: Container(
                width: 72.r,
                height: 72.r,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colors.primary.withValues(alpha: 0.22),
                      colors.primary.withValues(alpha: 0.06),
                    ],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.primary.withValues(alpha: 0.28),
                    width: 1.6.r,
                  ),
                ),
                child: Icon(
                  Icons.delivery_dining_rounded,
                  size: 36.r,
                  color: colors.primary,
                ),
              ),
            ),
          ),
          16.verticalSpace,
          AppText(
            'Track Your Orders Live',
            style: AppTextStyles.titleLarge(
              context,
            ).copyWith(fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          8.verticalSpace,
          AppText(
            t.pleaseSignInToContinue,
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: colors.onSurfaceVariant, height: 1.4),
            textAlign: TextAlign.center,
          ),
          22.verticalSpace,
          HomeShimmerSweep(
            radius: 26,
            intensity: 0.28,
            child: AppPrimaryButton(
              label: t.login,
              borderRadius: 26,
              onTap: () => AppNavigation.push(context, '/login_screen'),
            ),
          ),
          12.verticalSpace,
          AppBouncingTap(
            onTap: () => AppNavigation.push(context, '/all_restaurants_screen'),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 13.h).r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(24).r,
              ),
              child: AppText(
                t.browseRestaurants,
                style: AppTextStyles.labelLarge(
                  context,
                ).copyWith(color: colors.primary, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          22.verticalSpace,
          const Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              _FeaturePill(icon: Icons.radar_rounded, label: 'Live Status'),
              _FeaturePill(icon: Icons.replay_rounded, label: '1-Tap Reorder'),
              _FeaturePill(
                icon: Icons.receipt_long_rounded,
                label: 'Past Receipts',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  const _FeaturePill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h).r,
    decoration: BoxDecoration(
      color: context.appColors.primary.withValues(alpha: 0.09),
      borderRadius: BorderRadius.circular(14).r,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.r, color: context.appColors.primary),
        5.horizontalSpace,
        AppText(
          label,
          style: AppTextStyles.labelSmall(context).copyWith(
            color: context.appColors.primary,
            fontWeight: FontWeight.w800,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}

class _GuestOrbitPainter extends CustomPainter {
  const _GuestOrbitPainter({required this.phase, required this.color});
  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..color = color;
    const segments = 14;
    const step = (math.pi * 2) / segments;
    for (var i = 0; i < segments; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        phase + i * step,
        step * 0.46,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GuestOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
