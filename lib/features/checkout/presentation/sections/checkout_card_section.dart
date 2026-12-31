import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/features/checkout/bloc/cubit/checkout_cubit.dart';

class CheckoutCardSection extends StatelessWidget {
  const CheckoutCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CheckoutCubit>();
    final state = context.watch<CheckoutCubit>().state;
    final t = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;

    if ((!cubit.cardsAvailable && !state.cardPending) ||
        state.quote == null ||
        state.orderId != null) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    return SliverPadding(
      padding: context.contentInsets(bottom: 14),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.22,
          offsetY: 16,
          child: Container(
            padding: EdgeInsets.all(15.r),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(22).r,
              border: Border.all(
                color: dark
                    ? Colors.white.withValues(alpha: 0.08)
                    : colors.outlineVariant.withValues(alpha: 0.5),
                width: 1.r,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.credit_card_rounded,
                      size: 16.r,
                      color: colors.primary,
                    ),
                    6.horizontalSpace,
                    Expanded(
                      child: AppText(
                        'CARD PAYMENT',
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: colors.onSurfaceVariant,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.75,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 13.r,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ),
                12.verticalSpace,
                AppPrimaryButton(
                  label: state.cardPending ? t.resumeCardPayment : t.payByCard,
                  busy: state.busy,
                  backgroundColor: dark
                      ? Colors.white
                      : const Color(0xFF141416),
                  foregroundColor: dark
                      ? const Color(0xFF141416)
                      : Colors.white,
                  borderRadius: 22,
                  onTap: () => cubit.payCard(),
                ),
                if (state.cardPending) ...[
                  10.verticalSpace,
                  AppPrimaryButton(
                    label: t.cancelCardPayment,
                    backgroundColor: colors.surfaceContainerHighest,
                    foregroundColor: colors.onSurface,
                    borderRadius: 22,
                    onTap: state.busy
                        ? null
                        : () => cubit.payCard(cancel: true),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
