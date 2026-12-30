import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum HomeRestaurantFilter { all, topRated, fastest, lowFee }

class HomeFilterBar extends StatelessWidget {
  const HomeFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final HomeRestaurantFilter selected;
  final ValueChanged<HomeRestaurantFilter> onSelected;

  static const _items = [
    (HomeRestaurantFilter.all, 'All', Icons.auto_awesome_rounded),
    (HomeRestaurantFilter.topRated, 'Top Rated', Icons.star_rounded),
    (HomeRestaurantFilter.fastest, 'Fastest', Icons.bolt_rounded),
    (HomeRestaurantFilter.lowFee, 'Low Fee', Icons.delivery_dining_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      child: Row(
        children: [
          for (var i = 0; i < _items.length; i++) ...[
            _FilterPill(
              label: _items[i].$2,
              icon: _items[i].$3,
              active: selected == _items[i].$1,
              dark: dark,
              onTap: () => onSelected(_items[i].$1),
            ),
            if (i < _items.length - 1) 8.horizontalSpace,
          ],
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.icon,
    required this.active,
    required this.dark,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final bool dark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = active
        ? (dark ? Colors.white : const Color(0xFF141416))
        : context.appColors.surfaceContainerLow;
    final fg = active
        ? (dark ? const Color(0xFF141416) : Colors.white)
        : context.appColors.onSurfaceVariant;
    final border = active
        ? Colors.transparent
        : (dark
              ? Colors.white.withValues(alpha: 0.08)
              : context.appColors.outlineVariant.withValues(alpha: 0.55));

    return AppBouncingTap(
      onTap: onTap,
      pressedScale: 0.93,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.5.h).r,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(22).r,
          border: Border.all(color: border, width: 1.r),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.3 : 0.16),
                    blurRadius: 12.r,
                    offset: Offset(0, 4.h),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Icon(
                icon,
                key: ValueKey('${label}_$active'),
                size: 14.r,
                color: active && !dark
                    ? const Color(0xFFDFFF32)
                    : active
                    ? context.appColors.primary
                    : fg,
              ),
            ),
            5.horizontalSpace,
            AppText(
              label,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: fg,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                fontSize: 11.5.sp,
              ),
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
