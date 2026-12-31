import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordHeaderSection extends StatelessWidget {
  const ForgotPasswordHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final canPop = Navigator.of(context).canPop();

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 18),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (canPop)
                  SizedBox(
                    width: 40.r,
                    height: 40.r,
                    child: const CustomBackButton(),
                  )
                else
                  const SizedBox.shrink(),
                const Spacer(),
                const _BiteWordmarkBadge(),
              ],
            ),
            16.verticalSpace,
            HomeHeroEntrance(
              delayFraction: 0.0,
              offsetY: 16,
              child: _RecoveryHeroCard(
                title: t.forgotPassword,
                subtitle: t.pleaseEnterYourEmailAddressToReceiveAPasswordReset,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BiteWordmarkBadge extends StatelessWidget {
  const _BiteWordmarkBadge();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1A1A24) : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18).r,
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: dark ? 0.32 : 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.22 : 0.04),
            blurRadius: 10.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7.r,
            height: 7.r,
            decoration: BoxDecoration(
              color: dark
                  ? Color.lerp(colors.primary, Colors.white, 0.42)
                  : colors.primary,
              shape: BoxShape.circle,
            ),
          ),
          6.horizontalSpace,
          AppText(
            'BITE',
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecoveryHeroCard extends StatefulWidget {
  const _RecoveryHeroCard({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  State<_RecoveryHeroCard> createState() => _RecoveryHeroCardState();
}

class _RecoveryHeroCardState extends State<_RecoveryHeroCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbit;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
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
    final hero = AppHeroPalette.of(context);
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final compact = textScale > 1.45 || MediaQuery.sizeOf(context).width < 340;

    final badge = _RecoveryStatusPill(controller: _orbit);
    final orb = _RecoveryOrbitOrb(controller: _orbit);

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        badge,
        12.verticalSpace,
        AppText(
          widget.title,
          style: AppTextStyles.headlineLarge(context).copyWith(
            color: hero.onHero,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.7,
            height: 1.08,
          ),
        ),
        8.verticalSpace,
        AppText(
          widget.subtitle,
          style: AppTextStyles.bodyMedium(
            context,
          ).copyWith(color: hero.onHeroMuted, height: 1.38),
        ),
      ],
    );

    return AppHeroSurface(
      radius: 28,
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [copy, 14.verticalSpace, orb],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: copy),
                  12.horizontalSpace,
                  orb,
                ],
              ),
      ),
    );
  }
}

class _RecoveryStatusPill extends StatelessWidget {
  const _RecoveryStatusPill({required this.controller});
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: hero.chipBg,
        borderRadius: BorderRadius.circular(14).r,
        border: Border.all(color: hero.chipBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              final pulse =
                  0.65 + 0.35 * math.sin(controller.value * math.pi * 6);
              return Opacity(
                opacity: pulse.clamp(0.45, 1.0),
                child: Container(
                  width: 6.r,
                  height: 6.r,
                  decoration: BoxDecoration(
                    color: hero.dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),
          6.horizontalSpace,
          Flexible(
            child: AppText(
              'RECOVERY',
              style: AppTextStyles.labelSmall(context).copyWith(
                color: hero.chipFg,
                fontSize: 9.5.sp,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.85,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecoveryOrbitOrb extends StatelessWidget {
  const _RecoveryOrbitOrb({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    final size = 84.r;
    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final phase = controller.value * math.pi * 2;
          return Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(size, size),
                painter: _RecoveryOrbitPainter(
                  phase: phase,
                  color: hero.orbitPrimary,
                  secondaryColor: hero.orbitSecondary,
                ),
              ),
              Transform.translate(
                offset: Offset(0, math.sin(phase * 2) * 2.5),
                child: Transform.rotate(
                  angle: -math.sin(phase * 2) * 0.12,
                  child: child,
                ),
              ),
            ],
          );
        },
        child: Container(
          width: 48.r,
          height: 48.r,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: hero.medallionGradient,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.14),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(
            Icons.lock_reset_rounded,
            size: 25.r,
            color: hero.onMedallion,
          ),
        ),
      ),
    );
  }
}

class _RecoveryOrbitPainter extends CustomPainter {
  const _RecoveryOrbitPainter({
    required this.phase,
    required this.color,
    required this.secondaryColor,
  });

  final double phase;
  final Color color;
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
      ..color = color;
    const outerSegs = 12;
    const outerStep = (math.pi * 2) / outerSegs;
    for (var i = 0; i < outerSegs; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerR),
        phase + i * outerStep,
        outerStep * 0.46,
        false,
        outerPaint,
      );
    }

    final innerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..color = secondaryColor;
    const innerSegs = 8;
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
      3.2,
      Paint()..color = color.withValues(alpha: 0.96),
    );
  }

  @override
  bool shouldRepaint(covariant _RecoveryOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.color != color ||
      oldDelegate.secondaryColor != secondaryColor;
}
