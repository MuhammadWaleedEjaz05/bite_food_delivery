import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/notifications/bloc/cubit/notifications_cubit.dart';
import 'package:bite_food_delivery/features/notifications/bloc/states/notifications_state.dart';
import 'package:bite_food_delivery/features/notifications/presentation/widgets/notification_card.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NotificationListSection extends StatelessWidget {
  const NotificationListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final cubit = context.read<NotificationsCubit>();
    final authState = context.watch<UserAuthCubit>().state;
    final userId =
        authState.whenOrNull(loggedIn: (user) => user.id) ??
        (Di.sl.isRegistered<AuthRepository>()
            ? Di.sl<AuthRepository>().currentUserId
            : null);

    if (userId == null) {
      return SliverPadding(
        padding: context.contentInsets(top: 10, bottom: 28),
        sliver: SliverToBoxAdapter(
          child: HomeHeroEntrance(
            delayFraction: 0.0,
            offsetY: 16,
            child: _EmptyAlertsStageCard(
              icon: Icons.notifications_none_rounded,
              title: t.pleaseSignUpToGetStarted,
              subtitle:
                  'Sign in to receive live order confirmations, kitchen updates, and delivery alerts.',
              ctaLabel: t.logIn,
              onCta: () => AppNavigation.push(context, '/login_screen'),
              showPreviewGuide: false,
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 32),
      sliver: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const SliverToBoxAdapter(child: AppLoadingCard()),
            error: (message) => SliverToBoxAdapter(
              child: AppFeedback(
                message: message,
                actionLabel: t.retryAction,
                onAction: () => cubit.loadNotifications(userId),
              ),
            ),
            loaded: (items) {
              if (items.isEmpty) {
                return SliverToBoxAdapter(
                  child: Column(
                    children: [
                      HomeHeroEntrance(
                        delayFraction: 0.0,
                        offsetY: 16,
                        child: _EmptyAlertsStageCard(
                          icon: Icons.notifications_active_outlined,
                          title: t.noNotificationsYet,
                          subtitle:
                              'Order confirmations, kitchen prep updates, and delivery alerts will appear right here.',
                          ctaLabel: t.browseRestaurants,
                          onCta: () => AppNavigation.push(
                            context,
                            '/all_restaurants_screen',
                          ),
                          showPreviewGuide: true,
                        ),
                      ),
                      16.verticalSpace,
                      const HomeHeroEntrance(
                        delayFraction: 0.16,
                        offsetY: 16,
                        child: _AlertsGuideCard(),
                      ),
                    ],
                  ),
                );
              }

              final unread = items.where((n) => !n.isRead).length;
              return SliverList(
                delegate: SliverChildListDelegate([
                  HomeHeroEntrance(
                    delayFraction: 0.0,
                    offsetY: 16,
                    child: _InboxSummaryHero(
                      total: items.length,
                      unread: unread,
                    ),
                  ),
                  20.verticalSpace,
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: 6.w,
                      bottom: 10.h,
                    ),
                    child: AppText(
                      'RECENT UPDATES',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                  for (var i = 0; i < items.length; i++) ...[
                    AppStaggeredEntrance(
                      index: i,
                      child: NotificationCard(
                        notification: items[i],
                        onDelete: () => cubit.deleteNotification(items[i].id),
                        onTap: () {
                          cubit.markAsRead(items[i].id, userId);
                          if (items[i].orderId != null &&
                              items[i].orderId!.isNotEmpty) {
                            AppNavigation.push(
                              context,
                              '/track_order_screen?orderId=${Uri.encodeComponent(items[i].orderId!)}',
                            );
                          }
                        },
                      ),
                    ),
                    if (i < items.length - 1) 12.verticalSpace,
                  ],
                ]),
              );
            },
            orElse: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
          );
        },
      ),
    );
  }
}

class _InboxSummaryHero extends StatefulWidget {
  const _InboxSummaryHero({required this.total, required this.unread});
  final int total;
  final int unread;

  @override
  State<_InboxSummaryHero> createState() => _InboxSummaryHeroState();
}

class _InboxSummaryHeroState extends State<_InboxSummaryHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _pulse.repeat();
    } else if (!run && _running) {
      _running = false;
      _pulse
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasUnread = widget.unread > 0;
    final hero = AppHeroPalette.of(
      context,
      accentOverride: hasUnread
          ? const Color(0xFF7C4DFF)
          : const Color(0xFF059669),
    );
    final headline = hasUnread
        ? (widget.unread == 1
              ? '1 unread update'
              : '${widget.unread} unread updates')
        : 'All caught up';
    final sub = hasUnread
        ? '${widget.total} total alerts in your inbox'
        : 'All ${widget.total} alerts have been read';

    return AppHeroSurface(
      radius: 28,
      accentOverride: hasUnread
          ? const Color(0xFF7C4DFF)
          : const Color(0xFF059669),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Row(
          children: [
            SizedBox(
              width: 62.r,
              height: 62.r,
              child: AnimatedBuilder(
                animation: _pulse,
                builder: (context, child) {
                  final wave = _pulse.value * math.pi * 2;
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: Size(62.r, 62.r),
                        painter: _OrbitBellPainter(
                          phase: wave,
                          color: hero.orbitPrimary,
                        ),
                      ),
                      Transform.rotate(
                        angle: hasUnread ? math.sin(wave * 2) * 0.14 : 0,
                        child: child,
                      ),
                    ],
                  );
                },
                child: Container(
                  width: 42.r,
                  height: 42.r,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: hero.medallionGradient,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    hasUnread
                        ? Icons.notifications_active_rounded
                        : Icons.done_all_rounded,
                    size: 21.r,
                    color: hero.onMedallion,
                  ),
                ),
              ),
            ),
            14.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ).r,
                    decoration: BoxDecoration(
                      color: hero.chipBg,
                      borderRadius: BorderRadius.circular(12).r,
                      border: Border.all(color: hero.chipBorder),
                    ),
                    child: AppText(
                      hasUnread ? 'INBOX SUMMARY' : 'ALL CLEAR',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: hero.chipFg,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  6.verticalSpace,
                  AppText(
                    headline,
                    style: AppTextStyles.titleLarge(
                      context,
                    ).copyWith(color: hero.onHero, fontWeight: FontWeight.w900),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  2.verticalSpace,
                  AppText(
                    sub,
                    style: AppTextStyles.bodySmall(
                      context,
                    ).copyWith(color: hero.onHeroMuted),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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

class _EmptyAlertsStageCard extends StatefulWidget {
  const _EmptyAlertsStageCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.onCta,
    required this.showPreviewGuide,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String ctaLabel;
  final VoidCallback onCta;
  final bool showPreviewGuide;

  @override
  State<_EmptyAlertsStageCard> createState() => _EmptyAlertsStageCardState();
}

class _EmptyAlertsStageCardState extends State<_EmptyAlertsStageCard>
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
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    const violet = Color(0xFF7C4DFF);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(26.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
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
            width: 118.r,
            height: 118.r,
            child: AnimatedBuilder(
              animation: _orbit,
              builder: (context, child) {
                final angle = _orbit.value * math.pi * 2;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(118.r, 118.r),
                      painter: _OrbitBellPainter(
                        phase: angle,
                        color: violet.withValues(alpha: dark ? 0.45 : 0.34),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, math.sin(angle) * 4.5),
                      child: Transform.rotate(
                        angle: math.sin(angle * 3) * 0.12,
                        child: child,
                      ),
                    ),
                  ],
                );
              },
              child: Container(
                width: 72.r,
                height: 72.r,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      violet.withValues(alpha: dark ? 0.28 : 0.18),
                      violet.withValues(alpha: dark ? 0.12 : 0.06),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(widget.icon, size: 34.r, color: violet),
              ),
            ),
          ),
          16.verticalSpace,
          AppText(
            widget.title,
            style: AppTextStyles.titleLarge(
              context,
            ).copyWith(fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          8.verticalSpace,
          AppText(
            widget.subtitle,
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: colors.onSurfaceVariant, height: 1.4),
            textAlign: TextAlign.center,
          ),
          22.verticalSpace,
          AppBouncingTap(
            onTap: widget.onCta,
            pressedScale: 0.96,
            child: HomeShimmerSweep(
              radius: 26,
              intensity: 0.32,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 14.h,
                ).r,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(26).r,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: AppText(
                        widget.ctaLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelLarge(context).copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    8.horizontalSpace,
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 17.r,
                      color: colors.onPrimary,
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

class _AlertsGuideCard extends StatelessWidget {
  const _AlertsGuideCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            "WHAT YOU'LL RECEIVE",
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.85,
            ),
          ),
          14.verticalSpace,
          const _GuideRow(
            icon: Icons.receipt_long_rounded,
            color: Color(0xFF00A854),
            title: 'Order confirmations',
            subtitle: 'Instant receipts as soon as your order is placed',
          ),
          12.verticalSpace,
          _GuideRow(
            icon: Icons.delivery_dining_rounded,
            color: colors.primary,
            title: 'Live delivery updates',
            subtitle: 'Status alerts while the kitchen prepares & dispatches',
          ),
          12.verticalSpace,
          const _GuideRow(
            icon: Icons.local_offer_outlined,
            color: Color(0xFF7C4DFF),
            title: 'Updates & offers',
            subtitle: 'Important account notices and Bite announcements',
          ),
        ],
      ),
    );
  }
}

class _GuideRow extends StatelessWidget {
  const _GuideRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            color: color.withValues(alpha: dark ? 0.20 : 0.12),
            borderRadius: BorderRadius.circular(13).r,
          ),
          child: Icon(icon, size: 20.r, color: color),
        ),
        12.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                title,
                style: AppTextStyles.labelLarge(
                  context,
                ).copyWith(fontWeight: FontWeight.w800),
              ),
              2.verticalSpace,
              AppText(
                subtitle,
                style: AppTextStyles.bodySmall(
                  context,
                ).copyWith(color: colors.onSurfaceVariant, height: 1.35),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OrbitBellPainter extends CustomPainter {
  const _OrbitBellPainter({required this.phase, required this.color});
  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..color = color;
    const segments = 12;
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
    final bead = Offset(
      center.dx + math.cos(phase) * radius,
      center.dy + math.sin(phase) * radius,
    );
    canvas.drawCircle(bead, 3.5, Paint()..color = color.withValues(alpha: 0.9));
  }

  @override
  bool shouldRepaint(covariant _OrbitBellPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
