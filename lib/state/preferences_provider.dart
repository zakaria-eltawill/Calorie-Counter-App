import 'package:flutter/material.dart';

import '../models/user_preferences.dart';

class PreferencesProvider extends ChangeNotifier {
  UserPreferences _preferences = const UserPreferences(
    themeMode: ThemeMode.light,
    locale: Locale('ar'), // Default to Arabic
  );

  UserPreferences get preferences => _preferences;

  ThemeMode get themeMode => _preferences.themeMode;
  
  Locale get locale => _preferences.locale;

  void setThemeMode(ThemeMode mode) {
    _preferences = _preferences.copyWith(themeMode: mode);
    notifyListeners();
  }
  
  void setLocale(Locale locale) {
    _preferences = _preferences.copyWith(locale: locale);
    notifyListeners();
  }
}


