import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_editor_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_editor_state.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_label_chip.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressLabelSection extends StatelessWidget {
  final String? initialLabel;

  const AddressLabelSection({super.key, this.initialLabel});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final labels = [t.home, t.work, t.other];
    final cubit = context.read<AddressEditorCubit>();

    return SliverPadding(
      padding: context.contentInsets(bottom: 24),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.22,
          offsetY: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(start: 6.w, bottom: 8.h),
                child: AppText(
                  'SAVE AS',
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(22).r,
                  border: Border.all(
                    color: dark
                        ? Colors.white.withValues(alpha: 0.08)
                        : colors.outlineVariant.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: BlocBuilder<AddressEditorCubit, AddressEditorState>(
                  buildWhen: (prev, curr) => prev.label != curr.label,
                  builder: (context, state) => Wrap(
                    spacing: 10.w,
                    runSpacing: 10.h,
                    children: [
                      for (final l in labels)
                        AddressLabelChip(
                          label: l,
                          isSelected:
                              state.label.toLowerCase() == l.toLowerCase(),
                          onSelected: () => cubit.setLabel(l),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
