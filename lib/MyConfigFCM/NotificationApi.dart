import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:juhacar/MyConfigFCM/secondScreen.dart';
import 'package:juhacar/constants/global_variables.dart';

import 'package:juhacar/main.dart';
import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

//import timezone plugin
import 'package:timezone/data/latest_all.dart' as timezone;
import 'package:timezone/timezone.dart' as timezone;
import 'package:toastification/toastification.dart';


@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse notificationResponse)  {
  print('notificationTapBackground api');





}
class NotificationApi {
  static final _notification = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {

      // Create the notification channel
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'juhacars_channel_general', // id
        'juhacars General Notifications', // name
        description: 'This channel is used for general notifications',
        sound: RawResourceAndroidNotificationSound('sound'),// description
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
   _notification.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
    _notification.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),

        onDidReceiveNotificationResponse: onDidReceiveLocalNotification,
        onDidReceiveBackgroundNotificationResponse:notificationTapBackground,
    );
  }
  static void clearAlNotiBadge(){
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
  static void _handleMessage(RemoteMessage event) {
    // if (message.data['NotiID'] == 'NotiID') {
    // MyApp.navigatorKey.currentState?.push(
    //   MaterialPageRoute(
    //     builder: (context) => SecondScreen(),
    //   ),
    // );
    // }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Future.delayed(Duration(milliseconds: 500), () {
      final currentContext = MyApp.navigatorKey.currentContext;

      // final currentContext = navigatorObserver.currentContext;

      if(currentContext !=null){
        GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(currentContext, listen: false);
        Map<String, dynamic> notiForReceiver =event.data['NotiForReceiver']!=null? jsonDecode(event.data['NotiForReceiver']):NotificationModel.staticToJsonID();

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
              String  CoreId =notiForReceiver['idObject']??'';
              ToWhereListOrRoomFromIneerOurOuter(CoreId,notiForReceiver['titleObject']);
              await gSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          case 'ask':
            {
              String  CoreId =notiForReceiver['idObject']??'';
              ToWhereListOrRoomFromIneerOurOuter(CoreId);
              await gSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              break;
            }
          default:
            {
              Navigator.of(currentContext).pushNamed('/notification-page');
              await gSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notiForReceiver['id']);
              // if (notiForReceiver['ActionType'] == 'new') {
              //   notification.status = 'seen';
              //   notification.seen_at = DateTime.now().toUtc();
              // }
              //
              // gSpecialLocalDataProvider.updateLocalNotificationModel(notification);
            }

        }
//hwer
      }
      // });
    });//WidgetsBinding
  }

  //in forground
  static void  onDidReceiveLocalNotification(NotificationResponse notificationResponse) async {
      // int id, String? title, String? body, String? payload
    // display a dialog with the notification details, tap ok to go to another page
    // logToFile("onDidReceiveLocalNotification ").then((ondod){});
    // showDialog(
    //   context: MyApp.navigatorKey.currentContext!,
    //   builder: (BuildContext context) => CupertinoAlertDialog(
    //     title: Text(notificationResponse.payload.toString()),
    //     content: Text(notificationResponse.payload.toString()),
    //     actions: [
    //       CupertinoDialogAction(
    //         isDefaultAction: true,
    //         child: Text('Ok'),
    //         onPressed: () async {
    //           Navigator.of(context, rootNavigator: true).pop();
    //           await Navigator.push(
    //             context,
    //             MaterialPageRoute(
    //               builder: (context) => SecondScreen(),
    //             ),
    //           );
    //         },
    //       )
    //     ],
    //   ),
    // );
    WidgetsBinding.instance.addPostFrameCallback((_) async {
    final currentContext = MyApp.navigatorKey.currentContext;

    // final currentContext = navigatorObserver.currentContext;

    if(currentContext !=null){
      GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(currentContext, listen: false);

      Map<String, dynamic> notiForReceiver =notificationResponse.payload !=null? jsonDecode(notificationResponse.payload.toString()):NotificationModel.staticToJsonID();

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
            String  CoreId =notiForReceiver['idObject']??'';
            ToWhereListOrRoomFromIneerOurOuter(CoreId,notiForReceiver['titleObject']);
            await gSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notiForReceiver['id']);
            break;
          }
        case 'ask':
          {
            String  CoreId =notiForReceiver['idObject']??'';
            ToWhereListOrRoomFromIneerOurOuter(CoreId);
            await gSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notiForReceiver['id']);
            break;
          }
        default:
          {
            Navigator.of(currentContext).pushNamed('/notification-page');
            await gSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notiForReceiver['id']);
            // if (notiForReceiver['ActionType'] == 'new') {
            //   notification.status = 'seen';
            //   notification.seen_at = DateTime.now().toUtc();
            // }
            //
            // gSpecialLocalDataProvider.updateLocalNotificationModel(notification);
          }

      }
//hwer
    }
    // });
  });//WidgetsBinding

  }

  static pushNotification(
      int id,
      RemoteMessage message,
      int fb
      ) async {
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
    var iOSPlatformChannelSpecifics =   DarwinNotificationDetails(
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
    if(fb==2){
      await _notification.show(
          id,
          message.notification!.title,
          message.notification!.body,
          platformChannelSpecifics,
          payload:message.data['NotiForReceiver']
      );
    }


    try{
      Map<String, dynamic> notiForReceiver =message.data['NotiForReceiver']!=null? jsonDecode(message.data['NotiForReceiver']):NotificationModel.staticToJsonID();

      NotificationModel forSqlToSaveNewNotification = NotificationModel.fromMapID(message.data['NotiID']??'$id', notiForReceiver);
      // forSqlToSaveNewNotification.id =uuid.v4().toString();
      forSqlToSaveNewNotification.Index =id;
      // forSqlToSaveNewNotification.sender_id ='';
      // forSqlToSaveNewNotification.sender_name ='';
      // forSqlToSaveNewNotification.sender_image ='';
      // forSqlToSaveNewNotification.sender_type ='';
      // forSqlToSaveNewNotification.title ='fb $fb';
      // forSqlToSaveNewNotification.target_url ='';
      forSqlToSaveNewNotification.status ='new';
      forSqlToSaveNewNotification.created_at =DateTime.now().toUtc();// forSqlToSaveNewNotification.created_at!.toIso8601String() : '';
      forSqlToSaveNewNotification.seen_at=DateTime.now().toUtc();//!= null ? forSqlToSaveNewNotification.seen_at!.toIso8601String() : '';
      forSqlToSaveNewNotification.expire_at=DateTime.now().toUtc().add(Duration(hours: 1));// != null ? forSqlToSaveNewNotification.expire_at!.toIso8601String() : '';
      // forSqlToSaveNewNotification.CoreOrAsk ='';
      // forSqlToSaveNewNotification.idObject ='';
      // forSqlToSaveNewNotification.mediaObject ='';
      // forSqlToSaveNewNotification.typeMedia ='';
      //
      // forSqlToSaveNewNotification.titleObject ='';
      // forSqlToSaveNewNotification.ActionType ='';
      // تخزين الإشعار في SQLite باستخدام JuhaDataBase
      JuhaDataBase.instance.create(forSqlToSaveNewNotification).then((onValue){


      }
      );
      //await logToFile("Notification stored successfully");
    } catch (exp, stackTrace) {
      print("Error: $exp");
      print("StackTrace: $stackTrace");
      // logToFile("Error storing notification $id : $exp\n$stackTrace").then((ondod){});
    }
    if(fb==1){
      // final notification = toastification.findToastificationItem('my_notification_id');

    }
  }
}