import 'dart:math' as math;
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileUserCardSection extends StatelessWidget {
  const ProfileUserCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 20),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.0,
          offsetY: 16,
          child: BlocBuilder<UserAuthCubit, UserAuthState>(
            builder: (context, state) {
              return state.maybeWhen(
                loggedIn: (user) => _MemberIdentityCard(
                  fullName: user.fullName,
                  bioOrEmail: user.bio ?? user.email,
                  photoUrl: user.photoUrl,
                  onEdit: () =>
                      AppNavigation.push(context, '/person_info_screen'),
                ),
                orElse: () => _GuestIdentityCard(
                  guestTitle: t.guestUser,
                  subtitle: t.pleaseSignUpToGetStarted,
                  loginLabel: t.login,
                  signupLabel: t.signup,
                  onLogin: () => AppNavigation.push(context, '/login_screen'),
                  onSignup: () => AppNavigation.push(context, '/signup_screen'),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _MemberIdentityCard extends StatelessWidget {
  const _MemberIdentityCard({
    required this.fullName,
    required this.bioOrEmail,
    required this.photoUrl,
    required this.onEdit,
  });

  final String fullName;
  final String bioOrEmail;
  final String? photoUrl;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return AppHeroSurface(
      radius: 28,
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ProfileAvatar(
                  fullName: fullName,
                  photoUrl: photoUrl,
                  radius: 32,
                  showOrbit: true,
                  onDarkSurface: true,
                  onEditTap: onEdit,
                ),
                14.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        fullName,
                        style: AppTextStyles.titleLarge(context).copyWith(
                          color: hero.onHero,
                          fontWeight: FontWeight.w900,
                          height: 1.15,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      4.verticalSpace,
                      AppText(
                        bioOrEmail,
                        style: AppTextStyles.bodySmall(
                          context,
                        ).copyWith(color: hero.onHeroMuted, height: 1.35),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            16.verticalSpace,
            Container(height: 1, color: hero.divider),
            14.verticalSpace,
            if (largeText)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _MemberBadge(),
                  10.verticalSpace,
                  _EditProfilePill(onTap: onEdit),
                ],
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _MemberBadge(),
                  10.horizontalSpace,
                  _EditProfilePill(onTap: onEdit),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _MemberBadge extends StatelessWidget {
  const _MemberBadge();

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h).r,
      decoration: BoxDecoration(
        color: hero.chipBg,
        borderRadius: BorderRadius.circular(14).r,
        border: Border.all(color: hero.chipBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_rounded, size: 12.r, color: hero.chipFg),
          5.horizontalSpace,
          AppText(
            'MEMBER',
            style: AppTextStyles.labelSmall(context).copyWith(
              color: hero.chipFg,
              fontSize: 9.sp,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.75,
            ),
          ),
        ],
      ),
    );
  }
}

class _EditProfilePill extends StatelessWidget {
  const _EditProfilePill({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.94,
      child: HomeShimmerSweep(
        radius: 20,
        intensity: 0.28,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h).r,
          decoration: BoxDecoration(
            color: hero.ctaBg,
            borderRadius: BorderRadius.circular(20).r,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: AppText(
                  'Edit Profile',
                  style: AppTextStyles.labelSmall(
                    context,
                  ).copyWith(color: hero.ctaFg, fontWeight: FontWeight.w900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              4.horizontalSpace,
              Icon(Icons.arrow_forward_rounded, size: 13.r, color: hero.ctaFg),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuestIdentityCard extends StatefulWidget {
  const _GuestIdentityCard({
    required this.guestTitle,
    required this.subtitle,
    required this.loginLabel,
    required this.signupLabel,
    required this.onLogin,
    required this.onSignup,
  });

  final String guestTitle;
  final String subtitle;
  final String loginLabel;
  final String signupLabel;
  final VoidCallback onLogin;
  final VoidCallback onSignup;

  @override
  State<_GuestIdentityCard> createState() => _GuestIdentityCardState();
}

class _GuestIdentityCardState extends State<_GuestIdentityCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbit;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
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
    final hero = AppHeroPalette.of(context);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final loginBtn = AppBouncingTap(
      onTap: widget.onLogin,
      pressedScale: 0.96,
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: widget.onLogin,
          style: OutlinedButton.styleFrom(
            minimumSize: Size(double.infinity, 48.h),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h).r,
            backgroundColor: hero.secondaryButtonBg,
            side: BorderSide(color: hero.secondaryButtonBorder, width: 1.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24).r,
            ),
          ),
          child: AppText(
            widget.loginLabel,
            style: AppTextStyles.labelLarge(
              context,
            ).copyWith(color: hero.onHero, fontWeight: FontWeight.w800),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );

    final signupBtn = AppBouncingTap(
      onTap: widget.onSignup,
      pressedScale: 0.96,
      child: SizedBox(
        width: double.infinity,
        child: HomeShimmerSweep(
          radius: 24,
          intensity: 0.28,
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: widget.onSignup,
              style: FilledButton.styleFrom(
                minimumSize: Size(double.infinity, 48.h),
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 12.h,
                ).r,
                backgroundColor: hero.ctaBg,
                foregroundColor: hero.ctaFg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24).r,
                ),
              ),
              child: AppText(
                widget.signupLabel,
                style: AppTextStyles.labelLarge(
                  context,
                ).copyWith(color: hero.ctaFg, fontWeight: FontWeight.w900),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );

    return AppHeroSurface(
      radius: 28,
      child: Padding(
        padding: EdgeInsets.all(22.r),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h).r,
              decoration: BoxDecoration(
                color: hero.chipBg,
                borderRadius: BorderRadius.circular(14).r,
                border: Border.all(color: hero.chipBorder),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6.r,
                    height: 6.r,
                    decoration: BoxDecoration(
                      color: hero.dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  6.horizontalSpace,
                  AppText(
                    'GUEST MODE',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: hero.chipFg,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.85,
                    ),
                  ),
                ],
              ),
            ),
            16.verticalSpace,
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
                        painter: _GuestRingPainter(
                          phase: angle,
                          color: hero.orbitPrimary,
                          secondaryColor: hero.orbitSecondary,
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(0, math.sin(angle * 2) * 3.5),
                        child: child,
                      ),
                    ],
                  );
                },
                child: Container(
                  width: 66.r,
                  height: 66.r,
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
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.person_rounded,
                    size: 32.r,
                    color: hero.onMedallion,
                  ),
                ),
              ),
            ),
            14.verticalSpace,
            AppText(
              widget.guestTitle,
              style: AppTextStyles.headlineMedium(
                context,
              ).copyWith(color: hero.onHero, fontWeight: FontWeight.w900),
              textAlign: TextAlign.center,
            ),
            6.verticalSpace,
            AppText(
              widget.subtitle,
              style: AppTextStyles.bodyMedium(
                context,
              ).copyWith(color: hero.onHeroMuted, height: 1.35),
              textAlign: TextAlign.center,
            ),
            16.verticalSpace,
            const Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                _GuestPerkChip(
                  icon: Icons.location_on_outlined,
                  label: 'Saved Addresses',
                ),
                _GuestPerkChip(
                  icon: Icons.replay_rounded,
                  label: '1-Tap Reorder',
                ),
                _GuestPerkChip(
                  icon: Icons.radar_rounded,
                  label: 'Live Tracking',
                ),
              ],
            ),
            20.verticalSpace,
            if (largeText)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [loginBtn, 10.verticalSpace, signupBtn],
              )
            else
              Row(
                children: [
                  Expanded(child: loginBtn),
                  12.horizontalSpace,
                  Expanded(child: signupBtn),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _GuestPerkChip extends StatelessWidget {
  const _GuestPerkChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h).r,
      decoration: BoxDecoration(
        color: hero.chipBg,
        borderRadius: BorderRadius.circular(14).r,
        border: Border.all(color: hero.chipBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.r, color: hero.chipFg),
          5.horizontalSpace,
          Flexible(
            child: AppText(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: hero.onHero,
                fontSize: 9.5.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuestRingPainter extends CustomPainter {
  const _GuestRingPainter({
    required this.phase,
    required this.color,
    required this.secondaryColor,
  });
  final double phase;
  final Color color;
  final Color secondaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerR = size.width * 0.47;
    final innerR = size.width * 0.37;

    final outerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..color = color;
    const outerSegs = 14;
    const outerStep = (math.pi * 2) / outerSegs;
    for (var i = 0; i < outerSegs; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerR),
        phase + i * outerStep,
        outerStep * 0.46,
        false,
        outerPaint,
      );
    }

    // Counter-rotating inner dashed ring
    final innerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..color = secondaryColor;
    const innerSegs = 10;
    const innerStep = (math.pi * 2) / innerSegs;
    for (var i = 0; i < innerSegs; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: innerR),
        -phase * 1.4 + i * innerStep,
        innerStep * 0.42,
        false,
        innerPaint,
      );
    }

    // Glowing orbiting dot on outer ring
    final bead = Offset(
      center.dx + math.cos(phase) * outerR,
      center.dy + math.sin(phase) * outerR,
    );
    canvas.drawCircle(
      bead,
      3.6,
      Paint()..color = color.withValues(alpha: 0.95),
    );
  }

  @override
  bool shouldRepaint(covariant _GuestRingPainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.color != color ||
      oldDelegate.secondaryColor != secondaryColor;
}
