// Лаборатори 5 — Даалгавар C1. Харанхуй горимыг shared_preferences-д хадгалах.

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Аппын тохиргоо. [prefs] өгөгдсөн бол харанхуй горимыг shared_preferences-д
/// хадгалж, дахин нээхэд сэргээнэ. prefs-гүй (Лаб 3–4-ийн тест) бол санах ойд.
class SettingsProvider extends ChangeNotifier {
  SettingsProvider([this._prefs]) {
    // 3.1 Хадгалсан утгыг ('dark' / 'light') уншиж enum болгоно; олдохгүй бол light.
    final saved = _prefs?.getString(themeKey);
    _themeMode = ThemeMode.values.asNameMap()[saved] ?? ThemeMode.light;
  }

  static const themeKey = 'theme_mode';

  final SharedPreferences? _prefs;
  late ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void setDarkMode(bool value) {
    final mode = value ? ThemeMode.dark : ThemeMode.light;
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    // 3.2 Хадгалах
    _prefs?.setString(themeKey, mode.name);
  }
}
