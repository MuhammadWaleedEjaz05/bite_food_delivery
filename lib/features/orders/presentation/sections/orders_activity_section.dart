import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/states/order_state.dart';
import 'package:bite_food_delivery/features/orders/presentation/widgets/orders_guest_card.dart';
import 'package:bite_food_delivery/features/orders/presentation/widgets/orders_live_hero_card.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OrdersActivitySection extends StatelessWidget {
  const OrdersActivitySection({super.key});

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: context.contentInsets(top: 6, bottom: 16),
    sliver: SliverToBoxAdapter(
      child: BlocBuilder<UserAuthCubit, UserAuthState>(
        builder: (context, session) {
          final user = session.whenOrNull(loggedIn: (u) => u);
          if (user == null) {
            return const HomeHeroEntrance(
              delayFraction: 0.0,
              offsetY: 16,
              child: OrdersGuestCard(),
            );
          }
          return BlocBuilder<OrderCubit, OrderState>(
            builder: (context, _) {
              final orders = context.read<OrderCubit>();
              final active =
                  orders.hasActiveOrder &&
                  orders.activeOrder?.userId == user.id;
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOutCubic,
                child: active
                    ? HomeHeroEntrance(
                        key: ValueKey('active_${orders.activeOrder!.orderId}'),
                        delayFraction: 0.0,
                        offsetY: 18,
                        child: OrdersLiveHeroCard(
                          order: orders.activeOrder!,
                          onTrack: () => AppNavigation.push(
                            context,
                            '/track_order_screen',
                          ),
                        ),
                      )
                    : HomeHeroEntrance(
                        key: const ValueKey('idle'),
                        delayFraction: 0.0,
                        offsetY: 18,
                        child: _OrdersIdleHeroCard(
                          onBrowse: () => AppNavigation.push(
                            context,
                            '/all_restaurants_screen',
                          ),
                        ),
                      ),
              );
            },
          );
        },
      ),
    ),
  );
}

class _OrdersIdleHeroCard extends StatefulWidget {
  const _OrdersIdleHeroCard({required this.onBrowse});
  final VoidCallback onBrowse;

  @override
  State<_OrdersIdleHeroCard> createState() => _OrdersIdleHeroCardState();
}

class _OrdersIdleHeroCardState extends State<_OrdersIdleHeroCard>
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
    final t = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
          width: 1,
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
                      painter: _IdleOrbitPainter(
                        phase: angle,
                        color: colors.primary.withValues(
                          alpha: dark ? 0.42 : 0.32,
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, math.sin(angle) * 4.5),
                      child: child,
                    ),
                  ],
                );
              },
              child: Container(
                width: 68.r,
                height: 68.r,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colors.primary.withValues(alpha: dark ? 0.28 : 0.16),
                      colors.primary.withValues(alpha: dark ? 0.12 : 0.06),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delivery_dining_rounded,
                  size: 34.r,
                  color: colors.primary,
                ),
              ),
            ),
          ),
          14.verticalSpace,
          AppText(
            t.noOngoingOrders,
            style: AppTextStyles.titleLarge(
              context,
            ).copyWith(fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          6.verticalSpace,
          AppText(
            'Place an order from any kitchen and follow every step live right here.',
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: colors.onSurfaceVariant, height: 1.4),
            textAlign: TextAlign.center,
          ),
          20.verticalSpace,
          AppBouncingTap(
            onTap: widget.onBrowse,
            pressedScale: 0.96,
            child: HomeShimmerSweep(
              radius: 26,
              intensity: 0.34,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 14.h,
                ).r,
                decoration: BoxDecoration(
                  color: dark ? AppPastelColors.neonLime : colors.primary,
                  borderRadius: BorderRadius.circular(26).r,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: AppText(
                        t.browseRestaurants,
                        style: AppTextStyles.labelLarge(context).copyWith(
                          color: dark ? const Color(0xFF141416) : Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    8.horizontalSpace,
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 17.r,
                      color: dark ? const Color(0xFF141416) : Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IdleOrbitPainter extends CustomPainter {
  const _IdleOrbitPainter({required this.phase, required this.color});
  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..color = color;
    const segments = 14;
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
    // Orbiting accent bead
    final bead = Offset(
      center.dx + math.cos(phase) * radius,
      center.dy + math.sin(phase) * radius,
    );
    canvas.drawCircle(bead, 4.0, Paint()..color = color.withValues(alpha: 0.9));
  }

  @override
  bool shouldRepaint(covariant _IdleOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
