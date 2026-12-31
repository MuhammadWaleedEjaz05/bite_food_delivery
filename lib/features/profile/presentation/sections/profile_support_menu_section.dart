import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_group.dart';
import 'package:bite_food_delivery/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileSupportMenuSection extends StatelessWidget {
  const ProfileSupportMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return SliverPadding(
      padding: context.contentInsets(bottom: 18),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.26,
          offsetY: 16,
          child: Column(
            children: [
              ProfileMenuGroup(
                title: 'Preferences & Help',
                children: [
                  ProfileMenuTile(
                    icon: Icons.help_outline_rounded,
                    iconColor: const Color(0xFF1E88E5),
                    title: t.faqs,
                    onTap: () => AppNavigation.push(context, '/faq_screen'),
                  ),
                  ProfileMenuTile(
                    icon: Icons.settings_outlined,
                    iconColor: const Color(0xFF607D8B),
                    title: t.settings,
                    onTap: () => AppNavigation.push(context, '/setting_screen'),
                  ),
                ],
              ),
              22.verticalSpace,
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 5.h,
                      ).r,
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(14).r,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.fastfood_rounded,
                            size: 14.r,
                            color: colors.primary,
                          ),
                          6.horizontalSpace,
                          Flexible(
                            child: AppText(
                              'Bite Food Delivery',
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    6.verticalSpace,
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 4.w,
                      children: [
                        AppText(
                          'Crafted with',
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: colors.onSurfaceVariant.withValues(
                              alpha: 0.72,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.favorite_rounded,
                          size: 12.r,
                          color: const Color(0xFFE53973),
                        ),
                        AppText(
                          'for food lovers',
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: colors.onSurfaceVariant.withValues(
                              alpha: 0.72,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
