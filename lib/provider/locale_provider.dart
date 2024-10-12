import 'package:flutter/material.dart';
import 'package:juhacar/l10n/l10n.dart';

class LocaleProvider extends ChangeNotifier {
  Locale? _locale;
  LocaleProvider(initlocale) {
    _locale = initlocale;
  }
  Locale get locale => _locale ?? Locale('ar');

  Locale get localeEn => Locale('en'); // ?? Locale('en');
  Locale get localeAr => Locale('ar'); // ?? Locale
  void setLocale(Locale locale) {
    if (!L10n.all.contains(locale)) return;

    _locale = locale;
    notifyListeners();
  }

  void clearLocale() {
    _locale = null;
    notifyListeners();
  }
}
