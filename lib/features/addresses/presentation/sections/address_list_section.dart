import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_card.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_feedback.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressListSection extends StatelessWidget {
  const AddressListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 24),
      sliver: BlocBuilder<AddressCubit, AddressState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const SliverToBoxAdapter(child: AppLoadingCard()),
            error: (message) => SliverToBoxAdapter(
              child: AppFeedback(
                message: message,
                actionLabel: t.retryAction,
                onAction: () => context.read<AddressCubit>().loadAddresses(),
              ),
            ),
            loaded: (addresses, selectedAddress) {
              if (addresses.isEmpty) {
                return SliverToBoxAdapter(
                  child: HomeHeroEntrance(
                    delayFraction: 0.0,
                    offsetY: 18,
                    child: _EmptyAddressesCard(message: t.noAddressesFound),
                  ),
                );
              }

              final active = selectedAddress ?? addresses.first;
              return SliverList(
                delegate: SliverChildListDelegate([
                  HomeHeroEntrance(
                    delayFraction: 0.0,
                    offsetY: 16,
                    child: _ActivePinHeroBanner(address: active),
                  ),
                  22.verticalSpace,
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: 6.w,
                      bottom: 10.h,
                    ),
                    child: AppText(
                      'SAVED ADDRESSES',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                  for (var i = 0; i < addresses.length; i++) ...[
                    AppStaggeredEntrance(
                      index: i,
                      child: AddressCard(
                        address: addresses[i],
                        isSelected:
                            selectedAddress?.addressID ==
                            addresses[i].addressID,
                        onSelect: () => context
                            .read<AddressCubit>()
                            .selectAddress(addresses[i]),
                        onEdit: () => AppNavigation.push(
                          context,
                          '/update_address_screen',
                          arguments: addresses[i],
                        ),
                        onDelete: () => context
                            .read<AddressCubit>()
                            .deleteAddress(addresses[i].addressID),
                      ),
                    ),
                    if (i < addresses.length - 1) 12.verticalSpace,
                  ],
                  18.verticalSpace,
                  HomeHeroEntrance(
                    delayFraction: 0.22,
                    offsetY: 14,
                    child: _DeliveryTipCard(),
                  ),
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

class _ActivePinHeroBanner extends StatefulWidget {
  const _ActivePinHeroBanner({required this.address});
  final AddressEntity address;

  @override
  State<_ActivePinHeroBanner> createState() => _ActivePinHeroBannerState();
}

class _ActivePinHeroBannerState extends State<_ActivePinHeroBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _radar;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _radar = AnimationController(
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
      _radar.repeat();
    } else if (!run && _running) {
      _running = false;
      _radar
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _radar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    final hasGps = widget.address.location != null;
    final cityLine = [
      widget.address.city,
      widget.address.country,
    ].where((s) => s.trim().isNotEmpty).join(', ');
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final radarStage = SizedBox(
      width: 78.r,
      height: 78.r,
      child: AnimatedBuilder(
        animation: _radar,
        builder: (context, child) => CustomPaint(
          painter: _RadarPinPainter(
            progress: _radar.value,
            color: hero.orbitPrimary,
          ),
          child: Center(child: child),
        ),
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
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.14),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.location_on_rounded,
            size: 22.r,
            color: hero.onMedallion,
          ),
        ),
      ),
    );

    final details = Column(
      crossAxisAlignment: largeText
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 6.w,
          runSpacing: 4.h,
          alignment: largeText ? WrapAlignment.center : WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.5.h).r,
              decoration: BoxDecoration(
                color: hero.chipBg,
                borderRadius: BorderRadius.circular(12).r,
                border: Border.all(color: hero.chipBorder),
              ),
              child: AppText(
                'ACTIVE DROP-OFF',
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: hero.chipFg,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.7,
                ),
              ),
            ),
            if (hasGps)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: 3.5.h,
                ).r,
                decoration: BoxDecoration(
                  color: hero.chipBg,
                  borderRadius: BorderRadius.circular(12).r,
                  border: Border.all(color: hero.chipBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.gps_fixed_rounded,
                      size: 11.r,
                      color: hero.isDark
                          ? const Color(0xFF34D399)
                          : hero.onHero,
                    ),
                    4.horizontalSpace,
                    Flexible(
                      child: AppText(
                        'Pinned',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: hero.isDark
                              ? const Color(0xFF34D399)
                              : hero.onHero,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        8.verticalSpace,
        AppText(
          widget.address.label,
          style: AppTextStyles.headlineMedium(
            context,
          ).copyWith(color: hero.onHero, fontWeight: FontWeight.w900),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (cityLine.isNotEmpty) ...[
          2.verticalSpace,
          AppText(
            cityLine,
            style: AppTextStyles.bodySmall(
              context,
            ).copyWith(color: hero.onHeroMuted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );

    return AppHeroSurface(
      radius: 28,
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: largeText
            ? Column(children: [radarStage, 12.verticalSpace, details])
            : Row(
                children: [
                  radarStage,
                  14.horizontalSpace,
                  Expanded(child: details),
                ],
              ),
      ),
    );
  }
}

class _RadarPinPainter extends CustomPainter {
  const _RadarPinPainter({required this.progress, required this.color});
  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = size.width * 0.49;

    // Two staggered expanding radar pulse rings
    for (var i = 0; i < 2; i++) {
      final t = (progress + i * 0.5) % 1.0;
      final r = maxR * (0.48 + t * 0.52);
      final alpha = ((1.0 - t) * 0.42).clamp(0.0, 0.42);
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = color.withValues(alpha: alpha),
      );
    }

    // Static outer dashed guide ring
    final guide = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = color.withValues(alpha: 0.22);
    const segs = 12;
    const step = (math.pi * 2) / segs;
    final phase = progress * math.pi * 2;
    for (var i = 0; i < segs; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: maxR * 0.88),
        phase + i * step,
        step * 0.45,
        false,
        guide,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPinPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

class _EmptyAddressesCard extends StatefulWidget {
  const _EmptyAddressesCard({required this.message});
  final String message;

  @override
  State<_EmptyAddressesCard> createState() => _EmptyAddressesCardState();
}

class _EmptyAddressesCardState extends State<_EmptyAddressesCard>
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

    return Container(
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
            color: Colors.black.withValues(alpha: dark ? 0.28 : 0.05),
            blurRadius: 16.r,
            offset: Offset(0, 6.h),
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
                      painter: _RadarPinPainter(
                        progress: _orbit.value,
                        color: colors.primary,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, math.sin(angle) * 4.0),
                      child: child,
                    ),
                  ],
                );
              },
              child: Container(
                width: 68.r,
                height: 68.r,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: dark ? 0.22 : 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.location_off_outlined,
                  size: 32.r,
                  color: colors.primary,
                ),
              ),
            ),
          ),
          14.verticalSpace,
          AppText(
            widget.message,
            style: AppTextStyles.titleLarge(
              context,
            ).copyWith(fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          6.verticalSpace,
          AppText(
            'Save your home, work, or favorite spots for faster checkout.',
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: colors.onSurfaceVariant, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DeliveryTipCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20).r,
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.08)
              : colors.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              color: const Color(
                0xFF5B5CE6,
              ).withValues(alpha: dark ? 0.20 : 0.12),
              borderRadius: BorderRadius.circular(12).r,
            ),
            child: Icon(
              Icons.touch_app_rounded,
              size: 19.r,
              color: const Color(0xFF5B5CE6),
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'QUICK TIP',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: const Color(0xFF5B5CE6),
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.75,
                  ),
                ),
                3.verticalSpace,
                AppText(
                  'Tap any saved address to set it as your default delivery spot.',
                  style: AppTextStyles.bodySmall(
                    context,
                  ).copyWith(color: colors.onSurfaceVariant, height: 1.38),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
