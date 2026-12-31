import 'package:bite_food_delivery/widgets/app_loader.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSliverRefreshControl extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Duration minDuration;
  final double loaderSize;
  final double refreshTriggerPullDistance;
  final double refreshIndicatorExtent;

  const CustomSliverRefreshControl({
    super.key,
    required this.onRefresh,
    this.minDuration = const Duration(milliseconds: 1400),
    this.loaderSize = 56,
    this.refreshTriggerPullDistance = 100,
    this.refreshIndicatorExtent = 72,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoSliverRefreshControl(
      refreshTriggerPullDistance: refreshTriggerPullDistance.h,
      refreshIndicatorExtent: refreshIndicatorExtent.h,
      onRefresh: () async {
        await Future.wait<void>([
          onRefresh(),
          Future<void>.delayed(minDuration),
        ]);
      },
      builder:
          (
            BuildContext context,
            RefreshIndicatorMode refreshState,
            double pulledExtent,
            double triggerPullDistance,
            double indicatorExtent,
          ) {
            final double progress = triggerPullDistance > 0
                ? (pulledExtent / triggerPullDistance).clamp(0.0, 1.0)
                : 0.0;
            final bool isActive =
                refreshState == RefreshIndicatorMode.refresh ||
                refreshState == RefreshIndicatorMode.armed;
            final double opacity = isActive ? 1.0 : progress;
            final double scale = isActive ? 1.0 : (0.65 + (0.35 * progress));

            return SizedBox(
              height: pulledExtent,
              child: ClipRect(
                child: Align(
                  alignment: Alignment.center,
                  child: Opacity(
                    opacity: opacity,
                    child: Transform.scale(
                      scale: scale,
                      child: AppLoader(
                        size: loaderSize,
                        repeat:
                            refreshState == RefreshIndicatorMode.refresh ||
                            refreshState == RefreshIndicatorMode.armed,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
    );
  }
}
