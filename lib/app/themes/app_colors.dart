import 'package:material_ui/material_ui.dart';

/// Soft pastel background tokens for cards, category stages & accents.
abstract final class AppPastelColors {
  static const neonLime = Color(0xFFDFFF32);
  static const warmCoral = Color(0xFFEE6445);
  static const blushPeach = Color(0xFFFFE0DD);
  static const pitchDark = Color(0xFF000000);
  static const charcoal = Color(0xFF141416);
  static const pureWhite = Color(0xFFFFFFFF);

  static const mint = Color(0xFFE6F6EC);
  static const skyBlue = Color(0xFFE5F1FE);
  static const butter = Color(0xFFFFF6DC);
  static const peach = Color(0xFFFFE7E1);
  static const lavender = Color(0xFFF1EAFE);
  static const rose = Color(0xFFFDE8EF);
  static const teal = Color(0xFFE2F5F4);
  static const darkNav = Color(0xFF141416);
  static const darkPill = Color(0xFF18181C);
  static const activePill = Color(0xFFFFFFFF);
}

/// Raw palette values and color schemes for light and dark themes.
class AppColors {
  AppColors._();

  static const List<Color> accents = [
    Color(0xFFFF4D22), // Vibrant Modern Food Delivery Vermilion-Coral
    Color(0xFF245DB2),
    Color(0xFF1E8449),
    Color(0xFF7746A5),
    Color(0xFFBF2F6E),
    Color(0xFF00857F),
    Color(0xFF4A51AA),
  ];

  static final ColorScheme light = scheme(brightness: Brightness.light);
  static final ColorScheme dark = scheme(brightness: Brightness.dark);

  static ColorScheme scheme({
    required Brightness brightness,
    int accentIndex = 0,
  }) {
    final index = accentIndex >= 0 && accentIndex < accents.length
        ? accentIndex
        : 0;
    final seed = accents[index];
    final isDark = brightness == Brightness.dark;
    // Keep brand accents crisp and appetizing instead of Material 3's
    // desaturated seed-generated rust/muddy primaries.
    final primary = isDark
        ? Color.lerp(seed, Colors.white, 0.14)!
        : Color.lerp(seed, Colors.black, 0.08)!;
    return ColorScheme.fromSeed(seedColor: seed, brightness: brightness)
        .copyWith(
          primary: primary,
          onPrimary: Colors.white,
          primaryContainer: isDark
              ? seed.withValues(alpha: 0.24)
              : Color.lerp(seed, Colors.white, 0.86)!,
          onPrimaryContainer: isDark
              ? Color.lerp(seed, Colors.white, 0.72)!
              : Color.lerp(seed, Colors.black, 0.35)!,
          surface: isDark ? const Color(0xFF0C0C10) : const Color(0xFFF6F6F9),
          surfaceContainerLow: isDark
              ? const Color(0xFF16161E)
              : const Color(0xFFFFFFFF),
          surfaceContainerHighest: isDark
              ? const Color(0xFF23232E)
              : const Color(0xFFECEEF3),
          outlineVariant: isDark
              ? const Color(0xFF343442)
              : const Color(0xFFE0E2EA),
        );
  }
}

/// Theme-aware, banding-free hero card palette driven smoothly by the active
/// [ColorScheme.primary] accent and light/dark [Brightness].
class AppHeroPalette {
  const AppHeroPalette({
    required this.isDark,
    required this.primary,
    required this.baseColor,
    required this.gradient,
    required this.borderColor,
    required this.shadowColor,
    required this.sheenGradient,
    required this.onHero,
    required this.onHeroMuted,
    required this.divider,
    required this.chipBg,
    required this.chipBorder,
    required this.chipFg,
    required this.dotColor,
    required this.ctaBg,
    required this.ctaFg,
    required this.orbitPrimary,
    required this.orbitSecondary,
    required this.medallionGradient,
    required this.onMedallion,
    required this.trackBg,
    required this.trackFill,
    required this.secondaryButtonBg,
    required this.secondaryButtonBorder,
  });

  final bool isDark;
  final Color primary;
  final Color baseColor;
  final LinearGradient gradient;
  final Color borderColor;
  final Color shadowColor;
  final LinearGradient sheenGradient;
  final Color onHero;
  final Color onHeroMuted;
  final Color divider;
  final Color chipBg;
  final Color chipBorder;
  final Color chipFg;
  final Color dotColor;
  final Color ctaBg;
  final Color ctaFg;
  final Color orbitPrimary;
  final Color orbitSecondary;
  final List<Color> medallionGradient;
  final Color onMedallion;
  final Color trackBg;
  final Color trackFill;
  final Color secondaryButtonBg;
  final Color secondaryButtonBorder;

  factory AppHeroPalette.of(BuildContext context, {Color? accentOverride}) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final primary = accentOverride ?? theme.colorScheme.primary;

    if (dark) {
      final topLeft = Color.lerp(primary, const Color(0xFF20202C), 0.72)!;
      final bottomRight = Color.lerp(primary, const Color(0xFF13131B), 0.88)!;
      final softAccent = Color.lerp(primary, Colors.white, 0.42)!;

      return AppHeroPalette(
        isDark: true,
        primary: primary,
        baseColor: bottomRight,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [topLeft, bottomRight],
        ),
        borderColor: primary.withValues(alpha: 0.30),
        shadowColor: Colors.black.withValues(alpha: 0.36),
        sheenGradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            primary.withValues(alpha: 0.14),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.12),
          ],
          stops: const [0.0, 0.55, 1.0],
        ),
        onHero: Colors.white,
        onHeroMuted: Colors.white.withValues(alpha: 0.76),
        divider: Colors.white.withValues(alpha: 0.11),
        chipBg: primary.withValues(alpha: 0.18),
        chipBorder: primary.withValues(alpha: 0.36),
        chipFg: softAccent,
        dotColor: softAccent,
        ctaBg: primary,
        ctaFg: Colors.white,
        orbitPrimary: softAccent.withValues(alpha: 0.58),
        orbitSecondary: Colors.white.withValues(alpha: 0.24),
        medallionGradient: [Color.lerp(primary, Colors.white, 0.12)!, primary],
        onMedallion: Colors.white,
        trackBg: Colors.white.withValues(alpha: 0.14),
        trackFill: softAccent,
        secondaryButtonBg: Colors.white.withValues(alpha: 0.08),
        secondaryButtonBorder: Colors.white.withValues(alpha: 0.24),
      );
    }

    final topLeft = Color.lerp(primary, Colors.white, 0.06)!;
    final bottomRight = Color.lerp(primary, const Color(0xFF1A1418), 0.26)!;
    final deepPrimary = Color.lerp(primary, Colors.black, 0.18)!;

    return AppHeroPalette(
      isDark: false,
      primary: primary,
      baseColor: bottomRight,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [topLeft, bottomRight],
      ),
      borderColor: Colors.white.withValues(alpha: 0.22),
      shadowColor: primary.withValues(alpha: 0.24),
      sheenGradient: LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          Colors.white.withValues(alpha: 0.16),
          Colors.transparent,
          Colors.black.withValues(alpha: 0.08),
        ],
        stops: const [0.0, 0.55, 1.0],
      ),
      onHero: Colors.white,
      onHeroMuted: Colors.white.withValues(alpha: 0.86),
      divider: Colors.white.withValues(alpha: 0.22),
      chipBg: Colors.white.withValues(alpha: 0.20),
      chipBorder: Colors.white.withValues(alpha: 0.30),
      chipFg: Colors.white,
      dotColor: Colors.white,
      ctaBg: Colors.white,
      ctaFg: deepPrimary,
      orbitPrimary: Colors.white.withValues(alpha: 0.65),
      orbitSecondary: Colors.white.withValues(alpha: 0.28),
      medallionGradient: [
        Colors.white,
        Color.lerp(primary, Colors.white, 0.86)!,
      ],
      onMedallion: deepPrimary,
      trackBg: Colors.white.withValues(alpha: 0.24),
      trackFill: Colors.white,
      secondaryButtonBg: Colors.white.withValues(alpha: 0.16),
      secondaryButtonBorder: Colors.white.withValues(alpha: 0.42),
    );
  }
}

/// Reusable smooth, banding-free hero card frame using [AppHeroPalette].
class AppHeroSurface extends StatelessWidget {
  const AppHeroSurface({
    super.key,
    required this.child,
    this.radius = 28,
    this.accentOverride,
  });

  final Widget child;
  final double radius;
  final Color? accentOverride;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context, accentOverride: accentOverride);
    final br = BorderRadius.circular(radius);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: hero.baseColor,
        borderRadius: br,
        boxShadow: [
          BoxShadow(
            color: hero.shadowColor,
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: br,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: hero.gradient,
            borderRadius: br,
            border: Border.all(color: hero.borderColor, width: 1.0),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: hero.sheenGradient),
            child: child,
          ),
        ),
      ),
    );
  }
}
