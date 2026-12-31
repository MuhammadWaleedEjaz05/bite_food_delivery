import 'package:bite_food_delivery/features/app_update/domain/entity/app_update_entity.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:package_info_plus/package_info_plus.dart';

abstract interface class AppUpdateRemoteDatasource {
  Future<AppUpdateEntity> checkForUpdate();
}

class AppUpdateRemoteDatasourceImpl implements AppUpdateRemoteDatasource {
  final FirebaseRemoteConfig? _remoteConfig;

  const AppUpdateRemoteDatasourceImpl({FirebaseRemoteConfig? remoteConfig})
    : _remoteConfig = remoteConfig;

  Future<String> _getCurrentAppVersion() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      return packageInfo.version;
    } catch (_) {
      return '1.0.0';
    }
  }

  @override
  Future<AppUpdateEntity> checkForUpdate() async {
    final config = _remoteConfig ?? FirebaseRemoteConfig.instance;
    await config.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: const Duration(seconds: 10),
      ),
    );
    await config.fetchAndActivate();

    final latestVersion = config.getString('app_version').trim();
    final currentVersion = (await _getCurrentAppVersion()).trim();
    final resolvedVersion = latestVersion.isNotEmpty
        ? latestVersion
        : currentVersion;
    final updateUrl = config.getString('update_url');

    List<int>? parseVersionParts(String version) {
      final core = version.split('+').first.split('-').first.trim();
      if (core.isEmpty) return null;
      final parts = <int>[];
      for (final segment in core.split('.')) {
        final value = int.tryParse(segment);
        if (value == null) return null;
        parts.add(value);
      }
      return parts;
    }

    bool shouldUpdate() {
      final curParts = parseVersionParts(currentVersion);
      final latParts = parseVersionParts(resolvedVersion);
      if (curParts == null || latParts == null) {
        return currentVersion != resolvedVersion;
      }
      final maxLen = curParts.length > latParts.length
          ? curParts.length
          : latParts.length;
      for (var i = 0; i < maxLen; i++) {
        final cur = i < curParts.length ? curParts[i] : 0;
        final lat = i < latParts.length ? latParts[i] : 0;
        if (lat > cur) return true;
        if (lat < cur) return false;
      }
      return false;
    }

    return AppUpdateEntity(
      updateRequired: shouldUpdate(),
      latestVersion: resolvedVersion,
      updateUrl: updateUrl,
    );
  }
}
