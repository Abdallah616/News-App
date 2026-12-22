import 'package:flutter/material.dart';
import 'package:news_app/core/services/shared_preferences_service.dart';

class SettingsProvider extends ChangeNotifier {
  String currentLanguage = SharedPreferencesService.language;
  ThemeMode currentTheme = SharedPreferencesService.isDarkMode
      ? ThemeMode.dark
      : ThemeMode.light;

  bool get isDark => currentTheme == ThemeMode.dark;

  Future<void> setCurrentTheme(ThemeMode newTheme) async {
    if (currentTheme == newTheme) return;

    currentTheme = newTheme;
    notifyListeners();
    await SharedPreferencesService.setDarkMode(newTheme == ThemeMode.dark);
  }

  Future<void> setCurrentLanguage(String newLocale) async {
    if (currentLanguage == newLocale) return;

    currentLanguage = newLocale;
    notifyListeners();
    await SharedPreferencesService.setLanguage(newLocale);
  }
}
