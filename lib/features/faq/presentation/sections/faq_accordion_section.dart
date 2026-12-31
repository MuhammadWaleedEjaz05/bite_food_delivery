import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/faq/presentation/widgets/faq_tile.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_choice_chip.dart';
import 'package:bite_food_delivery/widgets/app_staggered_entrance.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class FaqAccordionSection extends StatefulWidget {
  const FaqAccordionSection({super.key});

  @override
  State<FaqAccordionSection> createState() => _FaqAccordionSectionState();
}

class _FaqAccordionSectionState extends State<FaqAccordionSection> {
  int _selectedTab = 0; // 0: All, 1: Order, 2: Payments, 3: Delivery

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;

    final groups = [
      (
        title: t.order,
        accent: colors.primary,
        icon: Icons.receipt_long_rounded,
        items: [
          (
            q: t.howDoITrackMyOrder,
            a: 'You can track your order in real-time on the Track Order screen with live status updates.',
          ),
          (
            q: t.canICancelMyOrder,
            a: 'Orders can be cancelled before the restaurant begins cooking your meal.',
          ),
          (
            q: t.whatIfMyOrderIsDelayed,
            a: 'Contact our support line directly or reach out from the Track Order screen for assistance.',
          ),
        ],
      ),
      (
        title: t.payments,
        accent: const Color(0xFF5B5CE6),
        icon: Icons.credit_card_rounded,
        items: [
          (
            q: t.whatPaymentMethodsAreAccepted,
            a: 'We accept Cash on Delivery and Credit/Debit Cards via Stripe Payment Sheet.',
          ),
          (
            q: t.isItSafeToUseMyCreditdebitCardOnBite,
            a: 'Yes, card details are entered directly in Stripe Payment Sheet and are not stored on your device.',
          ),
          (
            q: t.whatShouldIDoIfAPaymentFails,
            a: 'If card verification fails, you can retry checkout or switch to Cash on Delivery.',
          ),
        ],
      ),
      (
        title: t.delivery,
        accent: const Color(0xFF00A854),
        icon: Icons.delivery_dining_rounded,
        items: [
          (
            q: t.whatAreYourDeliveryHours,
            a: 'Delivery availability depends on each restaurant’s live open status.',
          ),
          (
            q: t.doYouChargeADeliveryFee,
            a: 'Delivery fees are shown clearly on each restaurant and confirmed at checkout.',
          ),
          (
            q: t.doYouDeliverToMyLocation,
            a: 'Add your address to confirm coverage for kitchens near you.',
          ),
        ],
      ),
    ];

    final visibleGroups = _selectedTab == 0
        ? groups
        : [groups[_selectedTab - 1]];

    var animIndex = 0;
    return SliverPadding(
      padding: context.contentInsets(bottom: 32),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          HomeHeroEntrance(
            delayFraction: 0.16,
            offsetY: 14,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  AppChoiceChip(
                    label: 'All',
                    selected: _selectedTab == 0,
                    onTap: () => setState(() => _selectedTab = 0),
                  ),
                  8.horizontalSpace,
                  for (var i = 0; i < groups.length; i++) ...[
                    AppChoiceChip(
                      label: groups[i].title,
                      icon: groups[i].icon,
                      accentColor: groups[i].accent,
                      selected: _selectedTab == i + 1,
                      onTap: () => setState(() => _selectedTab = i + 1),
                    ),
                    if (i < groups.length - 1) 8.horizontalSpace,
                  ],
                ],
              ),
            ),
          ),
          18.verticalSpace,
          for (final group in visibleGroups) ...[
            Padding(
              padding: EdgeInsetsDirectional.only(start: 6.w, bottom: 10.h),
              child: Row(
                children: [
                  Container(
                    width: 6.r,
                    height: 6.r,
                    decoration: BoxDecoration(
                      color: group.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  7.horizontalSpace,
                  Flexible(
                    child: AppText(
                      group.title.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: group.accent,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            for (final f in group.items) ...[
              AppStaggeredEntrance(
                key: ValueKey('${_selectedTab}_${f.q}'),
                index: animIndex++,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: FaqTile(
                    question: f.q,
                    answer: f.a,
                    accentColor: group.accent,
                    leadingIcon: group.icon,
                  ),
                ),
              ),
            ],
            10.verticalSpace,
          ],
        ]),
      ),
    );
  }
}
