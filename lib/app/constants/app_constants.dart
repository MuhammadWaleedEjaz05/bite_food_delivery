import 'package:package_info_plus/package_info_plus.dart';

class AppConstants {
  AppConstants._();

  static const String appName = 'Bite';
  static const String appDescription = 'Food Delivery';
  static String version = '1.0.0';
  static String fullVersion = 'v1.0.0+1';

  static Future<void> init() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      version = packageInfo.version;
      fullVersion = 'v${packageInfo.version}+${packageInfo.buildNumber}';
    } catch (_) {
      version = '1.0.0';
      fullVersion = 'Version info not available';
    }
  }
}
