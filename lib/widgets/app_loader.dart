import 'package:bite_food_delivery/app/constants/app_assets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class AppLoader extends StatelessWidget {
  final double size;
  final bool repeat;
  final BoxFit fit;
  final bool centered;

  const AppLoader({
    super.key,
    this.size = 96,
    this.repeat = true,
    this.fit = BoxFit.contain,
    this.centered = true,
  });

  @override
  Widget build(BuildContext context) {
    final animation = Lottie.asset(
      AppAssets.loadingAnimation,
      width: size.r,
      height: size.r,
      fit: fit,
      repeat: repeat,
    );

    return centered ? Center(child: animation) : animation;
  }
}
