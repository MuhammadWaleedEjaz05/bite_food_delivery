import 'dart:math' as math;
import 'package:bite_food_delivery/app/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/app/theme/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/features/cart/bloc/cart_cubit.dart';
import 'package:bite_food_delivery/features/checkout/bloc/checkout_cubit.dart';
import 'package:bite_food_delivery/features/home/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_confetti_celebration.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutStatusSection extends StatelessWidget {
  const CheckoutStatusSection({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CheckoutCubit>().state;
    final cart = context.watch<CartCubit>().state;
    final t = AppLocalizations.of(context)!;

    return SliverPadding(
      padding: context.contentInsets(bottom: 14),
      sliver: SliverToBoxAdapter(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          switchInCurve: Curves.easeOutCubic,
          child: state.orderId != null
              ? _OrderConfirmedCard(
                  key: const ValueKey('confirmed'),
                  orderId: state.orderId!,
                  title: t.orderPlaced,
                  actionLabel: t.orderHistory,
                  onAction: () =>
                      AppNavigation.push(context, '/order_history_screen'),
                )
              : state.reviewing
              ? const AppLoadingCard(key: ValueKey('reviewing'))
              : _CheckoutNoticeCard(
                  key: ValueKey(
                    '${state.stale}_${state.cardPending}_${state.failed}_${cart is CartLoaded && cart.validForCheckout}',
                  ),
                  title: state.stale
                      ? 'Total updated'
                      : state.cardPending
                      ? 'Card payment pending'
                      : state.failed
                      ? 'Action needed'
                      : cart is! CartLoaded || !cart.validForCheckout
                      ? 'Review cart'
                      : t.paymentMethod,
                  message: state.stale
                      ? t.checkoutChanged
                      : state.cardPending
                      ? t.cardPaymentPending
                      : state.failed
                      ? t.checkoutTryAgain
                      : cart is! CartLoaded || !cart.validForCheckout
                      ? t.cartNeedsReview
                      : t.checkoutCashNote,
                  isWarning:
                      state.stale ||
                      state.cardPending ||
                      state.failed ||
                      cart is! CartLoaded ||
                      !cart.validForCheckout,
                  icon: state.stale || state.failed
                      ? Icons.info_outline_rounded
                      : state.cardPending
                      ? Icons.credit_card_rounded
                      : Icons.payments_outlined,
                ),
        ),
      ),
    );
  }
}

class _CheckoutNoticeCard extends StatelessWidget {
  const _CheckoutNoticeCard({
    super.key,
    required this.title,
    required this.message,
    required this.isWarning,
    required this.icon,
  });

  final String title;
  final String message;
  final bool isWarning;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final accent = isWarning
        ? const Color(0xFFFF8F00)
        : const Color(0xFF00B248);

    return HomeHeroEntrance(
      delayFraction: 0.18,
      offsetY: 16,
      child: Container(
        padding: EdgeInsets.all(15.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(22).r,
          border: Border.all(
            color: accent.withValues(alpha: dark ? 0.30 : 0.22),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.28 : 0.04),
              blurRadius: 14.r,
              offset: Offset(0, 5.h),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: dark ? 0.20 : 0.12),
                borderRadius: BorderRadius.circular(14).r,
              ),
              child: Icon(icon, size: 21.r, color: accent),
            ),
            13.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    title.toUpperCase(),
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: accent,
                      fontSize: 9.5.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.75,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  4.verticalSpace,
                  AppText(
                    message,
                    style: AppTextStyles.bodyMedium(
                      context,
                    ).copyWith(color: colors.onSurface, height: 1.4),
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

class _OrderConfirmedCard extends StatefulWidget {
  const _OrderConfirmedCard({
    super.key,
    required this.orderId,
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String orderId;
  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  State<_OrderConfirmedCard> createState() => _OrderConfirmedCardState();
}

class _OrderConfirmedCardState extends State<_OrderConfirmedCard>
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
    final shortId = widget.orderId.length > 8
        ? widget.orderId.substring(widget.orderId.length - 8).toUpperCase()
        : widget.orderId.toUpperCase();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.r),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF142A1E), Color(0xFF0E1311)],
            ),
            borderRadius: BorderRadius.circular(28).r,
            border: Border.all(
              color: const Color(0xFF00E676).withValues(alpha: 0.35),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00C853).withValues(alpha: 0.24),
                blurRadius: 26.r,
                offset: Offset(0, 10.h),
              ),
            ],
          ),
          child: Column(
            children: [
              SizedBox(
                width: 108.r,
                height: 108.r,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _orbit,
                      builder: (context, _) => CustomPaint(
                        size: Size(108.r, 108.r),
                        painter: _SuccessOrbitPainter(
                          phase: _orbit.value * math.pi * 2,
                        ),
                      ),
                    ),
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.4, end: 1.0),
                      duration: const Duration(milliseconds: 520),
                      curve: Curves.elasticOut,
                      builder: (context, scale, child) =>
                          Transform.scale(scale: scale, child: child),
                      child: Container(
                        width: 68.r,
                        height: 68.r,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF00C853),
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          size: 38.r,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              14.verticalSpace,
              AppText(
                widget.title,
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineMedium(
                  context,
                ).copyWith(color: Colors.white, fontWeight: FontWeight.w900),
              ),
              8.verticalSpace,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 4.h,
                ).r,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12).r,
                ),
                child: AppText(
                  'ORDER #$shortId',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: const Color(0xFF00E676),
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              20.verticalSpace,
              AppBouncingTap(
                onTap: widget.onAction,
                pressedScale: 0.94,
                child: HomeShimmerSweep(
                  radius: 24,
                  intensity: 0.34,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 22.w,
                      vertical: 12.h,
                    ).r,
                    decoration: BoxDecoration(
                      color: AppPastelColors.neonLime,
                      borderRadius: BorderRadius.circular(24).r,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: AppText(
                            widget.actionLabel,
                            style: AppTextStyles.labelLarge(context).copyWith(
                              color: const Color(0xFF141416),
                              fontWeight: FontWeight.w900,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        6.horizontalSpace,
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 16.r,
                          color: const Color(0xFF141416),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Positioned.fill(
          child: IgnorePointer(child: AppConfettiCelebration()),
        ),
      ],
    );
  }
}

class _SuccessOrbitPainter extends CustomPainter {
  const _SuccessOrbitPainter({required this.phase});
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.45;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = const Color(0xFF00E676).withValues(alpha: 0.42);
    const segments = 16;
    const step = (math.pi * 2) / segments;
    for (var i = 0; i < segments; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        phase + i * step,
        step * 0.5,
        false,
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SuccessOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase;
}
