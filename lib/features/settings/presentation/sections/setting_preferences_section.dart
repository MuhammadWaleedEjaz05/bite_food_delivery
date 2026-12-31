import 'dart:math' as math;
import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/settings/bloc/cubit/settings_cubit.dart';
import 'package:bite_food_delivery/features/settings/bloc/states/settings_state.dart';
import 'package:bite_food_delivery/features/settings/presentation/widgets/setting_tile.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SettingPreferencesSection extends StatelessWidget {
  const SettingPreferencesSection({super.key});

  static const _supportedLanguages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'ur', 'name': 'اردو'},
    {'code': 'ar', 'name': 'العربية'},
    {'code': 'de', 'name': 'Deutsch'},
    {'code': 'es', 'name': 'Español'},
    {'code': 'tr', 'name': 'Türkçe'},
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<SettingsCubit>();
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return SliverPadding(
      padding: context.contentInsets(top: 10, bottom: 20),
      sliver: SliverToBoxAdapter(
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            final selectedLangCode = _supportedLanguages.any(
              (l) => l['code'] == state.languageCode,
            )
                ? state.languageCode
                : _supportedLanguages.first['code']!;
            final currentLang = _supportedLanguages.firstWhere(
              (l) => l['code'] == selectedLangCode,
            )['name']!;

            final dropdown = Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h).r,
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest.withValues(
                  alpha: dark ? 0.50 : 0.70,
                ),
                borderRadius: BorderRadius.circular(14).r,
                border: Border.all(
                  color: dark
                      ? Colors.white.withValues(alpha: 0.10)
                      : colors.outlineVariant.withValues(alpha: 0.5),
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedLangCode,
                  isDense: true,
                  dropdownColor: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16).r,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18.r,
                    color: colors.onSurfaceVariant,
                  ),
                  items: _supportedLanguages
                      .map(
                        (lang) => DropdownMenuItem<String>(
                          value: lang['code'],
                          child: AppText(
                            lang['name']!,
                            style: AppTextStyles.labelMedium(
                              context,
                            ).copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (code) {
                    if (code != null) cubit.changeLanguage(code);
                  },
                ),
              ),
            );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeHeroEntrance(
                  delayFraction: 0.0,
                  offsetY: 16,
                  child: _SettingsSummaryHero(
                    isDarkMode: state.isDarkMode,
                    notificationsOn: state.areNotificationsEnabled,
                    languageName: currentLang,
                  ),
                ),
                22.verticalSpace,
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 6.w, bottom: 8.h),
                  child: AppText(
                    'APPEARANCE & ALERTS',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: colors.onSurfaceVariant,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
                HomeHeroEntrance(
                  delayFraction: 0.12,
                  offsetY: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(24).r,
                      border: Border.all(
                        color: dark
                            ? Colors.white.withValues(alpha: 0.08)
                            : colors.outlineVariant.withValues(alpha: 0.5),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: dark ? 0.26 : 0.04,
                          ),
                          blurRadius: 14.r,
                          offset: Offset(0, 5.h),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(23).r,
                      child: Column(
                        children: [
                          SettingTile(
                            icon: state.isDarkMode
                                ? Icons.dark_mode_rounded
                                : Icons.light_mode_rounded,
                            iconColor: const Color(0xFF5B5CE6),
                            title: t.darkMode,
                            subtitle: state.isDarkMode
                                ? 'Obsidian dark canvas'
                                : 'Porcelain light canvas',
                            trailing: Switch.adaptive(
                              value: state.isDarkMode,
                              activeThumbColor: const Color(0xFF5B5CE6),
                              onChanged: cubit.toggleDarkMode,
                            ),
                          ),
                          Divider(
                            height: 1,
                            thickness: 0.7,
                            indent: 68.r,
                            endIndent: 16.r,
                            color: colors.outlineVariant.withValues(
                              alpha: dark ? 0.26 : 0.42,
                            ),
                          ),
                          SettingTile(
                            icon: state.areNotificationsEnabled
                                ? Icons.notifications_active_rounded
                                : Icons.notifications_off_rounded,
                            iconColor: const Color(0xFF7C4DFF),
                            title: t.notifications,
                            subtitle: state.areNotificationsEnabled
                                ? 'Order updates enabled'
                                : 'Order updates muted',
                            trailing: Switch.adaptive(
                              value: state.areNotificationsEnabled,
                              activeThumbColor: const Color(0xFF7C4DFF),
                              onChanged: cubit.toggleNotifications,
                            ),
                          ),
                          Divider(
                            height: 1,
                            thickness: 0.7,
                            indent: 68.r,
                            endIndent: 16.r,
                            color: colors.outlineVariant.withValues(
                              alpha: dark ? 0.26 : 0.42,
                            ),
                          ),
                          if (largeText)
                            Padding(
                              padding: const EdgeInsets.all(15).r,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    t.language,
                                    style: AppTextStyles.bodyLarge(
                                      context,
                                    ).copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  10.verticalSpace,
                                  dropdown,
                                ],
                              ),
                            )
                          else
                            SettingTile(
                              icon: Icons.language_rounded,
                              iconColor: const Color(0xFF009688),
                              title: t.language,
                              subtitle: 'App display language',
                              trailing: dropdown,
                            ),
                          Divider(
                            height: 1,
                            thickness: 0.7,
                            indent: 68.r,
                            endIndent: 16.r,
                            color: colors.outlineVariant.withValues(
                              alpha: dark ? 0.26 : 0.42,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(15).r,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  t.themes,
                                  style: AppTextStyles.bodyLarge(
                                    context,
                                  ).copyWith(fontWeight: FontWeight.w700),
                                ),
                                10.verticalSpace,
                                Wrap(
                                  spacing: 10.w,
                                  runSpacing: 10.h,
                                  children: [
                                    for (
                                      var i = 0;
                                      i < AppColors.accents.length;
                                      i++
                                    )
                                      Semantics(
                                        button: true,
                                        selected: state.themeIndex == i,
                                        label: '${t.themes} ${i + 1}',
                                        child: GestureDetector(
                                          onTap: () => cubit.changeTheme(i),
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                              milliseconds: 180,
                                            ),
                                            width: 34.r,
                                            height: 34.r,
                                            decoration: BoxDecoration(
                                              color: AppColors.accents[i],
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: state.themeIndex == i
                                                    ? colors.onSurface
                                                    : Colors.transparent,
                                                width: 2.2,
                                              ),
                                            ),
                                            child: state.themeIndex == i
                                                ? Icon(
                                                    Icons.check_rounded,
                                                    size: 18.r,
                                                    color: Colors.white,
                                                  )
                                                : null,
                                          ),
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
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SettingsSummaryHero extends StatefulWidget {
  const _SettingsSummaryHero({
    required this.isDarkMode,
    required this.notificationsOn,
    required this.languageName,
  });

  final bool isDarkMode;
  final bool notificationsOn;
  final String languageName;

  @override
  State<_SettingsSummaryHero> createState() => _SettingsSummaryHeroState();
}

class _SettingsSummaryHeroState extends State<_SettingsSummaryHero>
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
    final hero = AppHeroPalette.of(
      context,
      accentOverride: widget.isDarkMode ? const Color(0xFF5B5CE6) : null,
    );

    return AppHeroSurface(
      radius: 26,
      accentOverride: widget.isDarkMode ? const Color(0xFF5B5CE6) : null,
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Row(
          children: [
            SizedBox(
              width: 64.r,
              height: 64.r,
              child: AnimatedBuilder(
                animation: _orbit,
                builder: (context, child) => Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(64.r, 64.r),
                      painter: _SettingsOrbitPainter(
                        phase: _orbit.value * math.pi * 2,
                        color: hero.orbitPrimary,
                      ),
                    ),
                    child!,
                  ],
                ),
                child: Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: hero.medallionGradient,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    transitionBuilder: (child, anim) => RotationTransition(
                      turns: anim,
                      child: ScaleTransition(scale: anim, child: child),
                    ),
                    child: Icon(
                      widget.isDarkMode
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      key: ValueKey(widget.isDarkMode),
                      size: 22.r,
                      color: hero.onMedallion,
                    ),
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
                      'YOUR EXPERIENCE',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: hero.chipFg,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.85,
                      ),
                    ),
                  ),
                  6.verticalSpace,
                  AppText(
                    widget.isDarkMode ? 'Dark Mode On' : 'Light Mode On',
                    style: AppTextStyles.titleLarge(
                      context,
                    ).copyWith(color: hero.onHero, fontWeight: FontWeight.w900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  6.verticalSpace,
                  Wrap(
                    spacing: 6.w,
                    runSpacing: 4.h,
                    children: [
                      _MiniHeroChip(
                        label: widget.notificationsOn
                            ? 'Alerts On'
                            : 'Alerts Off',
                      ),
                      _MiniHeroChip(label: widget.languageName),
                    ],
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

class _MiniHeroChip extends StatelessWidget {
  const _MiniHeroChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.h).r,
      decoration: BoxDecoration(
        color: hero.chipBg,
        borderRadius: BorderRadius.circular(12).r,
        border: Border.all(color: hero.chipBorder),
      ),
      child: AppText(
        label,
        style: AppTextStyles.labelSmall(context).copyWith(
          color: hero.onHero,
          fontSize: 9.5.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _SettingsOrbitPainter extends CustomPainter {
  const _SettingsOrbitPainter({required this.phase, required this.color});
  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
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
  }

  @override
  bool shouldRepaint(covariant _SettingsOrbitPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}
