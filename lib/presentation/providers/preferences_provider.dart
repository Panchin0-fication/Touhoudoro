import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:touhoudoro/models/user_preferences.dart';

class PreferencesProvider extends ChangeNotifier {
  UserPreferences _preferences = const UserPreferences();
  UserPreferences get preferences => _preferences;

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    final themeName = prefs.getString('theme');
    final selectedTheme = MyThemes.values.firstWhere(
      (element) => element.name == themeName,
      orElse: () => MyThemes.suika,
    );

    _preferences = UserPreferences(
      theme: selectedTheme,
      pomodoroDuration: prefs.getInt('pomodoroDuration') ?? 25,
      shortBreakDuration: prefs.getInt('shortBreakDuration') ?? 5,
      longBreakDuration: prefs.getInt('longBreakDuration') ?? 15,
    );

    notifyListeners();
  }

  Future<void> updateTheme(MyThemes theme) async {
    _preferences = _preferences.copyWith(theme: theme);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme.name);
  }

  Future<void> updatePomodoroDuration(int value) async {
    _preferences = preferences.copyWith(pomodoroDuration: value);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('pomodoroDuration', value);
  }

  Future<void> updateShortBreakDuration(int value) async {
    _preferences = preferences.copyWith(shortBreakDuration: value);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('shortBreakDuration', value);
  }

  Future<void> updateLongBreakDuration(int value) async {
    _preferences = preferences.copyWith(longBreakDuration: value);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('longBreakDuration', value);
  }
}
