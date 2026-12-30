import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

class AppFavoriteButton extends StatelessWidget {
  const AppFavoriteButton({
    super.key,
    required this.selected,
    required this.label,
    required this.onTap,
    this.unselectedColor,
  });

  final bool selected;
  final String label;
  final VoidCallback? onTap;
  final Color? unselectedColor;

  @override
  Widget build(BuildContext context) {
    final fallbackColor =
        unselectedColor ??
        IconTheme.of(context).color ??
        context.appColors.onSurfaceVariant;
    return IconButton(
      tooltip: label,
      isSelected: selected,
      onPressed: onTap,
      icon: Icon(
        Icons.favorite_border_rounded,
        color: fallbackColor,
        size: 21.r,
      ),
      selectedIcon: TweenAnimationBuilder<double>(
        key: ValueKey('fav_$selected'),
        tween: Tween<double>(begin: 0.62, end: 1.0),
        duration: const Duration(milliseconds: 340),
        curve: Curves.elasticOut,
        builder: (context, scale, child) =>
            Transform.scale(scale: scale, child: child),
        child: Icon(
          Icons.favorite_rounded,
          color: const Color(0xFFFF3B4E),
          size: 22.r,
        ),
      ),
    );
  }
}
