import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';

class DiscoveryHeaderActions extends StatelessWidget {
  const DiscoveryHeaderActions({
    super.key,
    required this.savedOnly,
    required this.onTap,
  });

  final bool savedOnly;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 20.r),
      child: Center(
        child: AppBouncingTap(
          onTap: onTap,
          pressedScale: 0.9,
          child: Semantics(
            button: true,
            label: savedOnly
                ? AppLocalizations.of(context)!.cart
                : AppLocalizations.of(context)!.favorites,
            child: Tooltip(
              message: savedOnly
                  ? AppLocalizations.of(context)!.cart
                  : AppLocalizations.of(context)!.favorites,
              child: Container(
                width: 42.r,
                height: 42.r,
                decoration: BoxDecoration(
                  color: context.appColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14).r,
                  border: Border.all(
                    color: context.appColors.outlineVariant.withValues(
                      alpha: dark ? 0.35 : 0.55,
                    ),
                    width: 1.r,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: dark ? 0.28 : 0.05),
                      blurRadius: 10.r,
                      offset: Offset(0, 3.h),
                    ),
                  ],
                ),
                child: Icon(
                  savedOnly
                      ? Icons.shopping_bag_outlined
                      : Icons.favorite_border_rounded,
                  size: 20.r,
                  color: context.appColors.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
