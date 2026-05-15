import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageStore {
  LanguageStore._();

  static final LanguageStore instance = LanguageStore._();

  static const String _key = 'app_language';

  final ValueNotifier<Locale> locale = ValueNotifier<Locale>(const Locale('en'));

  Future<void> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_key) ?? 'en';
    locale.value = Locale(code);
  }

  Future<void> setLocale(String languageCode) async {
    locale.value = Locale(languageCode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, languageCode);
  }

  bool get isArabic => locale.value.languageCode == 'ar';
  bool get isEnglish => locale.value.languageCode == 'en';
}
