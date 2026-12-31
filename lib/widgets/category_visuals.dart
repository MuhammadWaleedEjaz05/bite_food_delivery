import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class CategoryVisual {
  const CategoryVisual({
    required this.icon,
    required this.lightBg,
    required this.darkBg,
    required this.accent,
  });

  final IconData icon;
  final Color lightBg;
  final Color darkBg;
  final Color accent;
}

CategoryVisual categoryVisualFor(String rawName) {
  final n = rawName.trim().toLowerCase();
  if (n.contains('burger') || n.contains('patty')) {
    return const CategoryVisual(
      icon: Icons.lunch_dining_rounded,
      lightBg: AppPastelColors.butter,
      darkBg: Color(0xFF2D2615),
      accent: Color(0xFFE67E00),
    );
  }
  if (n.contains('pizza') || n.contains('italian') || n.contains('pasta')) {
    return const CategoryVisual(
      icon: Icons.local_pizza_rounded,
      lightBg: AppPastelColors.peach,
      darkBg: Color(0xFF2F1D19),
      accent: Color(0xFFE84122),
    );
  }
  if (n.contains('chinese') ||
      n.contains('noodle') ||
      n.contains('asian') ||
      n.contains('ramen') ||
      n.contains('sushi') ||
      n.contains('thai')) {
    return const CategoryVisual(
      icon: Icons.ramen_dining_rounded,
      lightBg: AppPastelColors.rose,
      darkBg: Color(0xFF2E1B24),
      accent: Color(0xFFD82D65),
    );
  }
  if (n.contains('dessert') ||
      n.contains('desert') ||
      n.contains('sweet') ||
      n.contains('ice') ||
      n.contains('cake') ||
      n.contains('donut')) {
    return const CategoryVisual(
      icon: Icons.icecream_rounded,
      lightBg: AppPastelColors.lavender,
      darkBg: Color(0xFF261C33),
      accent: Color(0xFF7B3FE4),
    );
  }
  if (n.contains('fast') || n.contains('fries') || n.contains('snack')) {
    return const CategoryVisual(
      icon: Icons.fastfood_rounded,
      lightBg: AppPastelColors.butter,
      darkBg: Color(0xFF2B2214),
      accent: Color(0xFFEF6C00),
    );
  }
  if (n.contains('biryani') ||
      n.contains('rice') ||
      n.contains('desi') ||
      n.contains('karahi') ||
      n.contains('curry') ||
      n.contains('pakistani') ||
      n.contains('indian')) {
    return const CategoryVisual(
      icon: Icons.rice_bowl_rounded,
      lightBg: AppPastelColors.peach,
      darkBg: Color(0xFF2C1E14),
      accent: Color(0xFFCC4E0E),
    );
  }
  if (n.contains('bbq') ||
      n.contains('grill') ||
      n.contains('kebab') ||
      n.contains('steak') ||
      n.contains('chicken')) {
    return const CategoryVisual(
      icon: Icons.outdoor_grill_rounded,
      lightBg: AppPastelColors.rose,
      darkBg: Color(0xFF2D1919),
      accent: Color(0xFFD32F2F),
    );
  }
  if (n.contains('drink') ||
      n.contains('coffee') ||
      n.contains('tea') ||
      n.contains('shake') ||
      n.contains('juice') ||
      n.contains('beverage')) {
    return const CategoryVisual(
      icon: Icons.local_cafe_rounded,
      lightBg: AppPastelColors.skyBlue,
      darkBg: Color(0xFF172433),
      accent: Color(0xFF1976D2),
    );
  }
  if (n.contains('bakery') ||
      n.contains('bread') ||
      n.contains('breakfast') ||
      n.contains('pastry')) {
    return const CategoryVisual(
      icon: Icons.bakery_dining_rounded,
      lightBg: AppPastelColors.butter,
      darkBg: Color(0xFF292118),
      accent: Color(0xFF8D5524),
    );
  }
  if (n.contains('healthy') ||
      n.contains('salad') ||
      n.contains('vegan') ||
      n.contains('veg')) {
    return const CategoryVisual(
      icon: Icons.eco_rounded,
      lightBg: AppPastelColors.mint,
      darkBg: Color(0xFF162A1E),
      accent: Color(0xFF2E7D32),
    );
  }
  if (n.contains('sea') || n.contains('fish') || n.contains('prawn')) {
    return const CategoryVisual(
      icon: Icons.set_meal_rounded,
      lightBg: AppPastelColors.teal,
      darkBg: Color(0xFF142A2B),
      accent: Color(0xFF00796B),
    );
  }
  if (n.contains('wrap') || n.contains('roll') || n.contains('sandwich')) {
    return const CategoryVisual(
      icon: Icons.lunch_dining_outlined,
      lightBg: AppPastelColors.mint,
      darkBg: Color(0xFF182A20),
      accent: Color(0xFF388E3C),
    );
  }
  const palette = [
    CategoryVisual(
      icon: Icons.restaurant_menu_rounded,
      lightBg: AppPastelColors.peach,
      darkBg: Color(0xFF2B1C19),
      accent: Color(0xFFE64A19),
    ),
    CategoryVisual(
      icon: Icons.dining_rounded,
      lightBg: AppPastelColors.skyBlue,
      darkBg: Color(0xFF182433),
      accent: Color(0xFF1E88E5),
    ),
    CategoryVisual(
      icon: Icons.tapas_rounded,
      lightBg: AppPastelColors.lavender,
      darkBg: Color(0xFF251C32),
      accent: Color(0xFF8E24AA),
    ),
  ];
  return palette[n.hashCode.abs() % palette.length];
}
