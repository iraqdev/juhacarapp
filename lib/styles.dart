import 'package:flutter/material.dart';
import 'package:juhacar/theme.dart';
//bollmar

class Styles {
  static Color scaffoldBackgroundColor = const Color(0xFFEAEFF4);

  static Color defaultBlueColor = const Color(0xff52beff);
  static Color defaultRedColor = const Color(0xffff698a);
  static Color defaultYellowColor = const Color(0xFFfedd69);
  static Color defaultGreenColor = const Color(0xff18bb2d);
  static Color defaultPurpleColor = const Color(0xff9a52ff);
  static Color defaultGreyColor = const Color(0xFFEAEFF4);
  static Color defaultLightGreyColor = const Color(0xffc4c4c4);
  static Color defaultDarktGreyColor = const Color(0xff504e4e);
  static Color defaultLightWhiteColor = const Color(0xFFf2f6fe);
  static Color defaultDarkWhiteColor = const Color(0xff080809);

  static double defaultPadding = 18.0;

  static BorderRadius defaultBorderRadius = BorderRadius.circular(20);
  static BorderRadius defaultBottomBorderRadius = BorderRadius.only(bottomRight: Radius.circular(20),bottomLeft:  Radius.circular(20));
  static ButtonStyle styleBtn =
  ElevatedButton.styleFrom(textStyle: const TextStyle(fontSize: 20),backgroundColor: MyColors.primaryColor);
  static ButtonStyle styleExitBtn =
  ElevatedButton.styleFrom(textStyle: const TextStyle(fontSize: 20),backgroundColor: Colors.deepOrange);
  static ButtonStyle cookeisAcceptStl =
  ElevatedButton.styleFrom(textStyle: const TextStyle(fontSize: 14),backgroundColor: MyColors.acceptColor);
  static ButtonStyle cookeisdisAcceptStl =
  ElevatedButton.styleFrom(textStyle: const TextStyle(fontSize: 14),backgroundColor: MyColors.disacceptColor);

  static ScrollbarThemeData scrollbarTheme =
      const ScrollbarThemeData().copyWith(
    thumbColor: WidgetStateProperty.all(defaultYellowColor),
    thumbVisibility: WidgetStateProperty.all(false),
    interactive: true,
  );
  static Color getColor(String profencyLevel){
    Color cr= Color.fromARGB(255, 238, 152, 131);
    /*
                                                Color.fromARGB(255, 238, 152, 131)
                                                Styles.defaultYellowColor.withOpacity(0.5)
                                                Styles.defaultGreenColor.withOpacity(0.5)
                                                Styles.defaultPurpleColor.withOpacity(0.5)
     */
    switch(profencyLevel){
      case 'Awareness':{cr= Color.fromARGB(255, 238, 152, 131); break;}
      case 'Knowledge':{cr= Styles.defaultYellowColor.withOpacity(0.5); break;}
      case 'Skilled':{cr= Styles.defaultGreenColor.withOpacity(0.5); break;}
      case 'Mastery':{cr= Styles.defaultPurpleColor.withOpacity(0.5); break;}
      default: cr=Colors.black;
    }

    return cr;
  }
}
