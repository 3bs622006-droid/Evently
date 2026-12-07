import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocaleProvider extends ChangeNotifier {
  Locale appLocale = const Locale('en');

  AppLocaleProvider() {
    _loadSavedLocale();
  }

  Future<void> _loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString('app_language');
    if (savedLang != null && savedLang != appLocale.languageCode) {
      appLocale = Locale(savedLang);
      notifyListeners();
    }
  }

  Future<void> changeLanguage(String newLanguageCode) async {
    if (appLocale.languageCode == newLanguageCode) return;
    appLocale = Locale(newLanguageCode);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language', newLanguageCode);
  }
}