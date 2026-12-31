import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/settings/data/models/app_settings_model.dart';

abstract interface class SettingsLocalDatasource {
  Future<AppSettingsModel> getSettings();
  Future<void> updateSettings(AppSettingsModel settings);
}

class SettingsLocalDatasourceImpl implements SettingsLocalDatasource {
  final StorageHelper _storageHelper;

  const SettingsLocalDatasourceImpl(this._storageHelper);

  @override
  Future<AppSettingsModel> getSettings() async {
    final themeMode = await _storageHelper.getThemeMode();
    final languageCode = await _storageHelper.getLocale();
    final notifications = await _storageHelper.getNotificationsEnabled();
    final themeIndex = await _storageHelper.getThemeIndex();
    return AppSettingsModel(
      isDarkMode: themeMode == 'dark',
      languageCode: languageCode.isEmpty ? 'en' : languageCode,
      areNotificationsEnabled: notifications,
      themeIndex: themeIndex,
    );
  }

  @override
  Future<void> updateSettings(AppSettingsModel settings) async {
    await _storageHelper.setThemeMode(settings.isDarkMode ? 'dark' : 'light');
    await _storageHelper.setLocale(settings.languageCode);
    await _storageHelper.setNotificationsEnabled(
      settings.areNotificationsEnabled,
    );
    await _storageHelper.setThemeIndex(settings.themeIndex);
  }
}
