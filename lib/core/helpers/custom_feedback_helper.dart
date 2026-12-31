import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

enum FeedBackType { info, success, warning, fail }

class CustomFeedbackHelper {
  CustomFeedbackHelper._();

  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static void showSnackBar({
    required String message,
    FeedBackType type = FeedBackType.info,
    String? title,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    bool replaceCurrent = true,
  }) {
    final messenger = messengerKey.currentState;
    if (messenger == null || message.trim().isEmpty) return;

    if (replaceCurrent) {
      messenger.hideCurrentSnackBar();
    }

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        duration: duration,
        dismissDirection: DismissDirection.horizontal,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 18).r,
        padding: EdgeInsets.zero,
        content: CustomSnackBar(
          message: message,
          title: title,
          type: type,
          actionLabel: actionLabel,
          onAction: onAction,
          onDismiss: () => messenger.hideCurrentSnackBar(),
        ),
      ),
    );
  }

  static void showSuccess(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) => showSnackBar(
    message: message,
    title: title,
    type: FeedBackType.success,
    duration: duration,
    actionLabel: actionLabel,
    onAction: onAction,
  );

  static void showError(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 4),
    String? actionLabel,
    VoidCallback? onAction,
  }) => showSnackBar(
    message: message,
    title: title,
    type: FeedBackType.fail,
    duration: duration,
    actionLabel: actionLabel,
    onAction: onAction,
  );

  static void showInfo(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) => showSnackBar(
    message: message,
    title: title,
    type: FeedBackType.info,
    duration: duration,
    actionLabel: actionLabel,
    onAction: onAction,
  );

  static void showWarning(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) => showSnackBar(
    message: message,
    title: title,
    type: FeedBackType.warning,
    duration: duration,
    actionLabel: actionLabel,
    onAction: onAction,
  );

  static void hide() {
    messengerKey.currentState?.hideCurrentSnackBar();
  }
}

class CustomSnackBar extends StatelessWidget {
  final String message;
  final String? title;
  final FeedBackType type;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onDismiss;

  const CustomSnackBar({
    super.key,
    required this.message,
    this.title,
    required this.type,
    this.actionLabel,
    this.onAction,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final (accent, iconBg, icon) = switch (type) {
      FeedBackType.success => (
        context.appColors.primary,
        context.appColors.primaryContainer.withValues(alpha: 0.35),
        Icons.check_circle_outline_rounded,
      ),
      FeedBackType.warning => (
        context.appColors.onTertiaryContainer,
        context.appColors.tertiaryContainer.withValues(alpha: 0.45),
        Icons.warning_amber_rounded,
      ),
      FeedBackType.fail => (
        context.appColors.error,
        context.appColors.errorContainer.withValues(alpha: 0.6),
        Icons.error_outline_rounded,
      ),
      FeedBackType.info => (
        context.appColors.secondary,
        context.appColors.secondaryContainer.withValues(alpha: 0.35),
        Icons.info_outline_rounded,
      ),
    };

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14).r,
        border: Border.all(color: accent.withValues(alpha: 0.45), width: 1.0),
        boxShadow: [
          BoxShadow(
            color: context.appColors.shadow.withValues(alpha: 0.14),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 4.w, color: accent),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ).r,
                child: Row(
                  children: [
                    Container(
                      width: 32.r,
                      height: 32.r,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: iconBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 18.r, color: accent),
                    ),
                    10.horizontalSpace,
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (title != null && title!.trim().isNotEmpty) ...[
                            AppText(
                              title!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: (context.appTexts.labelMedium ??
                                      const TextStyle())
                                  .copyWith(
                                    color: context.appColors.onSurface,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            2.verticalSpace,
                          ],
                          AppText(
                            message,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: (context.appTexts.bodyMedium ??
                                    const TextStyle())
                                .copyWith(color: context.appColors.onSurface),
                          ),
                        ],
                      ),
                    ),
                    if (actionLabel != null && onAction != null) ...[
                      8.horizontalSpace,
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          onDismiss?.call();
                          onAction?.call();
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ).r,
                          child: AppText(
                            actionLabel!,
                            style: (context.appTexts.labelSmall ??
                                    const TextStyle())
                                .copyWith(
                                  color: accent,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                      ),
                    ],
                    if (onDismiss != null) ...[
                      4.horizontalSpace,
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: onDismiss,
                        child: Padding(
                          padding: const EdgeInsets.all(4).r,
                          child: Icon(
                            Icons.close_rounded,
                            size: 16.r,
                            color: context.appColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
