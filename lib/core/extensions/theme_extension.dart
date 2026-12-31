import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

extension ThemeExtension on BuildContext {
  ColorScheme get appColors => Theme.of(this).colorScheme;
  TextTheme get appTexts => Theme.of(this).textTheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get pastelMint => isDark ? const Color(0xFF192A20) : AppPastelColors.mint;

  Color get pastelSkyBlue =>
      isDark ? const Color(0xFF162534) : AppPastelColors.skyBlue;

  Color get pastelButter =>
      isDark ? const Color(0xFF2C2818) : AppPastelColors.butter;

  Color get pastelPeach =>
      isDark ? const Color(0xFF2E1F1A) : AppPastelColors.peach;
}
