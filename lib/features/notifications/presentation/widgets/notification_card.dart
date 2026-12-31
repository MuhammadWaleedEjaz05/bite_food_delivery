import 'dart:async';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class NotificationCard extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback onTap;
  final FutureOr<void> Function()? onDelete;

  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
    this.onDelete,
  });

  (IconData, Color, String) _visualForType(BuildContext context, String type) {
    if (type.startsWith('order')) {
      return (Icons.local_shipping_rounded, const Color(0xFF00A854), 'ORDER');
    }
    if (type.contains('promo')) {
      return (Icons.local_offer_rounded, const Color(0xFF7C4DFF), 'OFFER');
    }
    return (Icons.notifications_rounded, context.appColors.primary, 'ALERT');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final formattedTime = DateFormat(
      'dd MMM, hh:mm a',
    ).format(notification.createdAt);
    final (icon, accent, tag) = _visualForType(context, notification.type);
    final effectiveAccent = notification.isRead
        ? colors.onSurfaceVariant
        : accent;

    return Dismissible(
      key: Key(notification.id),
      direction: onDelete == null
          ? DismissDirection.none
          : DismissDirection.endToStart,
      confirmDismiss: (_) async {
        await onDelete?.call();
        return false;
      },
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: EdgeInsetsDirectional.only(end: 20.r),
        decoration: BoxDecoration(
          color: colors.error,
          borderRadius: BorderRadius.circular(24).r,
        ),
        child: Icon(Icons.delete_outline_rounded, color: colors.onError),
      ),
      child: AppBouncingTap(
        onTap: onTap,
        pressedScale: 0.985,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: notification.isRead
                ? colors.surfaceContainerLow
                : Color.alphaBlend(
                    accent.withValues(alpha: dark ? 0.08 : 0.045),
                    colors.surfaceContainerLow,
                  ),
            borderRadius: BorderRadius.circular(24).r,
            border: Border.all(
              color: notification.isRead
                  ? (dark
                        ? Colors.white.withValues(alpha: 0.08)
                        : colors.outlineVariant.withValues(alpha: 0.5))
                  : accent.withValues(alpha: dark ? 0.36 : 0.28),
              width: notification.isRead ? 1.0 : 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: dark ? 0.26 : 0.04),
                blurRadius: 14.r,
                offset: Offset(0, 5.h),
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
                  color: effectiveAccent.withValues(alpha: dark ? 0.20 : 0.12),
                  borderRadius: BorderRadius.circular(14).r,
                ),
                child: Icon(icon, size: 21.r, color: effectiveAccent),
              ),
              13.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            notification.title,
                            style: AppTextStyles.titleMedium(context).copyWith(
                              fontWeight: notification.isRead
                                  ? FontWeight.w700
                                  : FontWeight.w900,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (!notification.isRead) ...[
                          8.horizontalSpace,
                          Padding(
                            padding: EdgeInsets.only(top: 5.r),
                            child: _UnreadPulseDot(color: accent),
                          ),
                        ],
                      ],
                    ),
                    5.verticalSpace,
                    AppText(
                      notification.body,
                      style: AppTextStyles.bodySmall(
                        context,
                      ).copyWith(color: colors.onSurfaceVariant, height: 1.4),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    10.verticalSpace,
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 4.h,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7.w,
                            vertical: 2.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: effectiveAccent.withValues(
                              alpha: dark ? 0.18 : 0.10,
                            ),
                            borderRadius: BorderRadius.circular(8).r,
                          ),
                          child: AppText(
                            tag,
                            style: AppTextStyles.labelSmall(context).copyWith(
                              color: effectiveAccent,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        AppText(
                          formattedTime,
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: colors.onSurfaceVariant.withValues(
                              alpha: 0.85,
                            ),
                            fontSize: 10.sp,
                          ),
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

class _UnreadPulseDot extends StatefulWidget {
  const _UnreadPulseDot({required this.color});
  final Color color;

  @override
  State<_UnreadPulseDot> createState() => _UnreadPulseDotState();
}

class _UnreadPulseDotState extends State<_UnreadPulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _pulse.repeat(reverse: true);
    } else if (!run && _running) {
      _running = false;
      _pulse
        ..stop()
        ..value = 1.0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _pulse,
    builder: (context, _) => Transform.scale(
      scale: 0.8 + _pulse.value * 0.3,
      child: Container(
        width: 9.r,
        height: 9.r,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.45 * _pulse.value),
              blurRadius: 6,
            ),
          ],
        ),
      ),
    ),
  );
}
