import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:juhacar/main.dart';
import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/FunServices/workshop_ask_notification_service.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:provider/provider.dart';

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse notificationResponse) {
  print('notificationTapBackground api');

  // await saveToSharedPreferences('lastNotification_main', jsonEncode(notificationResponse.payload));
}

class NotificationApi {
  static final _notification = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    // Create the notification channel
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'juhacars_channel_general', // id
      'juhacars General Notifications', // name
      description: 'This channel is used for general notifications',
      sound: RawResourceAndroidNotificationSound('sound'), // description
      importance: Importance.max,
    );
    await _notification
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    _notification
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    _notification.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: onDidReceiveLocalNotification,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
  }

  static void clearAlNotiBadge() {
    if (kIsWeb) return;
    _notification.cancelAll();
  }

  static void setupInteractedMessage() {
    // Handle notification when the app is opened from a background state
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      Future.microtask(() {
        _handleMessage(message);
      });
    });
  }

  // //in background RAHF fofa رهوفه
  // اذا ضغطنا بالخلفية من خارج التطبيق
  static void _handleMessage(RemoteMessage event) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final currentContext = MyApp.navigatorKey.currentContext;

      if (currentContext != null) {
        GSpecialLocalDataProvider gSpecialLocalDataProvider =
            Provider.of<GSpecialLocalDataProvider>(currentContext,
                listen: false);
        Map<String, dynamic> notiForReceiver =
            event.data['NotiForReceiver'] != null
                ? jsonDecode(event.data['NotiForReceiver'])
                : NotificationModel.staticToJsonID();
        //   //new save noti to local
        // try{
        //   NotificationModel forSqlToSaveNewNotification = NotificationModel.fromMapID(event.data['NotiID']??'$id', notiForReceiver);
        //   // forSqlToSaveNewNotification.id =uuid.v4().toString();
        //   forSqlToSaveNewNotification.Index =id;
        //   forSqlToSaveNewNotification.status ='new';
        //   forSqlToSaveNewNotification.created_at =DateTime.now().toUtc();// forSqlToSaveNewNotification.created_at!.toIso8601String() : '';
        //   forSqlToSaveNewNotification.seen_at=DateTime.now().toUtc();//!= null ? forSqlToSaveNewNotification.seen_at!.toIso8601String() : '';
        //   forSqlToSaveNewNotification.expire_at=DateTime.now().toUtc().add(Duration(hours: 1));// != null ? forSqlToSaveNewNotification.expire_at!.toIso8601String() : '';
        //
        //   // تخزين الإشعار في SQLite باستخدام JuhaDataBase
        //   JuhaDataBase.instance.create(forSqlToSaveNewNotification).then((onValue){
        //     try{
        //
        //       GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(currentContext, listen: false);
        //       gSpecialLocalDataProvider.getLocalNotificationModel();
        //     }catch(expReadAlNoti){
        //       print(expReadAlNoti.toString());
        //     }
        //
        //   }
        //   );
        //   //await logToFile("Notification stored successfully");
        // } catch (exp, stackTrace) {
        //   print("Error: $exp");
        //   print("StackTrace: $stackTrace");
        //   // logToFile("Error storing notification $id : $exp\n$stackTrace").then((ondod){});
        // }
        //
        // //end save to lockal
        switch (notiForReceiver['ActionType']) {
          case 'like':
            {
              break;
            }
          case 'view':
            {
              break;
            }
          case 'message':
            {
              String CoreId = notiForReceiver['idObject'] ?? '';
              ToWhereListOrRoomFromIneerOurOuter(
                  CoreId, notiForReceiver['titleObject']);
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          case 'ask':
            {
              String CoreId = notiForReceiver['idObject'] ?? '';
              final workshopOpened =
                  await WorkshopAskNotificationService.tryOpenWorkshopAskForOwner(
                currentContext,
                CoreId,
              );
              if (!workshopOpened) {
                final ownerOpened =
                    await WorkshopAskNotificationService.tryOpenAskThreadForQuestionOwner(
                  currentContext,
                  CoreId,
                );
                if (!ownerOpened) {
                  ToWhereListOrRoomFromIneerOurOuter(CoreId);
                }
              }
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          case 'core_moderate':
            {
              final coreId = (notiForReceiver['idObject'] ?? '').toString();
              if (coreId.isNotEmpty) {
                await Navigator.of(currentContext).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PostDetailsScreen(CoreId: coreId),
                  ),
                );
              }
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          default:
            {
              Navigator.of(currentContext).pushNamed('/notification-page');
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
            }
        }
      }
    }); //WidgetsBinding
  }

  // //in forground
  static void onDidReceiveLocalNotification(
      NotificationResponse notificationResponse) async {
    //     // int id, String? title, String? body, String? payload
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final currentContext = MyApp.navigatorKey.currentContext;

      // final currentContext = navigatorObserver.currentContext;

      if (currentContext != null) {
        GSpecialLocalDataProvider gSpecialLocalDataProvider =
            Provider.of<GSpecialLocalDataProvider>(currentContext,
                listen: false);

        Map<String, dynamic> notiForReceiver =
            notificationResponse.payload != null
                ? jsonDecode(notificationResponse.payload.toString())
                : NotificationModel.staticToJsonID();

        switch (notiForReceiver['ActionType']) {
          case 'like':
            {
              break;
            }
          case 'view':
            {
              break;
            }
          case 'message':
            {
              String CoreId = notiForReceiver['idObject'] ?? '';
              ToWhereListOrRoomFromIneerOurOuter(
                  CoreId, notiForReceiver['titleObject']);
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          case 'ask':
            {
              String CoreId = notiForReceiver['idObject'] ?? '';
              final workshopOpened =
                  await WorkshopAskNotificationService.tryOpenWorkshopAskForOwner(
                currentContext,
                CoreId,
              );
              if (!workshopOpened) {
                final ownerOpened =
                    await WorkshopAskNotificationService.tryOpenAskThreadForQuestionOwner(
                  currentContext,
                  CoreId,
                );
                if (!ownerOpened) {
                  ToWhereListOrRoomFromIneerOurOuter(CoreId);
                }
              }
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          case 'core_moderate':
            {
              final coreId = (notiForReceiver['idObject'] ?? '').toString();
              if (coreId.isNotEmpty) {
                await Navigator.of(currentContext).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PostDetailsScreen(CoreId: coreId),
                  ),
                );
              }
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          default:
            {
              Navigator.of(currentContext).pushNamed('/notification-page');
              await gSpecialLocalDataProvider
                  .updateLocalNotificationModelSetSeen(notiForReceiver['id']);
            }
        }
      }
    }); //WidgetsBinding
  }

  static pushNotification(int id, RemoteMessage message, int fb) async {
    var androidPlatformChannelSpecifics = const AndroidNotificationDetails(
      // 'channed id',
      // 'channel name',
      'juhacars_channel_general', // id
      'juhacars General Notifications', // name
      channelDescription: 'channel description',
      sound: RawResourceAndroidNotificationSound('sound'),
      importance: Importance.max,
      priority: Priority.high,
    );
    var iOSPlatformChannelSpecifics = DarwinNotificationDetails(
      sound: 'sound.wav',
    );
    var platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    // Ensure SQLite is initialized
    // await JuhaDataBase.instance.database;

    // logToFile("_notification.show $id ").then((ondod){});
    //اذا كان fb ٢ يعني من الباكروند
    if (fb == 2) {
      await _notification.show(id, message.notification!.title,
          message.notification!.body, platformChannelSpecifics,
          payload: message.data['NotiForReceiver']);
      //تبين ان هذه هي التي تحفظ في الباكروند بروسس background process to save noti
      // try {
      //
      //   // Decode the notification data
      //   Map<String, dynamic> notiForReceiver = message.data['NotiForReceiver'] != null
      //       ? jsonDecode(message.data['NotiForReceiver'])
      //       : NotificationModel.staticToJsonID();
      //
      //   // Create NotificationModel object
      //   NotificationModel forSqlToSaveNewNotification = NotificationModel.fromMapID(
      //     message.data['NotiID']??'$id' , // Generate ID if not provided
      //     notiForReceiver,
      //   );
      //
      //   // Populate additional fields for the notification
      //   forSqlToSaveNewNotification.Index = id++ ;
      //   forSqlToSaveNewNotification.status = 'new';
      //   forSqlToSaveNewNotification.created_at = DateTime.now().toUtc();
      //   forSqlToSaveNewNotification.seen_at = DateTime.now().toUtc();
      //   forSqlToSaveNewNotification.expire_at = DateTime.now().toUtc().add(const Duration(hours: 1));
      //
      //
      //
      //   // Save the notification in SQLite
      //   // await JuhaDataBase.instance.create(forSqlToSaveNewNotification);
      //   // Save to SQLite
      //   // List<BaseModel> models = [NotificationModel()];
      //   // await JuhaDataBase.instance.database;
      //   // await JuhaDataBase.instance.create(forSqlToSaveNewNotification);
      //   final db = await JuhaDataBase.instance.database;
      //     await db.insert(NotificationModel().nameCollection(), forSqlToSaveNewNotification.toLightJsonID());
      //   print("Notification stored successfully in SQLite");
      //
      //
      // } catch (exp, stackTrace) {
      //   // Handle errors gracefully
      //   print("Error processing background notification: $exp");
      //   print("StackTrace: $stackTrace");
      // }
    } else {
      try {
        Map<String, dynamic> notiForReceiver =
            message.data['NotiForReceiver'] != null
                ? jsonDecode(message.data['NotiForReceiver'])
                : NotificationModel.staticToJsonID();

        NotificationModel forSqlToSaveNewNotification =
            NotificationModel.fromMapID(
                message.data['NotiID'] ?? '$id', notiForReceiver);
        // forSqlToSaveNewNotification.id =uuid.v4().toString();
        forSqlToSaveNewNotification.Index = id;
        forSqlToSaveNewNotification.status = 'new';
        forSqlToSaveNewNotification.created_at = DateTime.now()
            .toUtc(); // forSqlToSaveNewNotification.created_at!.toIso8601String() : '';
        forSqlToSaveNewNotification.seen_at = DateTime.now()
            .toUtc(); //!= null ? forSqlToSaveNewNotification.seen_at!.toIso8601String() : '';
        forSqlToSaveNewNotification.expire_at = DateTime.now().toUtc().add(Duration(
            hours:
                1)); // != null ? forSqlToSaveNewNotification.expire_at!.toIso8601String() : '';

        // تخزين الإشعار في SQLite باستخدام JuhaDataBase
        JuhaDataBase.instance
            .create(forSqlToSaveNewNotification)
            .then((onValue) {
          try {
            final currentContext = MyApp.navigatorKey.currentContext!;
            GSpecialLocalDataProvider gSpecialLocalDataProvider =
                Provider.of<GSpecialLocalDataProvider>(currentContext,
                    listen: false);
            gSpecialLocalDataProvider.getLocalNotificationModel();
          } catch (expReadAlNoti) {
            print(expReadAlNoti.toString());
          }
        });
        //await logToFile("Notification stored successfully");
      } catch (exp, stackTrace) {
        print("Error: $exp");
        print("StackTrace: $stackTrace");
        // logToFile("Error storing notification $id : $exp\n$stackTrace").then((ondod){});
      }
    }
  }
}
