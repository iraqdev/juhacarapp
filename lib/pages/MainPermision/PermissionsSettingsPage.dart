// import 'package:flutter/material.dart';
// import 'package:juhacar/pages/MainPermision/requestPermission.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'dart:io' show Platform;
//
// class PermissionsSettingsPage extends StatefulWidget {
//   @override
//   _PermissionsSettingsPageState createState() =>
//       _PermissionsSettingsPageState();
// }
//
// class _PermissionsSettingsPageState extends State<PermissionsSettingsPage> {
//   Map<Permission, PermissionStatus> _permissionsStatus = {};
//   bool isEnglish = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _checkAllPermissions();
//   }
//
//   Future<void> _checkAllPermissions() async {
//     List<Permission> permissions = [
//       Permission.camera,
//       Permission.microphone,
//       Permission.location,
//       Permission.contacts,
//
//       Platform.isIOS
//           ? Permission.calendarFullAccess
//           : Permission.calendarFullAccess,
//     ];
//     if (Platform.isAndroid) {
//       permissions.add(Permission.photos);
//     }
//
//     // Only add Android-specific permissions if the platform is Android
//     if (Platform.isAndroid) {
//       permissions.addAll([
//         Permission.sms,
//         Permission.phone,
//         Permission.manageExternalStorage,
//       ]);
//     }
//
//     Map<Permission, PermissionStatus> statuses = await permissions.request();
//
//     setState(() {
//       _permissionsStatus = statuses;
//     });
//   }
//
//   Future<void> _requestPermission(Permission permission) async {
//     print(permission);
//
//       final status = await permission.request();
//       if (mounted) {
//         setState(() {
//           _permissionsStatus[permission] = status;
//         });
//       }
//
//   }
//
//   // Future<void> checkPermissions(
//   //     BuildContext context, Permission permissionP) async {
//   //   // PermissionStatus cameraPermission = await Permission.camera.status;
//   //   // PermissionStatus photoPermission = await (Platform.isIOS ? Permission.photos : Permission.storage).status;
//   //   PermissionStatus photoPermission = await Permission.storage.status;
//   //   // Request permissions if they are denied, limited, or restricted
//   //   //cameraPermission.isDenied ||.  || photoPermission.isLimited
//   //   if (photoPermission.isDenied) {
//   //     // Request permissions based on platform
//   //     // Map<Permission, PermissionStatus>
//   //     final statuses = await Permission.storage.request();
//   //     // [
//   //     //   Permission.camera,
//   //     //   Platform.isIOS ? Permission.photos : Permission.storage,
//   //     // ].request();
//   //
//   //     // if (statuses[Permission.camera]!.isDenied || statuses[Platform.isIOS ? Permission.photos : Permission.storage]!.isDenied) {
//   //     if (statuses.isDenied) {
//   //       print('Permissions not granted');
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text('Camera or photo permissions not granted')),
//   //       );
//   //       // Prompt the user to go to settings to grant full access
//   //       if (await showPermissionDialog(context)) {
//   //         bool res = await openAppSettings();
//   //
//   //         if (mounted) {
//   //           setState(() async {
//   //             if (res == true) {
//   //               _permissionsStatus[permissionP] =
//   //                   await Permission.storage.status;
//   //             }
//   //           });
//   //         }
//   //       }
//   //     }
//   //     // else if (Platform.isIOS && statuses[Permission.photos]!.isLimited) {
//   //     //  print('Limited access to photos');
//   //     //  ScaffoldMessenger.of(context).showSnackBar(
//   //     //    SnackBar(content: Text('Limited photo access. Go to settings to allow full access.')),
//   //     //  );
//   //     //  // Prompt the user to go to settings to grant full access
//   //     //  if (await showPermissionDialog(context)) {
//   //     //    openAppSettings();
//   //     //  }
//   //   } else {
//   //     if (mounted) {
//   //       setState(() {
//   //         _permissionsStatus[permissionP] = photoPermission;
//   //       });
//   //     }
//   //     print('Permissions granted');
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(content: Text('Permissions granted')),
//   //     );
//   //   }
//   //   // }
//   //   // Handle permanently denied permissions
//   //   if (await Permission.storage.isPermanentlyDenied) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(
//   //           content:
//   //               Text('Please enable camera and photo permissions in settings')),
//   //     );
//   //     if (await showPermissionDialog(context)) {
//   //       bool res = await openAppSettings();
//   //       if (mounted) {
//   //         setState(() async {
//   //           if (res == true) {
//   //             _permissionsStatus[permissionP] =
//   //             await Permission.storage.status;
//   //           }
//   //         });
//   //       }
//   //     }
//   //   }
//   //   // // Handle permanently denied permissions
//   //   // if (await Permission.camera.isPermanentlyDenied || await (Platform.isIOS ? Permission.photos : Permission.storage).isPermanentlyDenied) {
//   //   //   ScaffoldMessenger.of(context).showSnackBar(
//   //   //     SnackBar(content: Text('Please enable camera and photo permissions in settings')),
//   //   //   );
//   //   //   if (await showPermissionDialog(context)) {
//   //   //     openAppSettings();
//   //   //   }
//   //   // }
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           title: Text(isEnglish ? 'Permissions Settings' : 'إعدادات الأذونات'),
//           actions: [
//             IconButton(
//               icon: Icon(Icons.language),
//               onPressed: () {
//                 setState(() {
//                   isEnglish = !isEnglish;
//                 });
//               },
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   isEnglish
//                       ? 'Please grant the following permissions:'
//                       : 'يرجى منح الأذونات التالية:',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 20),
//                 _buildPermissionItem(
//                   isEnglish ? 'Camera' : 'الكاميرا',
//                   Permission.camera,
//                   isEnglish
//                       ? 'Allows the app to take photos and videos.'
//                       : 'يسمح للتطبيق بالتقاط الصور والفيديو.',
//                 ),
//                 _buildPermissionItem(
//                   isEnglish ? 'Microphone' : 'الميكروفون',
//                   Permission.microphone,
//                   isEnglish
//                       ? 'Allows the app to record audio.'
//                       : 'يسمح للتطبيق بتسجيل الصوت.',
//                 ),
//                 _buildPermissionItem(
//                   isEnglish ? 'Location' : 'الموقع',
//                   Permission.location,
//                   isEnglish
//                       ? 'Allows the app to access your location.'
//                       : 'يسمح للتطبيق بالوصول إلى موقعك.',
//                 ),
//                 if (Platform.isAndroid)
//                   _buildPermissionItem(
//                     isEnglish ? 'Phone' : 'الهاتف',
//                     Permission.phone,
//                     isEnglish
//                         ? 'Allows the app to make phone calls.'
//                         : 'يسمح للتطبيق بإجراء المكالمات.',
//                   ),
//                 _buildPermissionItem(
//                   isEnglish ? 'Contacts' : 'جهات الاتصال',
//                   Permission.contacts,
//                   isEnglish
//                       ? 'Allows the app to access your contacts.'
//                       : 'يسمح للتطبيق بالوصول إلى جهات الاتصال.',
//                 ),
//                 _buildPermissionItem(
//                   isEnglish ? 'Calendar' : 'التقويم',
//                   Platform.isIOS
//                       ? Permission.calendarFullAccess
//                       : Permission.calendar,
//                   isEnglish
//                       ? 'Allows the app to access your calendar events.'
//                       : 'يسمح للتطبيق بالوصول إلى أحداث التقويم.',
//                 ),
//                 if (Platform.isAndroid)
//                   _buildPermissionItem(
//                     isEnglish ? 'SMS' : 'الرسائل',
//                     Permission.sms,
//                     isEnglish
//                         ? 'Allows the app to send and receive SMS.'
//                         : 'يسمح للتطبيق بإرسال واستقبال الرسائل.',
//                   ),
//                 // if (Platform.isAndroid)
//                 //   _buildPermissionItem(
//                 //     isEnglish ? 'Photos & Videos' : 'الصور والفيديو',
//                 //     Platform.isIOS
//                 //         ? Permission.photos
//                 //         : Permission.storage, // Adjusted for platform
//                 //     isEnglish
//                 //         ? 'Allows the app to access your photos and videos.'
//                 //         : 'يسمح للتطبيق بالوصول إلى الصور والفيديو.',
//                 //   ),
//                 if (Platform.isAndroid)
//                   _buildPermissionItem(
//                     isEnglish
//                         ? 'Manage External Storage'
//                         : 'إدارة التخزين الخارجي',
//                     Permission.manageExternalStorage,
//                     isEnglish
//                         ? 'Allows the app to manage external storage.'
//                         : 'يسمح للتطبيق بإدارة التخزين الخارجي.',
//                   ),
//                 SizedBox(height: 30),
//                 Center(
//                   child: ElevatedButton(
//                     onPressed: _checkAllPermissions,
//                     child: Text(isEnglish
//                         ? 'Request All Permissions'
//                         : 'طلب جميع الأذونات'),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPermissionItem(
//       String title, Permission permission, String subtitle) {
//     final status = _permissionsStatus[permission];
//     final isGranted = status == PermissionStatus.granted;
//
//     // checkPermissions
//     return ListTile(
//       title: Text(title),
//       subtitle: Text(subtitle),
//       trailing: Icon(
//         isGranted ? Icons.check_circle : Icons.warning,
//         color: isGranted ? Colors.green : Colors.red,
//       ),
//       onTap: () {
//         print(permission);
//         print(status);
//         print(isGranted);
//         _requestPermission(permission);
//       },
//       //_requestPermission(permission)
//     );
//   }
//
//   String _getStatusText(PermissionStatus? status) {
//     switch (status) {
//       case PermissionStatus.granted:
//         return isEnglish ? 'Granted' : 'مسموح';
//       case PermissionStatus.denied:
//         return isEnglish ? 'Denied' : 'مرفوض';
//       case PermissionStatus.permanentlyDenied:
//         return isEnglish ? 'Permanently Denied' : 'مرفوض دائمًا';
//       case PermissionStatus.restricted:
//         return isEnglish ? 'Restricted' : 'مقيّد';
//       case PermissionStatus.limited:
//         return isEnglish ? 'Limited' : 'محدود';
//       default:
//         return isEnglish ? 'Unknown' : 'غير معروف';
//     }
//   }
// }
