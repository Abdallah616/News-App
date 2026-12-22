import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPreferencesService {
  static late SharedPreferences _prefs;

  static const String _isDarkModeKey = 'is_dark_mode';
  static const String _languageKey = 'language';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool get isDarkMode => _prefs.getBool(_isDarkModeKey) ?? true;

  static Future<bool> setDarkMode(bool value) =>
      _prefs.setBool(_isDarkModeKey, value);

  static String get language => _prefs.getString(_languageKey) ?? 'en';

  static Future<bool> setLanguage(String value) =>
      _prefs.setString(_languageKey, value);
}
