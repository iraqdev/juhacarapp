import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart'; // Assuming this is where your server communication logic resides
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';

class FCMTokenManager {
  final String _fcmTokenKey = 'fcmToken';
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initializeFCM(BuildContext context,String oldFCM) async {
    try {
      NotificationSettings settings = await _firebaseMessaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        String? storedToken = await getTokenFromStorage();


        if (storedToken == null || storedToken.isEmpty) {
          String? newToken = await _firebaseMessaging.getToken();

          await _saveTokenToStorage(newToken, context);
        }else if(storedToken.toString() != oldFCM.toString() ){
          String? newToken = await _firebaseMessaging.getToken();

          await _saveTokenToStorage(newToken, context);
        }

        _firebaseMessaging.onTokenRefresh.listen((newToken) {
          _saveTokenToStorage(newToken, context);
        }, onError: (error) {
          // Handle token refresh error (log, show user message, etc.)
          print('Token refresh error: $error');
        });
      } else {
        // Handle permission denied/notDetermined
        print('User declined or has not accepted permission for notifications');
      }
    } catch (e) {
      // Handle initialization errors
      print('FCM initialization error: $e');
    }
  }

  Future<void> _saveTokenToStorage(String? token, BuildContext context) async {
    if (token != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_fcmTokenKey, token);
      await sendTokenToServer(token, context);
    }
  }

  Future<String?> getTokenFromStorage() async {
    String? tokRet='';
    try{
      final prefs = await SharedPreferences.getInstance();
      tokRet = prefs.getString(_fcmTokenKey);
    }catch(e){
      print('getTokenFromStorage ${e.toString()}');
      tokRet='';
    }finally{
      return tokRet;
    }


  }

  Future<void> sendTokenToServer(String token, BuildContext context) async {
    try {
      MyUsersApp_Provider provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
      provider.setFCMtoUserApp(provider.userApp, token);

      MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
      bool retDataEdit = await mDbBasicInfoFun.updateDocFun(
        UserApp.staticNameCollection(),
        provider.userApp.id.toString(),
        provider.userApp.toJsonTokenFCM(),
        provider.userApp.token.toString(),
        context,
        2,
      );

      if (!retDataEdit) {
        // Handle server update failure
        print('Failed to update token on server');
      }
    } catch (e) {
      // Handle server communication errors
      print('Error sending token to server: $e');
    }
  }
}