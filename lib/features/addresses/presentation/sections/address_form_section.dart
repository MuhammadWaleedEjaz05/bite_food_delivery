import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_editor_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_editor_state.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_text_field.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressFormSection extends StatefulWidget {
  final bool isUpdate;
  final AddressEntity? initialAddress;

  const AddressFormSection({
    super.key,
    required this.isUpdate,
    this.initialAddress,
  });

  @override
  State<AddressFormSection> createState() => _AddressFormSectionState();
}

class _AddressFormSectionState extends State<AddressFormSection> {
  late final TextEditingController _streetController;
  late final TextEditingController _cityController;
  late final TextEditingController _zipController;
  late final TextEditingController _countryController;

  @override
  void initState() {
    super.initState();
    final a = widget.initialAddress;
    _streetController = TextEditingController(text: a?.street ?? '');
    _cityController = TextEditingController(text: a?.city ?? '');
    _zipController = TextEditingController(text: a?.zipCode ?? '');
    _countryController = TextEditingController(text: a?.country ?? '');
  }

  @override
  void dispose() {
    _streetController.dispose();
    _cityController.dispose();
    _zipController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cubit = context.read<AddressEditorCubit>();
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    return BlocListener<AddressEditorCubit, AddressEditorState>(
      listenWhen: (prev, curr) =>
          prev.street != curr.street ||
          prev.city != curr.city ||
          prev.zipCode != curr.zipCode ||
          prev.country != curr.country,
      listener: (context, state) {
        if (_streetController.text != state.street) {
          _streetController.text = state.street;
        }
        if (_cityController.text != state.city) {
          _cityController.text = state.city;
        }
        if (_zipController.text != state.zipCode) {
          _zipController.text = state.zipCode;
        }
        if (_countryController.text != state.country) {
          _countryController.text = state.country;
        }
      },
      child: SliverPadding(
        padding: context.contentInsets(bottom: 16),
        sliver: SliverToBoxAdapter(
          child: HomeHeroEntrance(
            delayFraction: 0.12,
            offsetY: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 6.w, bottom: 8.h),
                  child: AppText(
                    'ADDRESS DETAILS',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: colors.onSurfaceVariant,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(24).r,
                    border: Border.all(
                      color: dark
                          ? Colors.white.withValues(alpha: 0.08)
                          : colors.outlineVariant.withValues(alpha: 0.5),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: dark ? 0.26 : 0.04,
                        ),
                        blurRadius: 14.r,
                        offset: Offset(0, 5.h),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AddressTextField(
                        label: t.street,
                        hintText: t.enterStreet,
                        controller: _streetController,
                        prefixIcon: const Icon(Icons.signpost_outlined),
                        onChanged: cubit.setStreet,
                      ),
                      14.verticalSpace,
                      if (largeText) ...[
                        AddressTextField(
                          label: t.city,
                          hintText: t.enterCity,
                          controller: _cityController,
                          prefixIcon: const Icon(Icons.location_city_outlined),
                          onChanged: cubit.setCity,
                        ),
                        14.verticalSpace,
                        AddressTextField(
                          label: t.zipCode,
                          hintText: 'ZIP code',
                          controller: _zipController,
                          prefixIcon: const Icon(Icons.numbers_outlined),
                          keyboardType: TextInputType.number,
                          onChanged: cubit.setZipCode,
                        ),
                      ] else
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: AddressTextField(
                                label: t.city,
                                hintText: t.enterCity,
                                controller: _cityController,
                                prefixIcon: const Icon(
                                  Icons.location_city_outlined,
                                ),
                                onChanged: cubit.setCity,
                              ),
                            ),
                            12.horizontalSpace,
                            Expanded(
                              child: AddressTextField(
                                label: t.zipCode,
                                hintText: 'ZIP code',
                                controller: _zipController,
                                prefixIcon: const Icon(Icons.numbers_outlined),
                                keyboardType: TextInputType.number,
                                onChanged: cubit.setZipCode,
                              ),
                            ),
                          ],
                        ),
                      14.verticalSpace,
                      AddressTextField(
                        label: t.country,
                        hintText: t.enterCountry,
                        controller: _countryController,
                        prefixIcon: const Icon(Icons.public_outlined),
                        onChanged: cubit.setCountry,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
