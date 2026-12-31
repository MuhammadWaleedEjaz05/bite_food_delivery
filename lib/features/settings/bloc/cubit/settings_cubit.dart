import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/settings/bloc/states/settings_state.dart';
import 'package:bite_food_delivery/features/settings/domain/entity/app_settings_entity.dart';
import 'package:bite_food_delivery/features/settings/domain/usecases/settings_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final GetSettingsUsecase _getSettings;
  final UpdateSettingsUsecase _updateSettings;

  SettingsCubit({
    required GetSettingsUsecase getSettings,
    required UpdateSettingsUsecase updateSettings,
    SettingsState initialState = const SettingsState(),
  }) : _getSettings = getSettings,
       _updateSettings = updateSettings,
       super(initialState) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final result = await _getSettings(const NoParams());
    if (isClosed) return;
    result.fold(
      (_) {},
      (settings) => emit(
        SettingsState(
          isDarkMode: settings.isDarkMode,
          languageCode: settings.languageCode,
          areNotificationsEnabled: settings.areNotificationsEnabled,
          themeIndex: settings.themeIndex,
        ),
      ),
    );
  }

  Future<void> _persist(SettingsState next) async {
    emit(next);
    await _updateSettings(
      AppSettingsEntity(
        isDarkMode: next.isDarkMode,
        languageCode: next.languageCode,
        areNotificationsEnabled: next.areNotificationsEnabled,
        themeIndex: next.themeIndex,
      ),
    );
  }

  Future<void> toggleDarkMode(bool isDarkMode) =>
      _persist(state.copyWith(isDarkMode: isDarkMode));

  Future<void> changeLanguage(String languageCode) =>
      _persist(state.copyWith(languageCode: languageCode));

  Future<void> toggleNotifications(bool areEnabled) =>
      _persist(state.copyWith(areNotificationsEnabled: areEnabled));

  Future<void> changeTheme(int themeIndex) =>
      _persist(state.copyWith(themeIndex: themeIndex));
}
