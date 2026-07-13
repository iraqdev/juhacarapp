import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';

class ColorsConstant {
  static Color graniteGray = const Color(0xFF606060);
  static Color graniteGray2 = const Color(0xFFB9BCBE);
  static Color graniteGray3 = const Color(0xFFE6E6E6);
  static Color graniteGray4 = const Color(0xFFD9D9D9);

  /// شفاف ليظهر تدرّج Pearl Drive خلف الشاشات.
  static Color background = Colors.transparent;
  static Color whiteWithGray = AppTheme.pearlSnow;
  static Color eerieBlack = AppTheme.pearlSlate;
  static Color myBlack2 = AppTheme.pearlSlate;

  static Color appBlue = AppTheme.brandMaroon;
  static Color appBlue2 = AppTheme.brandRed;
  static Color blue = AppTheme.brandMaroon;
  static Color blueAccent = AppTheme.pearlBlue50;
  static List<Color> gradientBlue = const [
    Color(0xFFB91C1C),
    Color(0xFF7A1212),
  ];

  static Color appGreen = const Color(0xFF159954);

  static Color appRed = const Color(0xFFFF4343);
  static Color appOpacityOrange = const Color(0xFFFce3b3);
  static Color yellow = const Color(0xFFFCBF49);
}
