import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextTheme get styles => TextTheme(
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
    bodyMedium: TextStyle(fontFamily: 'Sen', fontSize: 13.5.sp, height: 1.4),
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
  );

  static TextStyle headlineLarge(BuildContext c) =>
      Theme.of(c).textTheme.headlineLarge!;
  static TextStyle headlineMedium(BuildContext c) =>
      Theme.of(c).textTheme.headlineMedium!;
  static TextStyle headlineSmall(BuildContext c) =>
      Theme.of(c).textTheme.headlineSmall ??
      Theme.of(c).textTheme.headlineMedium!;

  static TextStyle titleLarge(BuildContext c) =>
      Theme.of(c).textTheme.titleLarge!;
  static TextStyle titleMedium(BuildContext c) =>
      Theme.of(c).textTheme.titleMedium!;
  static TextStyle titleSmall(BuildContext c) =>
      Theme.of(c).textTheme.titleSmall ?? Theme.of(c).textTheme.titleMedium!;

  static TextStyle bodyLarge(BuildContext c) =>
      Theme.of(c).textTheme.bodyLarge!;
  static TextStyle bodyMedium(BuildContext c) =>
      Theme.of(c).textTheme.bodyMedium!;
  static TextStyle bodySmall(BuildContext c) =>
      Theme.of(c).textTheme.bodySmall ?? Theme.of(c).textTheme.bodyMedium!;

  static TextStyle labelLarge(BuildContext c) =>
      Theme.of(c).textTheme.labelLarge!;
  static TextStyle labelMedium(BuildContext c) =>
      Theme.of(c).textTheme.labelMedium ?? Theme.of(c).textTheme.labelLarge!;
  static TextStyle labelSmall(BuildContext c) =>
      Theme.of(c).textTheme.labelSmall!;
}
