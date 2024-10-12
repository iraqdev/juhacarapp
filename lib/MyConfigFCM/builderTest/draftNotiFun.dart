/*Creating channel for notifications*/
// static const AndroidNotificationChannel channel =
// AndroidNotificationChannel('my_app_channel', 'my_app_channel',
//     description: 'This channel is used for important notifications.',
//     importance: Importance.high,
//     showBadge: true,
//     enableVibration: true,
//     playSound: true);
// static Future<void> _onSelectNotification(String? payload) async {
//   // Handle your logic here when a notification is tapped
//   if (payload != null) {
//     // Navigate to a specific screen or perform any other action
//     print('Notification payload: $payload');
//     MyApp.navigatorKey.currentState?.pushNamed('/desiredScreen', arguments: payload);
//   }
// }
// static scheduleNotification( int id) async {
//
//   timezone.initializeTimeZones();
//   var androidPlatformChannelSpecifics = const AndroidNotificationDetails(
//     'channel id',
//     'channel name',
//     channelDescription: 'channel description',
//     importance: Importance.max, // set the importance of the notification
//     priority: Priority.high, // set prority
//   );
//   var iOSPlatformChannelSpecifics = const DarwinNotificationDetails();
//   var platformChannelSpecifics = NotificationDetails(
//     android: androidPlatformChannelSpecifics,
//     iOS: iOSPlatformChannelSpecifics,
//   );
//   await _notification.zonedSchedule(
//       id,
//       "notification title",
//       'Message goes here',
//       timezone.TZDateTime.now(timezone.local).add(const Duration(seconds: 10)),
//       platformChannelSpecifics,
//       uiLocalNotificationDateInterpretation:
//       UILocalNotificationDateInterpretation.absoluteTime,
//       androidAllowWhileIdle: true);
// }

/*
   MainApp.navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => const SecondScreen(),
        ),
      );
   */

// onDidReceiveNotificationResponse:  (NotificationResponse notificationResponse)
// {
//
//   switch (notificationResponse.notificationResponseType) {
//     case NotificationResponseType.selectedNotification:
//       print('ads asd T1');
//       print(notificationResponse.payload);
//       //
//       // selectNotificationStream.add(notificationResponse.payload);
//       break;
//     case NotificationResponseType.selectedNotificationAction:
//       print('ads asd T2');
//       // if (notificationResponse.actionId == navigationActionId) {
//       //   selectNotificationStream.add(notificationResponse.payload);
//       // }
//       break;
//   }
// },

// logToFile("notificationTapBackground entry ").then((ondod){});
// await JuhaDataBase.instance.database;
// try {
//   // Create a new notification object
//   NotificationModel forSqlToSaveNewNotification = NotificationModel.fromMapID(
//       id.toString(), NotificationModel.staticToJsonID());
//
//   // Set fields for the new notification
//   forSqlToSaveNewNotification.id = uuid.v4().toString();
//   forSqlToSaveNewNotification.Index = id;
//   forSqlToSaveNewNotification.sender_id = '';
//   forSqlToSaveNewNotification.sender_name = '';
//   forSqlToSaveNewNotification.sender_image = '';
//   forSqlToSaveNewNotification.sender_type = '';
//   forSqlToSaveNewNotification.title = 'BCK $id';
//   forSqlToSaveNewNotification.target_url = '';
//   forSqlToSaveNewNotification.status = '';
//
//   // Handle created_at and other time-related fields
//   forSqlToSaveNewNotification.created_at = DateTime.now(); // Assign current time
//   forSqlToSaveNewNotification.seen_at = null;
//   forSqlToSaveNewNotification.expire_at = DateTime.now().add(Duration(days: 1)); // Example expiration
//
//   forSqlToSaveNewNotification.CoreOrAsk = '';
//   forSqlToSaveNewNotification.idObject = '';
//   forSqlToSaveNewNotification.mediaObject = '';
//   forSqlToSaveNewNotification.typeMedia = '';
//   forSqlToSaveNewNotification.titleObject = '';
//   forSqlToSaveNewNotification.ActionType = '';
//
//   // Store the notification in SQLite using JuhaDataBase
//   await JuhaDataBase.instance.create(forSqlToSaveNewNotification);
//   print('Notification received and stored successfully');
// } catch (exp) {
//   print('Error storing notification: ${exp.toString()}');
// }

// if (notificationResponse.payload != null) {
//   // Assuming payload contains the route to navigate
//   MyApp.navigatorKey.currentState?.pushNamed(notificationResponse.payload!);
// }
// await NotificationApi.pushNotification(id,message);

// if (notificationResponse.payload != null) {
//
// }
//   print('Notification payload: ${notificationResponse.payload}');
//
//
//    showDialog(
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

// import 'dart:io';
// Future<void> logToFile(String message) async {
//   final directory = await getApplicationDocumentsDirectory();
//   final file = File('${directory.path}/log.txt');
//   await file.writeAsString('$message\n', mode: FileMode.append);
// }
// Future<String> readLogFile() async {
//   try {
//     final directory = await getApplicationDocumentsDirectory();
//     final file = File('${directory.path}/log.txt');
//     if (await file.exists()) {
//       String contents = await file.readAsString();
//       return contents;
//     } else {
//       return 'Log file not found.';
//     }
//   } catch (e) {
//     return 'Error reading log file: $e';
//   }
// }