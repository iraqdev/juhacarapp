import 'package:flutter/material.dart';
import 'package:juhacar/l10n/l10n.dart';
import 'package:juhacar/provider/locale_provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

class LanguageWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final flag = L10n.getFlag(locale.languageCode);

    return Center(
      child: CircleAvatar(
        backgroundColor: Colors.white,
        radius: 72,
        child: Text(
          flag,
          style: TextStyle(fontSize: 80),
        ),
      ),
    );
  }
}

class LanguageSwitchWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LocaleProvider>(context);
    final locale = provider.locale; // ?? Locale('en');
    final localeEn = Locale('en'); // ?? Locale('en');
    final localeAr = Locale('ar'); // ?? Locale('en');

    return
      Switch(
        value: locale==localeEn?false:true,
        activeColor: Styles.defaultBlueColor,
        inactiveTrackColor: Styles.defaultGreenColor,
        inactiveThumbColor: Styles.defaultGreenColor,
        onChanged: (value) {
          print('Switch');
          print(value);
          if(value==false){


            provider.setLocale(localeEn);
          }else{

            provider.setLocale(localeAr);
          }
        },

      );

  }
}
