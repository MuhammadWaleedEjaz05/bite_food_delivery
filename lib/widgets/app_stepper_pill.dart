import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AppStepperPill extends StatelessWidget {
  const AppStepperPill({
    super.key,
    required this.quantity,
    this.onIncrease,
    this.onDecrease,
    this.compact = false,
  });

  final int quantity;
  final VoidCallback? onIncrease;
  final VoidCallback? onDecrease;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    final btnSize = compact ? 26.r : 34.r;

    return Container(
      padding: EdgeInsets.all(compact ? 3.r : 4.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(26).r,
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: dark ? 0.36 : 0.56),
          width: 1.r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.28 : 0.05),
            blurRadius: 10.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepBtn(
            icon: Icons.remove_rounded,
            size: btnSize,
            iconSize: compact ? 15.r : 17.r,
            enabled: onDecrease != null,
            dark: dark,
            onTap: onDecrease,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: compact ? 24.r : 30.r),
            child: ClipRect(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.35),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                ),
                child: AppText(
                  quantity.toString().padLeft(2, '0'),
                  key: ValueKey(quantity),
                  textAlign: TextAlign.center,
                  style:
                      (compact
                              ? AppTextStyles.labelMedium(context)
                              : AppTextStyles.labelLarge(context))
                          .copyWith(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ),
          _StepBtn(
            icon: Icons.add_rounded,
            size: btnSize,
            iconSize: compact ? 15.r : 17.r,
            enabled: onIncrease != null,
            dark: dark,
            filled: true,
            onTap: onIncrease,
          ),
        ],
      ),
    );
  }
}

class _StepBtn extends StatelessWidget {
  const _StepBtn({
    required this.icon,
    required this.size,
    required this.iconSize,
    required this.enabled,
    required this.dark,
    this.filled = false,
    this.onTap,
  });

  final IconData icon;
  final double size;
  final double iconSize;
  final bool enabled;
  final bool dark;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final bg = filled && enabled
        ? (dark ? Colors.white : const Color(0xFF141416))
        : colors.surfaceContainerHighest.withValues(alpha: enabled ? 0.8 : 0.4);
    final fg = filled && enabled
        ? (dark ? const Color(0xFF141416) : Colors.white)
        : colors.onSurface.withValues(alpha: enabled ? 1.0 : 0.35);

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.86,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        child: Icon(icon, size: iconSize, color: fg),
      ),
    );
  }
}
