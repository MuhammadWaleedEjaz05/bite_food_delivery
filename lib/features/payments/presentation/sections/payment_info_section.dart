import 'dart:math' as math;
import 'package:bite_food_delivery/app/constants/fa_keys.dart';
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PaymentInfoSection extends StatefulWidget {
  const PaymentInfoSection({super.key});

  @override
  State<PaymentInfoSection> createState() => _PaymentInfoSectionState();
}

class _PaymentInfoSectionState extends State<PaymentInfoSection> {
  int _previewIndex = 0;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cardReady =
        FaKeys.stripePublishableKey.isNotEmpty && FaKeys.stripeSecretKey.isNotEmpty;

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 24),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          // Interactive 3D Holographic Virtual Pass
          HomeHeroEntrance(
            delayFraction: 0.0,
            offsetY: 16,
            child: _InteractivePaymentPass(isCardSelected: _previewIndex == 1),
          ),
          22.verticalSpace,

          Padding(
            padding: EdgeInsetsDirectional.only(start: 6.w, bottom: 10.h),
            child: AppText(
              'AVAILABLE AT CHECKOUT',
              style: AppTextStyles.labelSmall(context).copyWith(
                color: colors.onSurfaceVariant,
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
              ),
            ),
          ),

          HomeHeroEntrance(
            delayFraction: 0.10,
            offsetY: 16,
            child: _PaymentMethodOptionCard(
              icon: Icons.payments_rounded,
              accent: const Color(0xFF00A854),
              title: 'Cash on Delivery',
              subtitle: 'Pay your rider when your order arrives.',
              badgeText: 'Available',
              selected: _previewIndex == 0,
              onTap: () => setState(() => _previewIndex = 0),
            ),
          ),
          12.verticalSpace,
          HomeHeroEntrance(
            delayFraction: 0.16,
            offsetY: 16,
            child: _PaymentMethodOptionCard(
              icon: Icons.credit_card_rounded,
              accent: const Color(0xFF5B5CE6),
              title: 'Credit / Debit Card',
              subtitle:
                  'Complete card payment in the Stripe sheet at checkout.',
              badgeText: cardReady ? 'Stripe Ready' : 'At Checkout',
              selected: _previewIndex == 1,
              onTap: () => setState(() => _previewIndex = 1),
            ),
          ),
          18.verticalSpace,

          // Honest security & storage notice
          HomeHeroEntrance(
            delayFraction: 0.22,
            offsetY: 16,
            child: Container(
              padding: EdgeInsets.all(15.r),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(22).r,
                border: Border.all(
                  color: const Color(
                    0xFF00A854,
                  ).withValues(alpha: dark ? 0.28 : 0.22),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      color: const Color(
                        0xFF00A854,
                      ).withValues(alpha: dark ? 0.20 : 0.12),
                      borderRadius: BorderRadius.circular(13).r,
                    ),
                    child: Icon(
                      Icons.shield_outlined,
                      size: 20.r,
                      color: const Color(0xFF00A854),
                    ),
                  ),
                  12.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          'NO CARD STORED LOCALLY',
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: const Color(0xFF00A854),
                            fontSize: 9.5.sp,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.75,
                          ),
                        ),
                        4.verticalSpace,
                        AppText(
                          t.paymentAtCheckout,
                          style: AppTextStyles.bodySmall(context).copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          16.verticalSpace,

          // 3-Step Checkout Flow Guide
          HomeHeroEntrance(
            delayFraction: 0.28,
            offsetY: 16,
            child: Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(24).r,
                border: Border.all(
                  color: dark
                      ? Colors.white.withValues(alpha: 0.08)
                      : colors.outlineVariant.withValues(alpha: 0.5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    'HOW PAYMENT WORKS',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: colors.onSurfaceVariant,
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                  12.verticalSpace,
                  const _FlowStepRow(
                    step: '1',
                    text:
                        'Add dishes to your cart and select a drop-off address',
                  ),
                  10.verticalSpace,
                  const _FlowStepRow(
                    step: '2',
                    text: 'Review the confirmed subtotal and delivery fee',
                  ),
                  10.verticalSpace,
                  const _FlowStepRow(
                    step: '3',
                    text: 'Pay cash on delivery or complete card checkout',
                  ),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _InteractivePaymentPass extends StatefulWidget {
  const _InteractivePaymentPass({required this.isCardSelected});
  final bool isCardSelected;

  @override
  State<_InteractivePaymentPass> createState() =>
      _InteractivePaymentPassState();
}

class _InteractivePaymentPassState extends State<_InteractivePaymentPass>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sheen;
  bool _running = false;
  Offset _tilt = Offset.zero;

  @override
  void initState() {
    super.initState();
    _sheen = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _sheen.repeat();
    } else if (!run && _running) {
      _running = false;
      _sheen
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _sheen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(
      context,
      accentOverride: widget.isCardSelected ? const Color(0xFF5B5CE6) : null,
    );

    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _tilt = Offset(
            (_tilt.dx + details.delta.dx * 0.004).clamp(-0.18, 0.18),
            (_tilt.dy + details.delta.dy * 0.004).clamp(-0.14, 0.14),
          );
        });
      },
      onPanEnd: (_) => setState(() => _tilt = Offset.zero),
      onPanCancel: () => setState(() => _tilt = Offset.zero),
      child: AnimatedBuilder(
        animation: _sheen,
        builder: (context, child) {
          final wave = _sheen.value * math.pi * 2;
          final autoRx = _running ? math.sin(wave) * 0.025 : 0.0;
          final autoRy = _running ? math.cos(wave) * 0.035 : 0.0;
          final matrix = Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateX(_tilt.dy + autoRx)
            ..rotateY(-_tilt.dx + autoRy);
          return Transform(
            alignment: Alignment.center,
            transform: matrix,
            child: child,
          );
        },
        child: AppHeroSurface(
          radius: 28,
          accentOverride: widget.isCardSelected
              ? const Color(0xFF5B5CE6)
              : null,
          child: Stack(
            children: [
              Positioned.fill(
                child: IgnorePointer(
                  child: AnimatedBuilder(
                    animation: _sheen,
                    builder: (context, _) {
                      final x = -1.5 + _sheen.value * 3.0;
                      return DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment(x - 0.6, -1.0),
                            end: Alignment(x + 0.6, 1.0),
                            colors: [
                              Colors.white.withValues(alpha: 0.0),
                              Colors.white.withValues(alpha: 0.09),
                              Colors.white.withValues(alpha: 0.0),
                            ],
                            stops: const [0.25, 0.5, 0.75],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(22.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.fastfood_rounded,
                                size: 18.r,
                                color: hero.chipFg,
                              ),
                              7.horizontalSpace,
                              Flexible(
                                child: AppText(
                                  'BITE PAY',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.labelLarge(context)
                                      .copyWith(
                                        color: hero.onHero,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 1.2,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        8.horizontalSpace,
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 4.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: hero.chipBg,
                            borderRadius: BorderRadius.circular(12).r,
                            border: Border.all(color: hero.chipBorder),
                          ),
                          child: AppText(
                            widget.isCardSelected ? 'CARD' : 'CASH',
                            style: AppTextStyles.labelSmall(context).copyWith(
                              color: hero.chipFg,
                              fontSize: 9.5.sp,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                      ],
                    ),
                    24.verticalSpace,
                    Row(
                      children: [
                        SizedBox(
                          width: 40.r,
                          height: 28.r,
                          child: CustomPaint(
                            painter: _CardChipPainter(
                              accent: hero.medallionGradient.first,
                              lineColor: hero.onMedallion.withValues(
                                alpha: 0.45,
                              ),
                            ),
                          ),
                        ),
                        10.horizontalSpace,
                        Transform.rotate(
                          angle: math.pi / 2,
                          child: Icon(
                            Icons.wifi_rounded,
                            size: 20.r,
                            color: hero.onHeroMuted,
                          ),
                        ),
                      ],
                    ),
                    20.verticalSpace,
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: AppText(
                        widget.isCardSelected
                            ? 'Pay securely with card'
                            : 'Cash on delivery ready',
                        key: ValueKey(widget.isCardSelected),
                        style: AppTextStyles.titleLarge(context).copyWith(
                          color: hero.onHero,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    4.verticalSpace,
                    AppText(
                      widget.isCardSelected
                          ? 'Entered only inside Stripe Payment Sheet at checkout'
                          : 'Chosen when reviewing your final total at checkout',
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
      ),
    );
  }
}

class _CardChipPainter extends CustomPainter {
  const _CardChipPainter({required this.accent, required this.lineColor});
  final Color accent;
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(6),
    );
    canvas.drawRRect(rrect, Paint()..color = accent.withValues(alpha: 0.90));
    final line = Paint()
      ..color = lineColor
      ..strokeWidth = 1.2;
    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width, size.height * 0.5),
      line,
    );
    canvas.drawLine(
      Offset(size.width * 0.34, 0),
      Offset(size.width * 0.34, size.height),
      line,
    );
    canvas.drawLine(
      Offset(size.width * 0.66, 0),
      Offset(size.width * 0.66, size.height),
      line,
    );
  }

  @override
  bool shouldRepaint(covariant _CardChipPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.lineColor != lineColor;
}

class _PaymentMethodOptionCard extends StatelessWidget {
  const _PaymentMethodOptionCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String subtitle;
  final String badgeText;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.98,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: selected
                ? accent
                : dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.55),
            width: selected ? 1.8 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? accent.withValues(alpha: dark ? 0.18 : 0.10)
                  : Colors.black.withValues(alpha: dark ? 0.25 : 0.04),
              blurRadius: selected ? 18.r : 14.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: dark ? 0.22 : 0.12),
                borderRadius: BorderRadius.circular(14).r,
              ),
              child: Icon(icon, size: 22.r, color: accent),
            ),
            12.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 4.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      AppText(
                        title,
                        style: AppTextStyles.titleMedium(
                          context,
                        ).copyWith(fontWeight: FontWeight.w900),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7.w,
                          vertical: 2.5.h,
                        ).r,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: dark ? 0.22 : 0.12),
                          borderRadius: BorderRadius.circular(9).r,
                        ),
                        child: AppText(
                          badgeText,
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: accent,
                            fontSize: 9.5.sp,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  5.verticalSpace,
                  AppText(
                    subtitle,
                    style: AppTextStyles.bodySmall(
                      context,
                    ).copyWith(color: colors.onSurfaceVariant, height: 1.38),
                  ),
                ],
              ),
            ),
            8.horizontalSpace,
            AnimatedScale(
              scale: selected ? 1.0 : 0.85,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              child: Container(
                width: 22.r,
                height: 22.r,
                decoration: BoxDecoration(
                  color: selected ? accent : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? accent
                        : colors.outlineVariant.withValues(alpha: 0.7),
                    width: 1.6,
                  ),
                ),
                child: selected
                    ? Icon(Icons.check_rounded, size: 13.r, color: Colors.white)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlowStepRow extends StatelessWidget {
  const _FlowStepRow({required this.step, required this.text});
  final String step;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22.r,
          height: 22.r,
          decoration: BoxDecoration(
            color: colors.primary.withValues(alpha: dark ? 0.22 : 0.12),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: AppText(
            step,
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colors.primary,
              fontSize: 10.sp,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        10.horizontalSpace,
        Expanded(
          child: AppText(
            text,
            style: AppTextStyles.bodySmall(
              context,
            ).copyWith(color: colors.onSurfaceVariant, height: 1.38),
          ),
        ),
      ],
    );
  }
}
