import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/core/models/coordinates.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_editor_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/map_location_cubit.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_map_picker.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

class AddressMapSection extends StatefulWidget {
  final LatLng? initialLocation;

  const AddressMapSection({super.key, this.initialLocation});

  @override
  State<AddressMapSection> createState() => _AddressMapSectionState();
}

class _AddressMapSectionState extends State<AddressMapSection> {
  static const _fallbackCenter = LatLng(31.5204, 74.3587);

  GoogleMapController? _controller;
  late LatLng _currentCenter;
  bool _isMoving = false;
  bool _awaitingMyLocation = false;

  @override
  void initState() {
    super.initState();
    _currentCenter = widget.initialLocation ?? _fallbackCenter;
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _onCameraMove(CameraPosition position) {
    _currentCenter = position.target;
    if (!_isMoving) {
      setState(() => _isMoving = true);
    }
  }

  void _onCameraIdle() {
    if (_isMoving) {
      setState(() => _isMoving = false);
      context.read<MapLocationCubit>().pickLocation(
        _currentCenter.latitude,
        _currentCenter.longitude,
      );
      context.read<AddressEditorCubit>().setLocation(
        Coordinates(_currentCenter.latitude, _currentCenter.longitude),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocListener<MapLocationCubit, MapLocationState>(
      listener: (context, state) {
        if (state is MapLocationPicked) {
          context.read<AddressEditorCubit>().updateFromLocationPick(
            latitude: state.latitude,
            longitude: state.longitude,
            street: state.street,
            city: state.city,
            zipCode: state.zipCode,
            country: state.country,
          );
        } else if (state is MapLocationLoaded &&
            state.latitude != null &&
            state.longitude != null &&
            (widget.initialLocation == null || _awaitingMyLocation)) {
          _awaitingMyLocation = false;
          final pos = LatLng(state.latitude!, state.longitude!);
          setState(() => _currentCenter = pos);
          _controller?.animateCamera(CameraUpdate.newLatLng(pos));
          context.read<AddressEditorCubit>().setLocation(
            Coordinates(pos.latitude, pos.longitude),
          );
        }
      },
      child: SliverPadding(
        padding: context.contentInsets(top: 10, bottom: 18),
        sliver: SliverToBoxAdapter(
          child: HomeHeroEntrance(
            delayFraction: 0.0,
            offsetY: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AddressMapPicker(
                  initialPosition: widget.initialLocation ?? _fallbackCenter,
                  currentPosition: _currentCenter,
                  onMapCreated: (c) => _controller = c,
                  onCameraMove: _onCameraMove,
                  onCameraIdle: _onCameraIdle,
                  onMyLocationTap: () {
                    _awaitingMyLocation = true;
                    context.read<MapLocationCubit>().getCurrentLocation();
                  },
                  isMoving: _isMoving,
                ),
                8.verticalSpace,
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 6.w),
                  child: Row(
                    children: [
                      Icon(
                        Icons.touch_app_rounded,
                        size: 13.r,
                        color: colors.onSurfaceVariant.withValues(alpha: 0.78),
                      ),
                      5.horizontalSpace,
                      Flexible(
                        child: AppText(
                          'Drag map to adjust pin, or type your address below',
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: colors.onSurfaceVariant.withValues(
                              alpha: 0.78,
                            ),
                            fontSize: 10.sp,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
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
