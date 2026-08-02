import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the light/dark choice and persists it, replacing the site's
/// `localStorage['ankita-portfolio-theme']`. Dark is the default, as on the web.
class ThemeController extends ChangeNotifier {
  ThemeController();

  static const String _storageKey = 'ankita-portfolio-theme';

  ThemeMode _mode = ThemeMode.dark;
  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_storageKey);
      if (saved == 'light') {
        _mode = ThemeMode.light;
        notifyListeners();
      }
    } catch (_) {
      // Matches the site's `try/catch` around localStorage — an unavailable
      // store just means the default theme sticks for this session.
    }
  }

  Future<void> toggle() async {
    _mode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_storageKey, isDark ? 'dark' : 'light');
    } catch (_) {
      // Ignore — the toggle still applies for the current session.
    }
  }
}
