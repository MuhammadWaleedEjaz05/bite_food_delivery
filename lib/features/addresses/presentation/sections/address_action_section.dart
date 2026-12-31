import 'dart:ui';
import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressActionSection extends StatelessWidget {
  const AddressActionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            color: context.appColors.surface.withValues(
              alpha: dark ? 0.86 : 0.90,
            ),
            border: Border(
              top: BorderSide(
                color: context.appColors.outlineVariant.withValues(
                  alpha: dark ? 0.35 : 0.45,
                ),
                width: 0.9,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: dark ? 0.34 : 0.08),
                blurRadius: 18.r,
                offset: Offset(0, -6.h),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: context.contentInsets(top: 12, bottom: 12),
              child: HomeShimmerSweep(
                radius: 26,
                intensity: 0.32,
                child: AppPrimaryButton(
                  label: AppLocalizations.of(context)!.addAddress,
                  borderRadius: 26,
                  onTap: () =>
                      AppNavigation.push(context, '/add_address_screen'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
