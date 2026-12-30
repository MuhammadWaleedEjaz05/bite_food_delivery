import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'home_motion.dart';

class HomeSearchButton extends StatefulWidget {
  const HomeSearchButton({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<HomeSearchButton> createState() => _HomeSearchButtonState();
}

class _HomeSearchButtonState extends State<HomeSearchButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _glowController.repeat(reverse: true);
    } else if (!run && _running) {
      _running = false;
      _glowController
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return AppBouncingTap(
      onTap: widget.onTap,
      pressedScale: 0.97,
      child: Container(
        padding: EdgeInsets.fromLTRB(10.w, 8.h, 8.w, 8.h).r,
        decoration: BoxDecoration(
          color: context.appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.1)
                : context.appColors.outlineVariant.withValues(alpha: 0.5),
            width: 1.r,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.3 : 0.05),
              blurRadius: 18.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        child: Row(
          children: [
            AnimatedBuilder(
              animation: _glowController,
              builder: (context, child) => Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: context.appColors.primary.withValues(
                    alpha: (dark ? 0.22 : 0.11) + 0.06 * _glowController.value,
                  ),
                  shape: BoxShape.circle,
                ),
                child: child,
              ),
              child: Icon(
                Icons.search_rounded,
                size: 19.r,
                color: context.appColors.primary,
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: AppText(
                widget.label,
                style: AppTextStyles.bodyMedium(context).copyWith(
                  color: context.appColors.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            8.horizontalSpace,
            Container(
              width: 36.r,
              height: 36.r,
              decoration: BoxDecoration(
                color: dark ? Colors.white : const Color(0xFF141416),
                borderRadius: BorderRadius.circular(14).r,
              ),
              child: Icon(
                Icons.tune_rounded,
                size: 17.r,
                color: dark ? const Color(0xFF141416) : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
