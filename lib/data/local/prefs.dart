import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  final SharedPreferences _prefs;

  const Prefs(this._prefs);

  // Language preference
  Future<void> setLanguage(String languageCode) async {
    await _prefs.setString(_languageKey, languageCode);
  }

  String getLanguage() {
    return _prefs.getString(_languageKey) ?? 'en';
  }

  // Theme preference
  Future<void> setThemeMode(String themeMode) async {
    await _prefs.setString(_themeModeKey, themeMode);
  }

  String getThemeMode() {
    return _prefs.getString(_themeModeKey) ?? 'system';
  }

  // Common keys
  static const String _languageKey = 'language';
  static const String _themeModeKey = 'theme_mode';
}
