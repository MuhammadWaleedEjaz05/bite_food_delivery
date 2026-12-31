import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_editor_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/map_location_cubit.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/presentation/sections/address_editor_header_section.dart';
import 'package:bite_food_delivery/features/addresses/presentation/sections/address_form_section.dart';
import 'package:bite_food_delivery/features/addresses/presentation/sections/address_label_section.dart';
import 'package:bite_food_delivery/features/addresses/presentation/sections/address_map_section.dart';
import 'package:bite_food_delivery/features/addresses/presentation/sections/address_save_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

class UpdateAddressScreen extends StatefulWidget {
  final AddressEntity? address;

  const UpdateAddressScreen({super.key, this.address});

  @override
  State<UpdateAddressScreen> createState() => _UpdateAddressScreenState();
}

class _UpdateAddressScreenState extends State<UpdateAddressScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final next = _scrollController.offset.clamp(0.0, 500.0);
    if ((next - _scrollOffset.value).abs() > 0.5) {
      _scrollOffset.value = next;
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveAddress =
        widget.address ??
        (ModalRoute.of(context)?.settings.arguments as AddressEntity?);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MapLocationCubit()),
        BlocProvider(
          create: (_) => AddressEditorCubit(initialAddress: effectiveAddress),
        ),
      ],
      child: Scaffold(
        extendBody: true,
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: HomeAmbientBackdrop(scrollOffset: _scrollOffset),
            ),
            SafeArea(
              bottom: false,
              child: CustomScrollView(
                key: const PageStorageKey('update_address'),
                controller: _scrollController,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  AddressEditorHeaderSection(
                    isUpdate: true,
                    scrollOffset: _scrollOffset,
                  ),
                  AddressMapSection(
                    initialLocation: effectiveAddress?.location == null
                        ? null
                        : LatLng(
                            effectiveAddress!.location!.latitude,
                            effectiveAddress.location!.longitude,
                          ),
                  ),
                  AddressFormSection(
                    isUpdate: true,
                    initialAddress: effectiveAddress,
                  ),
                  AddressLabelSection(initialLabel: effectiveAddress?.label),
                  const SliverToBoxAdapter(child: SizedBox(height: 112)),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: AddressSaveSection(
          isUpdate: true,
          addressId: effectiveAddress?.addressID,
        ),
      ),
    );
  }
}
