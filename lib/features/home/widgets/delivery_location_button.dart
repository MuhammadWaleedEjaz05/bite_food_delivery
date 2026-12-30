import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'home_motion.dart';

class DeliveryLocationButton extends StatefulWidget {
  const DeliveryLocationButton({
    super.key,
    required this.label,
    required this.address,
    required this.onTap,
  });

  final String label, address;
  final VoidCallback onTap;

  @override
  State<DeliveryLocationButton> createState() => _DeliveryLocationButtonState();
}

class _DeliveryLocationButtonState extends State<DeliveryLocationButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pinPulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pinPulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _pinPulse.repeat();
    } else if (!run && _running) {
      _running = false;
      _pinPulse
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _pinPulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      button: true,
      child: AppBouncingTap(
        onTap: widget.onTap,
        pressedScale: 0.96,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h).r,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 40.r,
                height: 40.r,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _pinPulse,
                      builder: (context, _) {
                        final t = _pinPulse.value;
                        return Transform.scale(
                          scale: 0.9 + t * 0.35,
                          child: Container(
                            width: 36.r,
                            height: 36.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: context.appColors.primary.withValues(
                                alpha: ((1.0 - t) * (dark ? 0.28 : 0.18)).clamp(
                                  0.0,
                                  0.3,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: context.appColors.primary.withValues(
                          alpha: dark ? 0.20 : 0.12,
                        ),
                        borderRadius: BorderRadius.circular(13).r,
                        border: Border.all(
                          color: context.appColors.primary.withValues(
                            alpha: dark ? 0.28 : 0.16,
                          ),
                          width: 1.r,
                        ),
                      ),
                      child: Icon(
                        Icons.location_on_rounded,
                        size: 19.r,
                        color: context.appColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              10.horizontalSpace,
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      widget.label.toUpperCase(),
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: context.appColors.primary,
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.7,
                      ),
                      maxLines: 1,
                    ),
                    2.verticalSpace,
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 260),
                            transitionBuilder: (child, animation) =>
                                FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0, 0.22),
                                      end: Offset.zero,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                ),
                            child: AppText(
                              widget.address,
                              key: ValueKey(widget.address),
                              style: AppTextStyles.labelMedium(context)
                                  .copyWith(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13.sp,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        3.horizontalSpace,
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 17.r,
                          color: context.appColors.onSurfaceVariant,
                        ),
                      ],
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
