import 'package:bite_food_delivery/features/settings/domain/entity/app_settings_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings_model.freezed.dart';
part 'app_settings_model.g.dart';

@freezed
abstract class AppSettingsModel with _$AppSettingsModel {
  const AppSettingsModel._();

  const factory AppSettingsModel({
    @Default(false) bool isDarkMode,
    @Default('en') String languageCode,
    @Default(true) bool areNotificationsEnabled,
    @Default(0) int themeIndex,
  }) = _AppSettingsModel;

  factory AppSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsModelFromJson(json);

  factory AppSettingsModel.fromEntity(AppSettingsEntity entity) =>
      AppSettingsModel(
        isDarkMode: entity.isDarkMode,
        languageCode: entity.languageCode,
        areNotificationsEnabled: entity.areNotificationsEnabled,
        themeIndex: entity.themeIndex,
      );

  AppSettingsEntity toEntity() => AppSettingsEntity(
    isDarkMode: isDarkMode,
    languageCode: languageCode,
    areNotificationsEnabled: areNotificationsEnabled,
    themeIndex: themeIndex,
  );
}
