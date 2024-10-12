// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:juhacar/MyConfigFCM/BackgroundNotificationHandler.dart';
// import 'package:juhacar/MyConfigFCM/FCMTokenManager.dart';
// import 'package:juhacar/MyConfigFCM/ForegroundNotificationHandler.dart';
// import 'package:juhacar/MyConfigFCM/builderTest/PermissionsAndToken.dart';
// import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
// import 'package:juhacar/MyToFromServer/auth_service.dart';
// import 'package:juhacar/model/userapp.dart';
// import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:provider/provider.dart';
// import 'dart:async';
// import 'dart:math' as Mathc;
// import 'strertEffectPage.dart';
//
// class SplashIntro extends StatefulWidget {
//   const SplashIntro({Key? key}) : super(key: key);
//
//   @override
//   State<SplashIntro> createState() => _SplashIntroState();
// }
//
// class _SplashIntroState extends State<SplashIntro>  with SingleTickerProviderStateMixin{
//
//
//   @override
//   void initState() {
//
//     super.initState();
//
//     getTokenAndCheck();
//
//
//
//   }
//
//   Future<void> getTokenAndCheck() async{
//     // await FirebaseApi().initNotification();
//     print('SplashPage');
//     AuthService authService = AuthService();
//     bool check = await authService.getUserData(context);
//     loginOrNotCheck(check);
//
//   }
//
//   loginOrNotCheck(bool IsAlreadyAuthenticated){
//     // Provider.of<MyUsersApp_Provider>(context, listen: false)
//     //     .
//     IsAlreadyAuthenticated ==true?
//     getDataFuture()
//         :
//     kIsWeb == true?
//     Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false)
//         :
//     Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
//
//   }
//
//
//   // final MyFCMManager _fcmService = MyFCMManager();
//   final fcmTokenManager = FCMTokenManager();
//   getDataFuture() async {
//     MyUsersApp_Provider userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//
//     fcmTokenManager.initializeFCM(context,userProvider.userApp.tokenFMC.toString());
//
//     // _fcmService.initializeFCM(context);
//
//     print('fcmTokenManager');
//     // //new FCM control
//     // final foregroundNotificationHandler = ForegroundNotificationHandler();
//     // foregroundNotificationHandler.handleForegroundNotifications();
//     //
//     // // Wait for Firebase messaging to be ready before setting up the background handler
//     // await FirebaseMessaging.instance.isSupported(); // This might not be strictly necessary, but it's a good check
//     //
//     // // Now set up the background notification handler
//     // final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//     //
//     // final backgroundNotificationHandler = BackgroundNotificationHandler(flutterLocalNotificationsPlugin);
//     // backgroundNotificationHandler.setupBackgroundNotificationHandler();
//     // //end new fcm
//     GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
//     await gSpecialLocalDataProvider.getDataFuture(userProvider.userApp.role.toString(), userProvider.userApp.token.toString(),userProvider.userApp.id.toString());
//
//     goToPage();
//   }
//
//   goToPage(){
//
//     MyUsersApp_Provider userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//     UserApp userApp =   userProvider.userApp;
//     String role = userApp.role.toString();
//     if (role == 'developer') {
//       Navigator.of(context).pushNamedAndRemoveUntil('/homedeveloper', (route) => false);
//     }
//     else  if (role == 'FullAdmin') {
//       Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
//     }
//     else  if (role == 'store') {
//       print('store');
//       Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
//     }
//     else  if (role == 'user') {
//       Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
//     }
//     else {
//       Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
//     }
//
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//
//           double screenWidth = constraints.maxWidth;
//           double screenHeight = constraints.maxHeight;
//
//           // Calculate responsive values (using percentages for better adaptability)
//           double buttonRowTop = screenHeight * 0.55;
//           double textTop = buttonRowTop + screenHeight * 0.05;
//           double imageTop = screenHeight * 0.25;
//           double bottomTextSpacing = screenHeight * 0.03;
//
//           // Calculate a scale factor based on screen size
//           double scaleFactor = Mathc.min(screenWidth / 414, screenHeight / 896); // Assuming 414x896 is your base design size
//
//           // Responsive font sizes (scaled)
//           double headingFontSize = 32.0 * scaleFactor * MediaQuery.of(context).textScaleFactor;
//           double subheadingFontSize = 16.0 * scaleFactor * MediaQuery.of(context).textScaleFactor;
//           double buttonFontSize = 16.0 * scaleFactor * MediaQuery.of(context).textScaleFactor;
//
//           // Detect screen type
//           bool isMobile = MediaQuery.of(context).size.shortestSide < 600;
//
//           // Get the width of the strertEffectPage widget (scaled)
//           double strertEffectPageWidth = ((MediaQuery.of(context).size.width/10)+50) * scaleFactor; // Replace with the actual width, also scaled
//
//           return Container(
//             width: screenWidth,
//             height: screenHeight,
//             clipBehavior: Clip.antiAlias,
//             decoration: ShapeDecoration(
//               color: Colors.black,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(18 * scaleFactor), // Scale border radius
//               ),
//             ),
//             child: Stack(
//               children: [
//
//
//
//
//                 Positioned(
//                   left: strertEffectPageWidth,//screenWidth / 2 - 97 * scaleFactor, // Center the image (scaled)
//                   top: imageTop,
//                   child: Image.asset(
//                     "assets/juhacarimg/whitejuhacar.png",
//                     height: 88 * scaleFactor, // Scale image height
//                     width: 194 * scaleFactor, // Scale image width
//                   ),
//                 ),
//                 Positioned(
//                   left:strertEffectPageWidth,// screenWidth / 2 - 150 * scaleFactor, // Center the row horizontally (scaled)
//                   top: buttonRowTop,
//                   child: Container(
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         _buildButton("اقترح", buttonFontSize,scaleFactor),
//                         SizedBox(width: 8 * scaleFactor), // Scale spacing
//                         _buildButton("استشر", buttonFontSize,scaleFactor),
//                         SizedBox(width: 8 * scaleFactor), // Scale spacing
//                         _buildButton("تواصل", buttonFontSize,scaleFactor),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   left:   strertEffectPageWidth,
//                   top: textTop,
//                   child: SizedBox(
//                     // width: screenWidth - (isMobile ? 0 : strertEffectPageWidth),
//                     child: Text(
//                       'انشئ حسابك\nو تواصل داخل التطبيق\nلتجربة استثنائية',
//                       // 'اوجد كل ما تحتاجه لسيارتك\nو من افضل المناشئ العالمية',
//                       textAlign:  TextAlign.left,//isMobile ? TextAlign.center :
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: headingFontSize,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   left:  strertEffectPageWidth,
//                   bottom: bottomTextSpacing * 3,
//                   child: SizedBox(
//                     // width: screenWidth - (isMobile ? 0 : strertEffectPageWidth),
//                     child: Directionality(
//                       textDirection: TextDirection.rtl,
//                       child: Text(
//                         'مع جحا كار، ما تحتار...',
//                         textAlign: isMobile ? TextAlign.center : TextAlign.left,
//                         style: TextStyle(
//                           color: Color(0xFF606060),
//                           fontSize: subheadingFontSize,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 StreetEffectPage(constraints, scaleFactor), // Pass constraints and scaleFactor
//
//
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
// // Helper function to build buttons (scaled)
//   Widget _buildButton(String text, double fontSize,double scaleFactor) {
//     return Container(
//       width: 100 * scaleFactor, // Scale button width
//       height: 32 * scaleFactor, // Scale button height
//       decoration: ShapeDecoration(
//         color: Color(0xFF1E1E1E),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4 * scaleFactor)), // Scale border radius
//       ),
//       child: Center(
//         child: Text(
//           text,
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: fontSize,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
//
// }
