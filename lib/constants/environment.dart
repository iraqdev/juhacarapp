import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;

class Environment {


  // 'http://192.168.0.103:3003';
  //https://juhacar.com/be/
  // static String localHost =''http://192.168.0.103:3003';;
  static String serverhost= 'https://juhacar.com';
  static String hostAndroid='http://10.0.2.2';
  static int port= 3003 ;
  static String apiUrl = serverhost+'/be';

  static String socketUrl = serverhost;
}
//ipconfig getifaddr en0
//flutter run --release
//curl ifconfig.me
//npm run dev