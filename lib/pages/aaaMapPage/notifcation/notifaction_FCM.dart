//
// import 'package:app_badge_plus/app_badge_plus.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// Future _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   print("Handling a background message: ${message.messageId}");
// }
// class notifaction_FCM extends StatefulWidget {
//   const notifaction_FCM({Key? key}) : super(key: key);
//
//   @override
//   _notifaction_FCMState createState() => _notifaction_FCMState();
// }
//
// class _notifaction_FCMState extends State<notifaction_FCM> {
//
//
//   late int _totalNotifications;
//   late final FirebaseMessaging _messaging;
//   PushNotification? _notificationInfo;
//   void requestAndRegisterNotification() async {
//     // 1. Initialize the Firebase app
//
//
//     // 2. Instantiate Firebase Messaging
//     _messaging = FirebaseMessaging.instance;
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//
//     // 3. On iOS, this helps to take the user permissions
//     NotificationSettings settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       provisional: false,
//       sound: true,
//     );
//
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       print('User granted permission');
//       String? token = await _messaging.getToken();
//       print("The token is "+token!);
//       // For handling the received notifications
//       FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//         // Parse the message received
//         PushNotification notification = PushNotification(
//           title: message.notification?.title,
//           body: message.notification?.body,
//         );
//
//         setState(() {
//           _notificationInfo = notification;
//           _totalNotifications++;
//         });
//         if (_notificationInfo != null) {
//           // For displaying the notification as an overlay
//           print('overlay ' +_notificationInfo!.title!);
//           // showSimpleNotification(
//           //   Text(_notificationInfo!.title!),
//           //   leading: NotificationBadge(totalNotifications: _totalNotifications),
//           //   subtitle: Text(_notificationInfo!.body!),
//           //   background: Colors.cyan.shade700,
//           //   duration: Duration(seconds: 2),
//           // );
//         }
//       });
//     } else {
//       print('User declined or has not accepted permission');
//     }
//   }
//   // For handling notification when the app is in terminated state
//   checkForInitialMessage() async {
//     await Firebase.initializeApp();
//     RemoteMessage? initialMessage =
//     await FirebaseMessaging.instance.getInitialMessage();
//
//     if (initialMessage != null) {
//       PushNotification notification = PushNotification(
//         title: initialMessage.notification?.title,
//         body: initialMessage.notification?.body,
//       );
//       setState(() {
//         _notificationInfo = notification;
//         _totalNotifications++;
//       });
//     }
//   }
//   @override
//   void initState(){
//     requestAndRegisterNotification();
//     // FlutterAppBadger.removeBadge();
//     AppBadgePlus.updateBadge(0);
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       PushNotification notification = PushNotification(
//         title: message.notification?.title,
//         body: message.notification?.body,
//       );
//       // FlutterAppBadger.removeBadge();
//       AppBadgePlus.updateBadge(0);
//       /*
//        // Navigate into pages, avoiding to open the notification details page over another details page already opened
//     MyApp.navigatorKey.currentState?.pushNamedAndRemoveUntil('/notification-page',
//             (route) => (route.settings.name != '/notification-page') || route.isFirst,
//         arguments: receivedAction);
//        */
//       setState(() {
//         _notificationInfo = notification;
//         _totalNotifications++;
//       });
//     });
//     checkForInitialMessage();
//     _totalNotifications = 0;
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Notify'), systemOverlayStyle: SystemUiOverlayStyle.light,
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             'App for capturing Firebase Push Notifications',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Colors.black,
//               fontSize: 20,
//             ),
//           ),
//           SizedBox(height: 16.0),
//           NotificationBadge(totalNotifications: _totalNotifications),
//           SizedBox(height: 16.0),
//           _notificationInfo != null
//               ? Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'TITLE: ${_notificationInfo!.title}',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16.0,
//                 ),
//               ),
//               SizedBox(height: 8.0),
//               Text(
//                 'BODY: ${_notificationInfo!.body}',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16.0,
//                 ),
//               ),
//             ],
//           )
//               : Container(),
//         ],
//       ),
//     );
//   }
// }
// class NotificationBadge extends StatelessWidget {
//   final int totalNotifications;
//
//   const NotificationBadge({required this.totalNotifications});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 40.0,
//       height: 40.0,
//       decoration: new BoxDecoration(
//         color: Colors.red,
//         shape: BoxShape.circle,
//       ),
//       child: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Text(
//             '$totalNotifications',
//             style: TextStyle(color: Colors.white, fontSize: 20),
//           ),
//         ),
//       ),
//     );
//   }
// }
// class PushNotification {
//   PushNotification({
//     this.title,
//     this.body,
//   });
//   String? title;
//   String? body;
// }