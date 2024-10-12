import 'package:flutter/material.dart';

const primaryColor = Color(0xFF2697FF);
const secondaryColor = const Color(0xFFf2f6fe);//Color(0xFF2A2D3E);
const bgColor = const Color(0xff52beff);//Color(0xFF212332);

const defaultPadding = 16.0;


const Color scaffoldBackgroundColor = const Color(0xFFe0efff);

const Color defaultBlueColor = const Color(0xff52beff);
const Color defaultRedColor = const Color(0xffff698a);
const Color defaultYellowColor = const Color(0xFFfedd69);
const Color defaultGreenColor = const Color(0xff18bb2d);
const Color defaultPurpleColor = const Color(0xff9a52ff);
const Color defaultGreyColor = const Color(0xff77839a);
const Color defaultLightGreyColor = const Color(0xffc4c4c4);
const Color defaultLightWhiteColor = const Color(0xFFf2f6fe);

// const double defaultPadding = 18.0;

  BorderRadius defaultBorderRadius = BorderRadius.circular(20);

  ScrollbarThemeData scrollbarTheme =
const ScrollbarThemeData().copyWith(
  thumbColor: WidgetStateProperty.all(defaultYellowColor),
  thumbVisibility: WidgetStateProperty.all(false),
  interactive: true,
);





const OrganizationWidthCartAddIn4xx = 420.0;
const OrganizationWidthCartAddIn5xx = 520.0;
const OrganizationFilesInfirePaseStorage = 'OrganizationLogo';
const PersonalProfileFiles = 'profilepersonalfiles';
const appProfileFiles = 'appProfileFiles';
const MediaFilesStorage = 'mediaStore';
const textHeaderDataTale = TextStyle(fontWeight: FontWeight.bold,color: Colors.cyan);

extension StringCasingExtension on String {
  String toUnderNameClass() =>  length > 0 ?'${this[0].toLowerCase()}${substring(1).toString()}':'';
 // String toCapitalized() => length > 0 ?'${this[0].toUpperCase()}${substring(1).toLowerCase()}':'';
  String toTitleCase() => replaceAll(RegExp(' +'), ' ').split(' ').map((str) => str.toUnderNameClass()).join(' ');
}

String convertToJsonStringQuotes(String raw) {
  /// remove space
  String jsonString = raw.replaceAll("{","{\"")
      .replaceAll("}","\"}")
      .replaceAll(":","\":\"")
      .replaceAll(",","\",\"");
  // replaceAll(" ", "");
  //
  // /// add quotes to json string
  // jsonString = jsonString.replaceAll('{', '{"');
  // jsonString = jsonString.replaceAll(':', '": "');
  // jsonString = jsonString.replaceAll(',', '", "');
  // jsonString = jsonString.replaceAll('}', '"}');
  //
  // /// remove quotes on object json string
  // jsonString = jsonString.replaceAll('"{"', '{"');
  // jsonString = jsonString.replaceAll('"}"', '"}');
  //
  // /// remove quotes on array json string
  // jsonString = jsonString.replaceAll('"[{', '[{');
  // jsonString = jsonString.replaceAll('}]"', '}]');

  return jsonString;
}

jsonStringToMap(String data){
  List<String> str = data.replaceAll("{","").replaceAll("}","").replaceAll("\"","").replaceAll("'","").split(",");
  Map<String,dynamic> result = {};
  for(int i=0;i<str.length;i++){
    List<String> s = str[i].split(":");
    result.putIfAbsent(s[0].trim(), () => s[1].trim());
  }
  return result;
}