import 'dart:ui';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:bite_food_delivery/features/notifications/bloc/cubit/notifications_cubit.dart';
import 'package:bite_food_delivery/features/notifications/bloc/states/notifications_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:bite_food_delivery/widgets/custom_app_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NotificationHeaderSection extends StatelessWidget {
  const NotificationHeaderSection({super.key, this.scrollOffset});

  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cubit = context.read<NotificationsCubit>();
    final authState = context.watch<UserAuthCubit>().state;
    final userId =
        authState.whenOrNull(loggedIn: (user) => user.id) ??
        (Di.sl.isRegistered<AuthRepository>()
            ? Di.sl<AuthRepository>().currentUserId
            : null);
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    final toolbarHeight = 76.0 * scale;

    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      leadingWidth: 66.r,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 16.r),
        child: const CustomBackButton(),
      ),
      titleSpacing: 6.r,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: toolbarHeight,
      flexibleSpace: _FrostedNotificationsBar(scrollOffset: scrollOffset),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'ACTIVITY & ALERTS',
            style: AppTextStyles.labelSmall(context).copyWith(
              color: const Color(0xFF7C4DFF),
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppText(
            t.notifications,
            style: AppTextStyles.headlineMedium(
              context,
            ).copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.5),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
      actions: [
        BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            final hasUnread = state.maybeWhen(
              loaded: (notifications) => notifications.any((n) => !n.isRead),
              orElse: () => false,
            );

            if (!hasUnread || userId == null || scale > 1.35) {
              return const SizedBox.shrink();
            }

            return Padding(
              padding: EdgeInsetsDirectional.only(end: 16.r),
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: colors.primary.withValues(
                    alpha: dark ? 0.20 : 0.10,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 11.w,
                    vertical: 6.h,
                  ).r,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14).r,
                  ),
                ),
                onPressed: () => cubit.markAllAsRead(userId),
                child: AppText(
                  t.markAllAsRead,
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w900,
                    fontSize: 10.sp,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _FrostedNotificationsBar extends StatelessWidget {
  const _FrostedNotificationsBar({required this.scrollOffset});
  final ValueListenable<double>? scrollOffset;

  @override
  Widget build(BuildContext context) {
    final listener = scrollOffset;
    if (listener == null) return const SizedBox.shrink();
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ValueListenableBuilder<double>(
      valueListenable: listener,
      builder: (context, offset, _) {
        final t = (offset / 40.0).clamp(0.0, 1.0);
        if (t <= 0.01) return const SizedBox.shrink();
        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16 * t, sigmaY: 16 * t),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.appColors.surface.withValues(
                  alpha: (dark ? 0.78 : 0.88) * t,
                ),
                border: Border(
                  bottom: BorderSide(
                    color: context.appColors.outlineVariant.withValues(
                      alpha: (dark ? 0.32 : 0.45) * t,
                    ),
                    width: 0.8,
                  ),
                ),
              ),
              child: const SizedBox.expand(),
            ),
          ),
        );
      },
    );
  }
}
