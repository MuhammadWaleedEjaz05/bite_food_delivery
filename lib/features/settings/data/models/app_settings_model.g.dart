// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettingsModel _$AppSettingsModelFromJson(Map<String, dynamic> json) =>
    _AppSettingsModel(
      isDarkMode: json['isDarkMode'] as bool? ?? false,
      languageCode: json['languageCode'] as String? ?? 'en',
      areNotificationsEnabled: json['areNotificationsEnabled'] as bool? ?? true,
      themeIndex: (json['themeIndex'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AppSettingsModelToJson(_AppSettingsModel instance) =>
    <String, dynamic>{
      'isDarkMode': instance.isDarkMode,
      'languageCode': instance.languageCode,
      'areNotificationsEnabled': instance.areNotificationsEnabled,
      'themeIndex': instance.themeIndex,
    };
