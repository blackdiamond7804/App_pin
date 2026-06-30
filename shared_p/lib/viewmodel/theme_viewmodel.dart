import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeViewModel extends ChangeNotifier {

  static const String _themeKey = "themeMode";

  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDark => _themeMode == ThemeMode.dark;

  ThemeViewModel() {
    cargarTema();
  }

  Future<void> cargarTema() async {

    final prefs = await SharedPreferences.getInstance();

    final dark = prefs.getBool(_themeKey) ?? false;

    _themeMode = dark ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  Future<void> cambiarTema(ThemeMode mode) async {

    final prefs = await SharedPreferences.getInstance();

    _themeMode = mode;

    await prefs.setBool(
      _themeKey,
      mode == ThemeMode.dark,
    );

    notifyListeners();
  }

}