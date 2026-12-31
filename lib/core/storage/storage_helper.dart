import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Unified key-value storage wrapper matching PitchCommands' `StorageHelper`.
///
/// Sensitive tokens live in [FlutterSecureStorage]; non-secret preferences live
/// in [SharedPreferences] so existing user data and mock tests stay compatible.
class StorageHelper {
  StorageHelper({
    SharedPreferences? preferences,
    FlutterSecureStorage? secureStorage,
  }) : _preferences = preferences,
       _secureStorage = secureStorage ?? const FlutterSecureStorage();

  SharedPreferences? _preferences;
  final FlutterSecureStorage _secureStorage;

  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _themeModeKey = 'theme_mode';
  static const String _isDarkModeKey = 'isDarkMode';
  static const String _themeIndexKey = 'themeIndex';
  static const String _localeKey = 'languageCode';
  static const String _notificationsEnabledKey = 'areNotificationsEnabled';
  static const String _isFirstTimeLaunchedKey = 'isFirstTimeLaunched';
  static const String _selectedAddressIdKey = 'selected_address_id';
  static const String _activeOrderKey = 'active_order';
  static const String _rememberMeBoolKey = 'rememberMeBool';
  static const String _rememberMeEmailKey = 'rememberMeEmail';
  static const String _legacyRememberMePasswordKey = 'rememberMePassword';

  Future<SharedPreferences> _prefs() async {
    return _preferences ??= await SharedPreferences.getInstance();
  }

  Future<void> init() async {
    final prefs = await _prefs();
    await prefs.remove(_legacyRememberMePasswordKey);
  }

  // -------------------- Secure Tokens --------------------

  Future<void> setAccessToken(String accessToken) =>
      _secureStorage.write(key: _accessTokenKey, value: accessToken);

  Future<String> getAccessToken() async =>
      await _secureStorage.read(key: _accessTokenKey) ?? '';

  Future<void> setRefreshToken(String refreshToken) =>
      _secureStorage.write(key: _refreshTokenKey, value: refreshToken);

  Future<String> getRefreshToken() async =>
      await _secureStorage.read(key: _refreshTokenKey) ?? '';

  // -------------------- Theme --------------------

  Future<void> setThemeMode(String themeMode) async {
    final prefs = await _prefs();
    await prefs.setString(_themeModeKey, themeMode);
    if (themeMode == 'dark') {
      await prefs.setBool(_isDarkModeKey, true);
    } else if (themeMode == 'light') {
      await prefs.setBool(_isDarkModeKey, false);
    }
  }

  Future<String> getThemeMode() async {
    final prefs = await _prefs();
    final saved = prefs.getString(_themeModeKey);
    if (saved != null && saved.isNotEmpty) return saved;
    final legacyDark = prefs.getBool(_isDarkModeKey);
    if (legacyDark == null) return '';
    return legacyDark ? 'dark' : 'light';
  }

  Future<void> setThemeIndex(int index) async {
    final prefs = await _prefs();
    await prefs.setInt(_themeIndexKey, index);
  }

  Future<int> getThemeIndex() async {
    final prefs = await _prefs();
    return prefs.getInt(_themeIndexKey) ?? 0;
  }

  String getThemeModeSync() {
    final prefs = _preferences;
    if (prefs == null) return '';
    final saved = prefs.getString(_themeModeKey);
    if (saved != null && saved.isNotEmpty) return saved;
    final legacyDark = prefs.getBool(_isDarkModeKey);
    if (legacyDark == null) return '';
    return legacyDark ? 'dark' : 'light';
  }

  int getThemeIndexSync() => _preferences?.getInt(_themeIndexKey) ?? 0;

  // -------------------- Locale --------------------

  Future<void> setLocale(String localeCode) async {
    final prefs = await _prefs();
    await prefs.setString(_localeKey, localeCode);
  }

  Future<String> getLocale() async {
    final prefs = await _prefs();
    return prefs.getString(_localeKey) ?? '';
  }

  String getLocaleSync() => _preferences?.getString(_localeKey) ?? '';

  // -------------------- Onboarding --------------------

  Future<void> setOnboardingCompleted(bool completed) async {
    final prefs = await _prefs();
    // Existing app semantics: `isFirstTimeLaunched == false` means completed.
    await prefs.setBool(_isFirstTimeLaunchedKey, !completed);
  }

  Future<bool> getOnboardingCompleted() async {
    final prefs = await _prefs();
    final isFirstTime = prefs.getBool(_isFirstTimeLaunchedKey);
    return isFirstTime == false;
  }

  // -------------------- Notifications --------------------

  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await _prefs();
    await prefs.setBool(_notificationsEnabledKey, enabled);
  }

  Future<bool> getNotificationsEnabled() async {
    final prefs = await _prefs();
    return prefs.getBool(_notificationsEnabledKey) ?? true;
  }

  bool getNotificationsEnabledSync() =>
      _preferences?.getBool(_notificationsEnabledKey) ?? true;

  // -------------------- Address & Order Cache --------------------

  Future<void> setSelectedAddressId(String? id) async {
    final prefs = await _prefs();
    if (id == null || id.isEmpty) {
      await prefs.remove(_selectedAddressIdKey);
    } else {
      await prefs.setString(_selectedAddressIdKey, id);
    }
  }

  Future<String?> getSelectedAddressId() async {
    final prefs = await _prefs();
    return prefs.getString(_selectedAddressIdKey);
  }

  Future<void> setActiveOrderJson(String? json) async {
    final prefs = await _prefs();
    if (json == null || json.isEmpty) {
      await prefs.remove(_activeOrderKey);
    } else {
      await prefs.setString(_activeOrderKey, json);
    }
  }

  Future<String?> getActiveOrderJson() async {
    final prefs = await _prefs();
    return prefs.getString(_activeOrderKey);
  }

  // -------------------- Remember Me --------------------

  Future<void> setRememberMe({required bool enabled, String? email}) async {
    final prefs = await _prefs();
    await prefs.remove(_legacyRememberMePasswordKey);
    await prefs.setBool(_rememberMeBoolKey, enabled);
    if (enabled) {
      await prefs.setString(_rememberMeEmailKey, email?.trim() ?? '');
    } else {
      await prefs.remove(_rememberMeEmailKey);
    }
  }

  Future<bool> getRememberMeEnabled() async {
    final prefs = await _prefs();
    return prefs.getBool(_rememberMeBoolKey) ?? false;
  }

  Future<String?> getRememberMeEmail() async {
    final prefs = await _prefs();
    return prefs.getString(_rememberMeEmailKey);
  }

  bool getRememberMeEnabledSync() =>
      _preferences?.getBool(_rememberMeBoolKey) ?? false;

  String? getRememberMeEmailSync() =>
      _preferences?.getString(_rememberMeEmailKey);

  // -------------------- Generic Helpers --------------------

  Future<void> setString(String key, String value) async {
    final prefs = await _prefs();
    await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await _prefs();
    return prefs.getString(key);
  }

  Future<void> setBool(String key, bool value) async {
    final prefs = await _prefs();
    await prefs.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    final prefs = await _prefs();
    return prefs.getBool(key);
  }

  Future<void> setInt(String key, int value) async {
    final prefs = await _prefs();
    await prefs.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    final prefs = await _prefs();
    return prefs.getInt(key);
  }

  Future<void> remove(String key) async {
    final prefs = await _prefs();
    await prefs.remove(key);
  }
}
