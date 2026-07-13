import 'dart:io' show Platform;

import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/MyConfigFCM/dnz_notifications.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/dnz_push_config.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';

class FCMTokenManager {
  final String _fcmTokenKey = 'fcmToken';
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  bool _dnzInitDone = false;

  Future<void> initializeFCM(BuildContext context, String oldFCM) async {
    print('[DNZ] initializeFCM start');
    try {
      NotificationSettings settings =
          await _firebaseMessaging.requestPermission();
      final status = settings.authorizationStatus;
      print('[DNZ] notification permission=$status');

      final allowed = status == AuthorizationStatus.authorized ||
          status == AuthorizationStatus.provisional;
      if (!allowed) {
        print('[DNZ] permission not granted — register skipped');
        return;
      }

      String? token;
      try {
        token = await _firebaseMessaging.getToken();
        print('[DNZ] FCM getToken length=${token?.length ?? 0}');
      } catch (e) {
        print('[DNZ] FCM getToken error: $e');
      }

      if (token == null || token.isEmpty) {
        token = await getTokenFromStorage();
        print('[DNZ] fallback stored token length=${token?.length ?? 0}');
      }

      if (token == null || token.isEmpty) {
        print(
          '[DNZ] FCM token is null — لا يمكن التسجيل. جرّب هاتف حقيقي (المحاكي غالباً يفشل FCM).',
        );
        return;
      }

      await _saveTokenToStorage(token, context);

      _firebaseMessaging.onTokenRefresh.listen((newToken) {
        print('[DNZ] onTokenRefresh');
        _saveTokenToStorage(newToken, context);
      }, onError: (error) {
        print('[DNZ] Token refresh error: $error');
      });
    } catch (e, st) {
      print('[DNZ] FCM initialization error: $e');
      print(st);
    }
  }

  Future<void> _ensureDnzInitialized() async {
    if (_dnzInitDone) return;
    print('[DNZ] initialize SDK apiBase=${DnzPushConfig.apiBase}');
    await DNZNotifications.instance.initialize(
      apiKey: DnzPushConfig.apiKey,
      apiBase: DnzPushConfig.apiBase,
    );
    _dnzInitDone = true;
  }

  Future<void> _registerWithDnz(BuildContext context, String? fcmToken) async {
    if (kIsWeb) {
      print('[DNZ] skip on web');
      return;
    }
    try {
      final provider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);
      final userId = provider.userApp.id?.toString().trim() ?? '';
      if (userId.isEmpty) {
        print('[DNZ] register skipped: empty user id');
        return;
      }

      await _ensureDnzInitialized();

      String? apnsToken;
      if (!kIsWeb && Platform.isIOS) {
        try {
          apnsToken = await _firebaseMessaging.getAPNSToken();
          print('[DNZ] APNs token length=${apnsToken?.length ?? 0}');
        } catch (e) {
          print('[DNZ] getAPNSToken: $e');
        }
      }

      final recipientId = DnzPushConfig.recipientIdForUser(userId);
      print('[DNZ] calling registerDevice recipientId=$recipientId');
      final result = await DNZNotifications.instance.registerDevice(
        recipientId: recipientId,
        fcmToken: fcmToken,
        apnsToken: apnsToken,
      );
      print('[DNZ] register OK recipientId=$recipientId result=$result');
      await DNZNotifications.instance.startBackground();
      print('[DNZ] startBackground done');
    } catch (e, st) {
      print('[DNZ] register error: $e');
      print(st);
    }
  }

  Future<void> _saveTokenToStorage(String? token, BuildContext context) async {
    if (token != null && token.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_fcmTokenKey, token);
      await sendTokenToServer(token, context);
      await _registerWithDnz(context, token);
    }
  }

  Future<String?> getTokenFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_fcmTokenKey);
    } catch (e) {
      print('[DNZ] getTokenFromStorage ${e.toString()}');
      return null;
    }
  }

  Future<void> sendTokenToServer(String token, BuildContext context) async {
    try {
      MyUsersApp_Provider provider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);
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
        print('[DNZ] Failed to update token on Firestore');
      }
    } catch (e) {
      print('[DNZ] Error sending token to server: $e');
    }
  }
}
