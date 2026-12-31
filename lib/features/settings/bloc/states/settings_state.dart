import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default(false) bool isDarkMode,
    @Default('en') String languageCode,
    @Default(true) bool areNotificationsEnabled,
    @Default(0) int themeIndex,
  }) = _SettingsState;
}
