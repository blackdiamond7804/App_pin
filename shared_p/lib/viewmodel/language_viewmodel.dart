import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageViewModel extends ChangeNotifier {

  static const String _languageKey = "language";

  Locale _locale = const Locale('es');

  Locale get locale => _locale;

  bool get isSpanish => _locale.languageCode == "es";

  LanguageViewModel() {
    cargarIdioma();
  }

  Future<void> cargarIdioma() async {

    final prefs = await SharedPreferences.getInstance();

    final language = prefs.getString(_languageKey) ?? "es";

    _locale = Locale(language);

    notifyListeners();

  }

  Future<void> cambiarIdioma(String language) async {

    final prefs = await SharedPreferences.getInstance();

    _locale = Locale(language);

    await prefs.setString(
      _languageKey,
      language,
    );

    notifyListeners();
  }
}