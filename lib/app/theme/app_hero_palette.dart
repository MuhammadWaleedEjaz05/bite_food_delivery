import 'package:material_ui/material_ui.dart';

/// Theme-aware, banding-free hero card palette driven smoothly by the active
/// [ColorScheme.primary] accent and light/dark [Brightness].
///
/// Replaces hardcoded obsidian (`#111116`) boxes and fluorescent lime pills so
/// every hero banner, chip, medallion, and CTA harmonizes with all 7 app themes.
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

    // Light mode: lush, smooth brand-tinted gradient — zero harsh black, zero banding.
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
