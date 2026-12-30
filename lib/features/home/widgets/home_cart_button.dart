import 'package:bite_food_delivery/widgets/app_fly_to_cart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

class HomeCartButton extends StatefulWidget {
  const HomeCartButton({
    super.key,
    required this.count,
    required this.label,
    required this.onTap,
  });

  final int count;
  final String label;
  final VoidCallback onTap;

  @override
  State<HomeCartButton> createState() => _HomeCartButtonState();
}

class _HomeCartButtonState extends State<HomeCartButton>
    with SingleTickerProviderStateMixin {
  final GlobalKey _cartKey = GlobalKey();
  late final AnimationController _wobbleController;
  late final Animation<double> _wobbleAnimation;

  @override
  void initState() {
    super.initState();
    AppFlyToCart.globalCartKey = _cartKey;
    _wobbleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _wobbleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.0,
          end: 1.24,
        ).chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.24,
          end: 0.92,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 30,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 0.92,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 35,
      ),
    ]).animate(_wobbleController);
  }

  @override
  void didUpdateWidget(covariant HomeCartButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count > oldWidget.count) {
      _wobbleController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    if (AppFlyToCart.globalCartKey == _cartKey) {
      AppFlyToCart.globalCartKey = null;
    }
    _wobbleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final hasItems = widget.count > 0;
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 20.r),
      child: AppBouncingTap(
        onTap: widget.onTap,
        pressedScale: 0.9,
        child: Semantics(
          label: widget.label,
          button: true,
          child: AnimatedBuilder(
            animation: _wobbleAnimation,
            builder: (context, child) =>
                Transform.scale(scale: _wobbleAnimation.value, child: child),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              key: _cartKey,
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: hasItems
                    ? context.appColors.primary
                    : context.appColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(15).r,
                border: Border.all(
                  color: hasItems
                      ? context.appColors.primary
                      : (dark
                            ? Colors.white.withValues(alpha: 0.1)
                            : context.appColors.outlineVariant.withValues(
                                alpha: 0.55,
                              )),
                  width: 1.r,
                ),
                boxShadow: [
                  BoxShadow(
                    color: hasItems
                        ? context.appColors.primary.withValues(alpha: 0.34)
                        : Colors.black.withValues(alpha: dark ? 0.28 : 0.05),
                    blurRadius: hasItems ? 14.r : 10.r,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Icon(
                    hasItems
                        ? Icons.shopping_bag_rounded
                        : Icons.shopping_bag_outlined,
                    size: 20.r,
                    color: hasItems
                        ? Colors.white
                        : context.appColors.onSurface,
                  ),
                  if (hasItems)
                    PositionedDirectional(
                      top: -4.r,
                      end: -4.r,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 240),
                        transitionBuilder: (child, anim) => ScaleTransition(
                          scale: anim,
                          child: FadeTransition(opacity: anim, child: child),
                        ),
                        child: Container(
                          key: ValueKey(widget.count),
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.r,
                            vertical: 2.5.r,
                          ),
                          decoration: BoxDecoration(
                            color: dark
                                ? const Color(0xFFDFFF32)
                                : const Color(0xFF141416),
                            borderRadius: BorderRadius.circular(10).r,
                            border: Border.all(
                              color: context.appColors.surface,
                              width: 1.5.r,
                            ),
                          ),
                          constraints: BoxConstraints(
                            minWidth: 18.r,
                            minHeight: 18.r,
                          ),
                          child: Center(
                            child: AppText(
                              '${widget.count}',
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: dark
                                    ? const Color(0xFF141416)
                                    : Colors.white,
                                fontSize: 9.5.sp,
                                height: 1.0,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
