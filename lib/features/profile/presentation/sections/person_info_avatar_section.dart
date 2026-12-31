import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PersonInfoAvatarSection extends StatefulWidget {
  const PersonInfoAvatarSection({super.key});

  @override
  State<PersonInfoAvatarSection> createState() =>
      _PersonInfoAvatarSectionState();
}

class _PersonInfoAvatarSectionState extends State<PersonInfoAvatarSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _float = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _float.repeat();
    } else if (!run && _running) {
      _running = false;
      _float
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final hero = AppHeroPalette.of(context);

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 20),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.0,
          offsetY: 16,
          child: BlocBuilder<UserAuthCubit, UserAuthState>(
            builder: (context, state) {
              final user = state.whenOrNull(loggedIn: (u) => u);
              final fullName = user?.fullName.trim().isNotEmpty == true
                  ? user!.fullName.trim()
                  : t.guestUser;
              final email = user?.email.trim() ?? '';
              final completed = <bool>[
                user?.fullName.trim().isNotEmpty == true,
                user?.email.trim().isNotEmpty == true,
                user?.phoneNumber?.trim().isNotEmpty == true,
                user?.bio?.trim().isNotEmpty == true,
              ].where((filled) => filled).length;
              const total = 4;
              final fraction = completed / total;
              final percent = (fraction * 100).round();
              final meterColor = hero.isDark && completed == total
                  ? const Color(0xFF34D399)
                  : hero.trackFill;

              return AppHeroSurface(
                radius: 28,
                child: Padding(
                  padding: EdgeInsets.all(22.r),
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: _float,
                        builder: (context, child) => Transform.translate(
                          offset: Offset(
                            0,
                            math.sin(_float.value * math.pi * 2) * 3.5,
                          ),
                          child: child,
                        ),
                        child: ProfileAvatar(
                          fullName: fullName,
                          photoUrl: user?.photoUrl,
                          radius: 42,
                          showOrbit: true,
                          onDarkSurface: true,
                          onEditTap: () {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text('Photo upload is coming soon.'),
                                ),
                              );
                          },
                        ),
                      ),
                      14.verticalSpace,
                      AppText(
                        fullName,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.titleLarge(context).copyWith(
                          color: hero.onHero,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (email.isNotEmpty) ...[
                        4.verticalSpace,
                        AppText(
                          email,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodySmall(
                            context,
                          ).copyWith(color: hero.onHeroMuted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      18.verticalSpace,
                      Container(
                        padding: EdgeInsets.all(14.r),
                        decoration: BoxDecoration(
                          color: hero.chipBg,
                          borderRadius: BorderRadius.circular(18).r,
                          border: Border.all(color: hero.chipBorder),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: AppText(
                                    'PROFILE COMPLETION',
                                    style: AppTextStyles.labelSmall(context)
                                        .copyWith(
                                          color: hero.onHeroMuted,
                                          fontSize: 9.5.sp,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.75,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                8.horizontalSpace,
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 9.w,
                                    vertical: 3.h,
                                  ).r,
                                  decoration: BoxDecoration(
                                    color: hero.ctaBg,
                                    borderRadius: BorderRadius.circular(12).r,
                                  ),
                                  child: AppText(
                                    '$percent%',
                                    style: AppTextStyles.labelSmall(context)
                                        .copyWith(
                                          color: hero.ctaFg,
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w900,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            10.verticalSpace,
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8).r,
                              child: Container(
                                height: 7.h,
                                width: double.infinity,
                                color: hero.trackBg,
                                alignment: AlignmentDirectional.centerStart,
                                child: AnimatedFractionallySizedBox(
                                  duration: const Duration(milliseconds: 420),
                                  curve: Curves.easeOutCubic,
                                  widthFactor: fraction.clamp(0.0, 1.0),
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: meterColor,
                                      borderRadius: BorderRadius.circular(8).r,
                                    ),
                                    child: const SizedBox.expand(),
                                  ),
                                ),
                              ),
                            ),
                            8.verticalSpace,
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: AppText(
                                completed == total
                                    ? 'All $total details added'
                                    : '$completed of $total details added',
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: hero.onHeroMuted,
                                      fontSize: 10.sp,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
