import 'package:flutter/material.dart';
//https://www.alt-codes.net/flags
class L10n {
  static final all = [
    const Locale('ar'),
    const Locale('en') 
  ];

  static String getFlag(String code) {
    switch (code) {
      case 'ar':
        return 'Ar';

      case 'en':
        return 'En';
      default:
        return 'Ar';
    }
  }
}
///'🇮🇶';//'🇬🇧';