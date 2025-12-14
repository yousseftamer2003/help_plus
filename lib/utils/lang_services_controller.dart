import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LangServicesController with ChangeNotifier {
  static const String _localeKey = 'appLocale';
  Locale _currentLocale = const Locale('en');

  Locale get currentLocale => _currentLocale;

  bool _isArabic = false;
  bool get isArabic => _isArabic;

  Future<void> initLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedLangCode = prefs.getString(_localeKey);

    if (savedLangCode != null) {
      _currentLocale = Locale(savedLangCode);
      _isArabic = savedLangCode == 'ar';
    } else {
      final String systemLang = WidgetsBinding.instance.window.locale.languageCode;
      _currentLocale = systemLang == 'ar' ? const Locale('ar') : const Locale('en');
      await prefs.setString(_localeKey, _currentLocale.languageCode);
      _isArabic = systemLang == 'ar';
    }
    notifyListeners();
  }

  Future<void> changeLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    _currentLocale = Locale(langCode);
    await prefs.setString(_localeKey, langCode);
    _isArabic = langCode == 'ar';
    notifyListeners();
  }
}
