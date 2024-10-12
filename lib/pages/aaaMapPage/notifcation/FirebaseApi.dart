

import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:shared_preferences/shared_preferences.dart';

class FirebaseApi {

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  String? _cachedToken;
  static const String tokenKey = 'fcm_token';

  FirebaseApi() {
    _loadToken();
  }

  Future<void> initNotification() async {
    await _firebaseMessaging.requestPermission();
    // final token = await _firebaseMessaging.getToken();
    // print('Token $token');
    await getToken();
  }

  Future<void> _loadToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _cachedToken = prefs.getString(tokenKey);
    if (_cachedToken != null) {
      print('Loaded cached token: $_cachedToken');
    }
  }

  Future<void> getToken() async {
    if (_cachedToken != null) {
      print('Using cached token $_cachedToken');
      return;
    }



      try {
        final token = await _firebaseMessaging.getToken();
        if (token != null) {
          _cachedToken = token;
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString(tokenKey, token);
          print('Token $token');

        }else{
          print('not have Token ');
        }
      } catch (e) {
        print('Error fetching token: $e');

      }

  }
}

