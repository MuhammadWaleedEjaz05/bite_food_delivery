import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

/// Raw palette values are confined to the theme definition.
abstract final class AppTheme {
  static const accents = [
    Color(0xFFFF4D22), // Vibrant Modern Food Delivery Vermilion-Coral
    Color(0xFF245DB2),
    Color(0xFF1E8449),
    Color(0xFF7746A5),
    Color(0xFFBF2F6E),
    Color(0xFF00857F),
    Color(0xFF4A51AA),
  ];

  static ThemeData lightTheme({int accentIndex = 0}) =>
      build(brightness: Brightness.light, accentIndex: accentIndex);

  static ThemeData darkTheme({int accentIndex = 0}) =>
      build(brightness: Brightness.dark, accentIndex: accentIndex);

  static ThemeData build({
    required Brightness brightness,
    int accentIndex = 0,
  }) {
    final index = accentIndex >= 0 && accentIndex < accents.length
        ? accentIndex
        : 0;
    final seed = accents[index];
    final dark = brightness == Brightness.dark;
    // Keep brand accents crisp and appetizing instead of Material 3's
    // desaturated seed-generated rust/muddy primaries.
    final primary = dark
        ? Color.lerp(seed, Colors.white, 0.14)!
        : Color.lerp(seed, Colors.black, 0.08)!;
    final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: brightness)
        .copyWith(
          primary: primary,
          onPrimary: Colors.white,
          primaryContainer: dark
              ? seed.withValues(alpha: 0.24)
              : Color.lerp(seed, Colors.white, 0.86)!,
          onPrimaryContainer: dark
              ? Color.lerp(seed, Colors.white, 0.72)!
              : Color.lerp(seed, Colors.black, 0.35)!,
          surface: dark ? const Color(0xFF0C0C10) : const Color(0xFFF6F6F9),
          surfaceContainerLow: dark
              ? const Color(0xFF16161E)
              : const Color(0xFFFFFFFF),
          surfaceContainerHighest: dark
              ? const Color(0xFF23232E)
              : const Color(0xFFECEEF3),
          outlineVariant: dark
              ? const Color(0xFF343442)
              : const Color(0xFFE0E2EA),
        );
    final base = ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: 'Sen',
    );
    final text = base.textTheme
        .copyWith(
          headlineLarge: TextStyle(
            fontFamily: 'Sen',
            fontSize: 28.sp,
            height: 1.08,
            letterSpacing: -0.7,
            fontWeight: FontWeight.w800,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'Sen',
            fontSize: 24.sp,
            height: 1.15,
            letterSpacing: -0.4,
            fontWeight: FontWeight.w800,
          ),
          titleLarge: TextStyle(
            fontFamily: 'Sen',
            fontSize: 19.sp,
            height: 1.25,
            letterSpacing: -0.35,
            fontWeight: FontWeight.w800,
          ),
          titleMedium: TextStyle(
            fontFamily: 'Sen',
            fontSize: 15.5.sp,
            height: 1.3,
            letterSpacing: -0.2,
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: TextStyle(fontFamily: 'Sen', fontSize: 15.sp, height: 1.5),
          bodyMedium: TextStyle(
            fontFamily: 'Sen',
            fontSize: 13.5.sp,
            height: 1.4,
          ),
          labelLarge: TextStyle(
            fontFamily: 'Sen',
            fontSize: 13.sp,
            height: 1.25,
            fontWeight: FontWeight.w700,
          ),
          labelMedium: TextStyle(
            fontFamily: 'Sen',
            fontSize: 12.sp,
            height: 1.25,
            fontWeight: FontWeight.w600,
          ),
          labelSmall: TextStyle(
            fontFamily: 'Sen',
            fontSize: 11.sp,
            height: 1.25,
            fontWeight: FontWeight.w600,
          ),
        )
        .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);
    return base.copyWith(
      textTheme: text,
      scaffoldBackgroundColor: scheme.surface,
    );
  }
}
