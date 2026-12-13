import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns the app-wide light/dark preference and remembers the user's choice.
///
/// A tiny `ChangeNotifier` singleton is enough here: `MaterialApp` listens to
/// it and hands the resolved mode to Flutter's built-in theme cross-fade, so
/// no third-party state package is needed.
class ThemeController extends ChangeNotifier {
  ThemeController._();

  static final ThemeController instance = ThemeController._();

  static const _preferenceKey = 'appearance_mode';

  ThemeMode _mode = ThemeMode.system;

  ThemeMode get mode => _mode;

  /// True when the app is currently painting dark colours — either because the
  /// user chose dark, or because the device is in dark mode while we follow it.
  bool get isDark {
    if (_mode == ThemeMode.dark) return true;
    if (_mode == ThemeMode.light) return false;
    return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
  }

  /// Reads the saved choice before the first frame.
  ///
  /// On a fresh install there is no saved choice, so the app follows the
  /// device setting until the user taps the toggle.
  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_preferenceKey);

    _mode = switch (saved) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };

    notifyListeners();
  }

  /// Flips light ⇄ dark and stores the explicit choice.
  Future<void> toggle() async {
    _mode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();

    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_preferenceKey, isDark ? 'dark' : 'light');
  }
}
