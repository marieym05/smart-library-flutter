import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('fr', 'FR');

  Locale get locale => _locale;

  LocaleProvider() {
    _chargerLocale();
  }

  Future<void> _chargerLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final langCode = prefs.getString('language_code') ?? 'fr';
      if (langCode == 'ar') {
        _locale = const Locale('ar', 'MR');
      } else {
        _locale = const Locale('fr', 'FR');
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Erreur lors du chargement de la locale: $e');
    }
  }

  Future<void> changerLocale(String languageCode) async {
    if (languageCode == 'ar') {
      _locale = const Locale('ar', 'MR');
    } else {
      _locale = const Locale('fr', 'FR');
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language_code', languageCode);
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde de la locale: $e');
    }
  }
}
