import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage._(this._prefs);
  final SharedPreferencesWithCache _prefs;
  static const _theme = 'settings.theme';
  static const _language = 'settings.language';
  static Future<SettingsStorage> open() async => SettingsStorage._(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_theme, _language},
      ),
    ),
  );
  ThemeMode get theme =>
      _prefs.get(_theme) == 'dark' ? ThemeMode.dark : ThemeMode.light;
  String? get language => switch (_prefs.get(_language)) {
    final String code => code,
    _ => null,
  };
  Future<void> saveTheme(ThemeMode mode) => _prefs.setString(_theme, mode.name);
  Future<void> saveLanguage(Locale locale) =>
      _prefs.setString(_language, locale.languageCode);
}
