// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// class MediaPermissionHandlerPage extends StatefulWidget {
//   @override
//   _MediaPermissionHandlerPageState createState() => _MediaPermissionHandlerPageState();
// }
//
// class _MediaPermissionHandlerPageState extends State<MediaPermissionHandlerPage> {
//   PermissionStatus _photoPermissionStatus = PermissionStatus.denied;
//   PermissionStatus _videoPermissionStatus = PermissionStatus.denied;
//   bool isEnglish = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _checkPermissions();
//   }
//
//   Future<void> _checkPermissions() async {
//     if (Platform.isIOS) {
//       _photoPermissionStatus = await Permission.photos.status;
//       // iOS does not have a separate video permission, so we only handle photos here
//     } else {
//       _photoPermissionStatus = await Permission.photos.status;
//       _videoPermissionStatus = await Permission.videos.status; // Check video permission specifically on Android
//     }
//
//     setState(() {});
//   }
//
//   Future<void> _requestPermissions() async {
//     if (Platform.isIOS) {
//       _photoPermissionStatus = await Permission.photos.request();
//       // Force a refresh of the permission status
//       _photoPermissionStatus = await Permission.photos.status;
//     } else {
//       _photoPermissionStatus = await Permission.photos.request();
//       _videoPermissionStatus = await Permission.videos.request(); // Request video permission on Android
//     }
//
//     if (_photoPermissionStatus.isPermanentlyDenied || _videoPermissionStatus.isPermanentlyDenied) {
//       _showOpenSettingsDialog();
//     } else {
//       setState(() {});
//     }
//   }
//
//   void _showOpenSettingsDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(isEnglish ? 'Permissions Required' : 'يتطلب الأذونات'),
//         content: Text(
//             isEnglish ? 'Some permissions are permanently denied. Please go to settings and enable them manually.'
//                 : 'بعض الأذونات مرفوضة بشكل دائم. يرجى الانتقال إلى الإعدادات وتمكينها يدويًا.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: Text(isEnglish ? 'Cancel' : 'إلغاء'),
//           ),
//           TextButton(
//             onPressed: () {
//               openAppSettings();
//               Navigator.of(context).pop();
//             },
//             child: Text(isEnglish ? 'Open Settings' : 'فتح الإعدادات'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(isEnglish ? 'Photo & Video Permissions' : 'أذونات الصور والفيديو',style: TextStyle(fontSize: 16),),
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
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 isEnglish ? 'Please grant the following permissions:' : 'يرجى منح الأذونات التالية:',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 20),
//               _buildPermissionItem(
//                 isEnglish ? 'Photos' : 'الصور',
//                 _photoPermissionStatus,
//                 isEnglish ? 'Allows the app to access your photos.' : 'يسمح للتطبيق بالوصول إلى صورك.',
//                 onRequest: () => _requestPermissions(),
//               ),
//               if (Platform.isAndroid)
//                 _buildPermissionItem(
//                   isEnglish ? 'Videos' : 'الفيديو',
//                   _videoPermissionStatus,
//                   isEnglish ? 'Allows the app to access your videos.' : 'يسمح للتطبيق بالوصول إلى مقاطع الفيديو.',
//                   onRequest: () => _requestPermissions(),
//                 ),
//               SizedBox(height: 30),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: _requestPermissions,
//                   child: Text(isEnglish ? 'Request Photo and Video Permissions' : 'طلب أذونات الصور والفيديو'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPermissionItem(
//       String title,
//       PermissionStatus status,
//       String subtitle, {
//         required VoidCallback onRequest,
//       }) {
//     final isGranted = status == PermissionStatus.granted;
//
//     return ListTile(
//       title: Text(title),
//       subtitle: Text(subtitle),
//       trailing: Icon(
//         isGranted ? Icons.check_circle : Icons.warning,
//         color: isGranted ? Colors.green : Colors.red,
//       ),
//       onTap: onRequest,
//     );
//   }
// }
