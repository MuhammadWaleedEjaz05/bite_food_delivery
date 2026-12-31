import 'package:bite_food_delivery/app/themes/app_colors.dart';
import 'package:bite_food_delivery/features/splash/presentation/sections/splash_content_section.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: hero.baseColor,
        body: const SplashContentSection(),
      ),
    );
  }
}
