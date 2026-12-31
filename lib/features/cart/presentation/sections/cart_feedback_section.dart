import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartFeedbackSection extends StatelessWidget {
  const CartFeedbackSection({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<CartCubit, CartState>(
    builder: (context, state) {
      final t = AppLocalizations.of(context)!;
      return state.when(
        initial: () => SliverPadding(
          padding: context.contentInsets(),
          sliver: const SliverToBoxAdapter(child: AppLoadingCard()),
        ),
        loading: () => SliverPadding(
          padding: context.contentInsets(),
          sliver: const SliverToBoxAdapter(child: AppLoadingCard()),
        ),
        error: (_) => SliverPadding(
          padding: context.contentInsets(bottom: 12),
          sliver: SliverToBoxAdapter(
            child: AppFeedback(
              message: t.cartChangeFailed,
              actionLabel: t.retryAction,
              onAction: context.read<CartCubit>().retry,
            ),
          ),
        ),
        empty: () => SliverPadding(
          padding: context.contentInsets(top: 48, bottom: 24),
          sliver: SliverToBoxAdapter(
            child: _EmptyCartShowcase(
              title: t.yourCartIsEmpty,
              actionLabel: t.browseRestaurants,
              onAction: () =>
                  AppNavigation.push(context, '/all_restaurants_screen'),
            ),
          ),
        ),
        loaded: (_, pending, failed) {
          if (failed) {
            return SliverPadding(
              padding: context.contentInsets(bottom: 12),
              sliver: SliverToBoxAdapter(
                child: AppFeedback(
                  message: t.cartChangeFailed,
                  actionLabel: t.retryAction,
                  onAction: context.read<CartCubit>().retry,
                ),
              ),
            );
          }
          if (!state.validForCheckout && pending.isEmpty) {
            return SliverPadding(
              padding: context.contentInsets(bottom: 12),
              sliver: SliverToBoxAdapter(
                child: AppFeedback(message: t.cartNeedsReview),
              ),
            );
          }
          return const SliverToBoxAdapter();
        },
      );
    },
  );
}

class _EmptyCartShowcase extends StatefulWidget {
  const _EmptyCartShowcase({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  State<_EmptyCartShowcase> createState() => _EmptyCartShowcaseState();
}

class _EmptyCartShowcaseState extends State<_EmptyCartShowcase>
    with TickerProviderStateMixin {
  late final AnimationController _float;
  late final AnimationController _orbit;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _float = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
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
      _float.repeat(reverse: true);
      _orbit.repeat();
    } else if (!run && _running) {
      _running = false;
      _float
        ..stop()
        ..value = 0.5;
      _orbit
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _float.dispose();
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final primary = context.appColors.primary;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 170.r,
          height: 170.r,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _orbit,
                builder: (context, _) => CustomPaint(
                  size: Size(170.r, 170.r),
                  painter: _EmptyOrbitPainter(
                    phase: _orbit.value * math.pi * 2,
                    accent: primary,
                    dark: dark,
                  ),
                ),
              ),
              AnimatedBuilder(
                animation: _float,
                builder: (context, child) => Transform.translate(
                  offset: Offset(0, -6 + 12 * _float.value),
                  child: child,
                ),
                child: Container(
                  width: 88.r,
                  height: 88.r,
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: dark ? 0.22 : 0.12),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: primary.withValues(alpha: dark ? 0.36 : 0.22),
                      width: 1.4,
                    ),
                  ),
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    size: 40.r,
                    color: primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        12.verticalSpace,
        AppText(
          widget.title,
          textAlign: TextAlign.center,
          style: AppTextStyles.titleLarge(
            context,
          ).copyWith(fontWeight: FontWeight.w900),
        ),
        6.verticalSpace,
        AppText(
          'Add something tasty from our open kitchens.',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium(
            context,
          ).copyWith(color: context.appColors.onSurfaceVariant),
        ),
        22.verticalSpace,
        AppBouncingTap(
          onTap: widget.onAction,
          pressedScale: 0.94,
          child: HomeShimmerSweep(
            radius: 26,
            intensity: 0.32,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 13.h).r,
              decoration: BoxDecoration(
                color: AppPastelColors.neonLime,
                borderRadius: BorderRadius.circular(26).r,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.3 : 0.12),
                    blurRadius: 14.r,
                    offset: Offset(0, 5.h),
                  ),
                ],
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
    );
  }
}

class _EmptyOrbitPainter extends CustomPainter {
  const _EmptyOrbitPainter({
    required this.phase,
    required this.accent,
    required this.dark,
  });
  final double phase;
  final Color accent;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.44;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..color = accent.withValues(alpha: dark ? 0.32 : 0.22);
    const segments = 20;
    const step = (math.pi * 2) / segments;
    for (var i = 0; i < segments; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: r),
        phase + i * step,
        step * 0.5,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _EmptyOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.accent != accent;
}
