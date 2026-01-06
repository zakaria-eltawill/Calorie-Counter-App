import 'package:flutter/material.dart';

/// Simple model to hold user preferences such as theme mode and locale.
class UserPreferences {
  final ThemeMode themeMode;
  final Locale locale;

  const UserPreferences({
    required this.themeMode,
    this.locale = const Locale('ar'), // Default to Arabic
  });

  UserPreferences copyWith({
    ThemeMode? themeMode,
    Locale? locale,
  }) {
    return UserPreferences(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'themeMode': switch (themeMode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      },
      'locale': locale.languageCode,
    };
  }

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    final value = json['themeMode'] as String? ?? 'light';
    return UserPreferences(
      themeMode: switch (value) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        'system' => ThemeMode.system,
        _ => ThemeMode.light,
      },
      locale: Locale(json['locale'] as String? ?? 'ar'), // Default to Arabic
    );
  }
}


