import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:material_ui/material_ui.dart';

export 'package:bite_food_delivery/app/themes/app_colors.dart'
    show AppPastelColors;

class AppTheme {
  AppTheme._();

  static const List<Color> accents = AppColors.accents;

  static ThemeData get light => build(brightness: Brightness.light);
  static ThemeData get dark => build(brightness: Brightness.dark);

  static ThemeData lightTheme({int accentIndex = 0}) =>
      build(brightness: Brightness.light, accentIndex: accentIndex);

  static ThemeData darkTheme({int accentIndex = 0}) =>
      build(brightness: Brightness.dark, accentIndex: accentIndex);

  static ThemeData build({
    required Brightness brightness,
    int accentIndex = 0,
  }) {
    final scheme = AppColors.scheme(
      brightness: brightness,
      accentIndex: accentIndex,
    );
    final base = ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: 'Sen',
    );
    final text = base.textTheme
        .merge(AppTextStyles.styles)
        .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);
    return base.copyWith(
      textTheme: text,
      scaffoldBackgroundColor: scheme.surface,
    );
  }
}
