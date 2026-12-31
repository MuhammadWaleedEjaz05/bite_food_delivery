import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/services/phone_call/phone_call_cubit.dart';
import 'package:bite_food_delivery/features/faq/presentation/widgets/support_channel_card.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class FaqContactSection extends StatelessWidget {
  const FaqContactSection({super.key});

  static const _supportPhone = '+923186384283';
  static const _supportEmail = 'support@bite.com';

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final callCard = SupportChannelCard(
      icon: Icons.phone_in_talk_rounded,
      accent: const Color(0xFF00A854),
      title: t.call,
      subtitle: _supportPhone,
      onTap: () {
        try {
          context.read<PhoneCallCubit>().makePhoneCall(_supportPhone);
        } catch (_) {}
      },
    );

    final emailCard = SupportChannelCard(
      icon: Icons.email_rounded,
      accent: const Color(0xFF1E88E5),
      title: t.email,
      subtitle: _supportEmail,
      onTap: () {
        Clipboard.setData(const ClipboardData(text: _supportEmail));
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(content: Text('Support email copied')));
      },
    );

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 20),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            const HomeHeroEntrance(
              delayFraction: 0.0,
              offsetY: 16,
              child: _SupportHeroBanner(),
            ),
            14.verticalSpace,
            HomeHeroEntrance(
              delayFraction: 0.10,
              offsetY: 16,
              child: largeText
                  ? Column(children: [callCard, 12.verticalSpace, emailCard])
                  : Row(
                      children: [
                        Expanded(child: callCard),
                        12.horizontalSpace,
                        Expanded(child: emailCard),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportHeroBanner extends StatefulWidget {
  const _SupportHeroBanner();

  @override
  State<_SupportHeroBanner> createState() => _SupportHeroBannerState();
}

class _SupportHeroBannerState extends State<_SupportHeroBanner>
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
    final hero = AppHeroPalette.of(
      context,
      accentOverride: const Color(0xFF1E88E5),
    );

    return AppHeroSurface(
      radius: 26,
      accentOverride: const Color(0xFF1E88E5),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Row(
          children: [
            SizedBox(
              width: 62.r,
              height: 62.r,
              child: AnimatedBuilder(
                animation: _orbit,
                builder: (context, child) => Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(62.r, 62.r),
                      painter: _SupportOrbitPainter(
                        phase: _orbit.value * math.pi * 2,
                        color: hero.orbitPrimary,
                      ),
                    ),
                    child!,
                  ],
                ),
                child: Container(
                  width: 42.r,
                  height: 42.r,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: hero.medallionGradient,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.support_agent_rounded,
                    size: 22.r,
                    color: hero.onMedallion,
                  ),
                ),
              ),
            ),
            14.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ).r,
                    decoration: BoxDecoration(
                      color: hero.chipBg,
                      borderRadius: BorderRadius.circular(12).r,
                      border: Border.all(color: hero.chipBorder),
                    ),
                    child: AppText(
                      'HERE TO HELP',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: hero.chipFg,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.85,
                      ),
                    ),
                  ),
                  6.verticalSpace,
                  AppText(
                    'Need quick answers?',
                    style: AppTextStyles.titleLarge(
                      context,
                    ).copyWith(color: hero.onHero, fontWeight: FontWeight.w900),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  2.verticalSpace,
                  AppText(
                    'Reach our team directly or filter common questions below.',
                    style: AppTextStyles.bodySmall(
                      context,
                    ).copyWith(color: hero.onHeroMuted, height: 1.35),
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

class _SupportOrbitPainter extends CustomPainter {
  const _SupportOrbitPainter({required this.phase, required this.color});
  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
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
        step * 0.46,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SupportOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
