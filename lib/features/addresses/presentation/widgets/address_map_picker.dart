import 'dart:ui';
import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

class AddressMapPicker extends StatefulWidget {
  final LatLng initialPosition;
  final LatLng? currentPosition;
  final ValueChanged<GoogleMapController>? onMapCreated;
  final ValueChanged<CameraPosition>? onCameraMove;
  final VoidCallback? onCameraIdle;
  final VoidCallback? onMyLocationTap;
  final bool isMoving;

  const AddressMapPicker({
    super.key,
    required this.initialPosition,
    this.currentPosition,
    this.onMapCreated,
    this.onCameraMove,
    this.onCameraIdle,
    this.onMyLocationTap,
    this.isMoving = false,
  });

  @override
  State<AddressMapPicker> createState() => _AddressMapPickerState();
}

class _AddressMapPickerState extends State<AddressMapPicker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _pulse.repeat();
    } else if (!run && _running) {
      _running = false;
      _pulse
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final coords = widget.currentPosition ?? widget.initialPosition;
    final coordLabel =
        '${coords.latitude.toStringAsFixed(4)}, ${coords.longitude.toStringAsFixed(4)}';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(28).r,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.34 : 0.09),
            blurRadius: 18.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28).r,
        child: Container(
          width: double.infinity,
          height: 236.r,
          decoration: BoxDecoration(
            color: dark ? const Color(0xFF1A1A23) : const Color(0xFFE9EBF0),
            borderRadius: BorderRadius.circular(28).r,
            border: Border.all(
              color: dark
                  ? Colors.white.withValues(alpha: 0.12)
                  : colors.outlineVariant.withValues(alpha: 0.6),
              width: 1,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Clean standard Google Map with NO custom mapStyle JSON
              Positioned.fill(
                child: GoogleMap(
                  mapType: MapType.normal,
                  initialCameraPosition: CameraPosition(
                    target: widget.initialPosition,
                    zoom: 15,
                  ),
                  onMapCreated: widget.onMapCreated,
                  onCameraMove: widget.onCameraMove,
                  onCameraIdle: widget.onCameraIdle,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  compassEnabled: true,
                ),
              ),

              // Subtle top-left status pill
              Positioned(
                top: 12.r,
                left: 12.r,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20).r,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ).r,
                      decoration: BoxDecoration(
                        color: const Color(0xFF141416).withValues(alpha: 0.80),
                        borderRadius: BorderRadius.circular(20).r,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7.r,
                            height: 7.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: widget.isMoving
                                  ? Colors.orange
                                  : AppPastelColors.neonLime,
                            ),
                          ),
                          6.horizontalSpace,
                          Flexible(
                            child: AppText(
                              widget.isMoving ? 'MOVING PIN' : 'MAP PIN READY',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.labelSmall(context).copyWith(
                                color: Colors.white,
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.7,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Center pin with pulsing radar ring + spring lift
              IgnorePointer(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 22.h),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Expanding ground radar ring under pin base
                      Positioned(
                        bottom: -14.r,
                        child: AnimatedBuilder(
                          animation: _pulse,
                          builder: (context, _) {
                            final t = _pulse.value;
                            return Opacity(
                              opacity: widget.isMoving
                                  ? 0.0
                                  : ((1.0 - t) * 0.55).clamp(0.0, 0.55),
                              child: Transform.scale(
                                scale: 0.4 + t * 1.1,
                                child: Container(
                                  width: 44.r,
                                  height: 44.r,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: colors.primary,
                                      width: 2.0,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedOpacity(
                            opacity: widget.isMoving ? 0.0 : 1.0,
                            duration: const Duration(milliseconds: 180),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 11.w,
                                vertical: 4.h,
                              ).r,
                              decoration: BoxDecoration(
                                color: const Color(0xFF141416),
                                borderRadius: BorderRadius.circular(14).r,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.24),
                                    blurRadius: 8.r,
                                    offset: Offset(0, 3.h),
                                  ),
                                ],
                              ),
                              child: AppText(
                                'Deliver here',
                                style: AppTextStyles.labelSmall(context)
                                    .copyWith(
                                      color: AppPastelColors.neonLime,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 9.5.sp,
                                    ),
                              ),
                            ),
                          ),
                          3.verticalSpace,
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutBack,
                            transform: Matrix4.translationValues(
                              0,
                              widget.isMoving ? -14.h : 0,
                              0,
                            ),
                            child: Icon(
                              Icons.location_on_rounded,
                              size: 42.r,
                              color: colors.primary,
                            ),
                          ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOutCubic,
                            width: widget.isMoving ? 10.r : 18.r,
                            height: 5.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.elliptical(
                                  widget.isMoving ? 10.r : 18.r,
                                  5.h,
                                ),
                              ),
                              color: Colors.black.withValues(
                                alpha: widget.isMoving ? 0.16 : 0.36,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom-left live coordinates pill
              Positioned(
                bottom: 12.r,
                left: 12.r,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16).r,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ).r,
                      decoration: BoxDecoration(
                        color: const Color(0xFF141416).withValues(alpha: 0.78),
                        borderRadius: BorderRadius.circular(16).r,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.gps_fixed_rounded,
                            size: 12.r,
                            color: AppPastelColors.neonLime,
                          ),
                          5.horizontalSpace,
                          AppText(
                            coordLabel,
                            style: AppTextStyles.labelSmall(context).copyWith(
                              color: Colors.white,
                              fontSize: 9.5.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom-right elevated GPS recenter button
              if (widget.onMyLocationTap != null)
                Positioned(
                  bottom: 12.r,
                  right: 12.r,
                  child: AppBouncingTap(
                    onTap: widget.onMyLocationTap,
                    pressedScale: 0.9,
                    child: Container(
                      width: 42.r,
                      height: 42.r,
                      decoration: BoxDecoration(
                        color: const Color(0xFF141416),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppPastelColors.neonLime.withValues(
                            alpha: 0.45,
                          ),
                          width: 1.4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.28),
                            blurRadius: 10.r,
                            offset: Offset(0, 3.h),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.my_location_rounded,
                        size: 20.r,
                        color: AppPastelColors.neonLime,
                      ),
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
