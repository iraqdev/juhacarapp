import 'dart:io';
import 'package:flutter/material.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class PermissionAndroidPage extends StatefulWidget {
  @override
  _PermissionAndroidPageState createState() => _PermissionAndroidPageState();
}

class _PermissionAndroidPageState extends State<PermissionAndroidPage>
    with WidgetsBindingObserver {
  String notificationStatus = "Unknown";
  String mediaStatus = "Unknown";
  String locationStatus = "Unknown";
  String callStatus = "Unknown";
  String photosStatus = "Unknown";
  bool isArabic = true;
  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    WidgetsBinding.instance.addObserver(this);
    updateStatuses();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Update statuses when the app resumes from settings
      updateStatuses();
    }
  }

  /// Update the status of all permissions
  Future<void> updateStatuses() async {
    notificationStatus = await PermissionHelper.checkNotificationPermission()
        ? (isArabic ? "مسموح" : "Granted")
        : (isArabic ? "مرفوض" : "Denied");

    mediaStatus = await PermissionHelper.checkMediaPermissions()
        ? (isArabic ? "مسموح" : "Granted")
        : (isArabic ? "مرفوض" : "Denied");

    locationStatus = await PermissionHelper.checkLocationPermission()
        ? (isArabic ? "مسموح" : "Granted")
        : (isArabic ? "مرفوض" : "Denied");

    if (Platform.isAndroid)
      callStatus = await PermissionHelper.checkCallPermission()
          ? (isArabic ? "مسموح" : "Granted")
          : (isArabic ? "مرفوض" : "Denied");

    photosStatus = await PermissionHelper.checkPhotosPermission()
        ? (isArabic ? "مسموح" : "Granted")
        : (isArabic ? "مرفوض" : "Denied");

    if (mounted) {
      setState(() {});
    }
  }

  void toggleLanguage() {
    isArabic = !isArabic;
    updateStatuses();
  }

  void OpenSettingFun() {
    openAppSettingsDialog();
  }

  void openAppSettingsDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isArabic ? "الانتقال إلى الإعدادات" : "Go to Settings"),
        content: Text(isArabic
            ? "يرجى منح الأذونات المطلوبة من الإعدادات."
            : "Please grant the required permissions in settings."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(isArabic ? "إلغاء" : "Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop(true);
              await openAppSettings();
            },
            child: Text(isArabic ? "فتح الإعدادات" : "Open Settings"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          title: Text(isArabic ? " الأذونات" : "Permissions"),
          actions: [
            IconButton(
              icon: Icon(Icons.settings),
              onPressed: OpenSettingFun,
              tooltip: isArabic ? 'الانتقال إلى الإعدادات' : 'Open Settings',
            ),
            IconButton(
              icon: Icon(Icons.language),
              onPressed: toggleLanguage,
              tooltip: isArabic ? 'التبديل إلى الإنجليزية' : 'Switch to Arabic',
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              buildPermissionGroup(
                title: isArabic ? "إذن الإشعارات" : "Notification Permission",
                status: notificationStatus,
                icon: Icons.notifications,
                onRequest: () async {
                  bool granted =
                      await PermissionHelper.requestNotificationPermission(
                          context);
                  setState(() {
                    notificationStatus = granted
                        ? (isArabic ? "مسموح" : "Granted")
                        : (isArabic ? "مرفوض" : "Denied");
                  });
                },
              ),
              // if (Platform.isIOS)
              buildPermissionGroup(
                title: isArabic
                    ? "إذن الوسائط، الكاميرا، والصوت"
                    : "Media, Camera, and Audio Permissions",
                status: mediaStatus,
                icon: Icons.camera_alt_outlined,
                onRequest: () async {
                  bool granted =
                      await PermissionHelper.requestMediaPermissions(context);
                  setState(() {
                    mediaStatus = granted
                        ? (isArabic ? "مسموح" : "Granted")
                        : (isArabic ? "مرفوض" : "Denied");
                  });
                },
              ),
              if (myUsersApp_Provider.userApp.role.toString() == 'store')
                buildPermissionGroup(
                  title: isArabic ? "إذن الموقع" : "Location Permission",
                  status: locationStatus,
                  icon: Icons.location_on,
                  onRequest: () async {
                    bool granted =
                        await PermissionHelper.requestLocationPermission(
                            context);
                    setState(() {
                      locationStatus = granted
                          ? (isArabic ? "مسموح" : "Granted")
                          : (isArabic ? "مرفوض" : "Denied");
                    });
                  },
                ),
              if (Platform.isAndroid)
                buildPermissionGroup(
                  title: isArabic
                      ? "إذن المكالمات الهاتفية"
                      : "Phone Call Permission",
                  status: callStatus,
                  icon: Icons.phone,
                  onRequest: () async {
                    bool granted =
                        await PermissionHelper.requestCallPermission(context);
                    setState(() {
                      callStatus = granted
                          ? (isArabic ? "مسموح" : "Granted")
                          : (isArabic ? "مرفوض" : "Denied");
                    });
                  },
                ),
              if (Platform.isIOS)
                buildPermissionGroup(
                  title: isArabic
                      ? "إذن الصور والفيديوهات"
                      : "Photos and Videos Permission",
                  status: photosStatus,
                  icon: Icons.photo,
                  onRequest: () async {
                    bool granted =
                        await PermissionHelper.requestPhotosPermission(context);
                    setState(() {
                      photosStatus = granted
                          ? (isArabic ? "مسموح" : "Granted")
                          : (isArabic ? "مرفوض" : "Denied");
                    });
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPermissionGroup({
    required String title,
    required String status,
    required IconData icon,
    required VoidCallback onRequest,
  }) {
    Color statusColor =
        status == (isArabic ? "مسموح" : "Granted") ? Colors.green : Colors.red;

    return Card(
      color: Colors.white,
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: Colors.blue),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "${isArabic ? "الحالة" : "Status"}: $status",
                    style: TextStyle(fontSize: 14, color: statusColor),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onRequest,
              child: Text(
                isArabic ? "طلب الإذن" : "Request",
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsConstant
                    .appGreen, // Set the background color to white
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:juhacar/PermissionHelper/permission_helper.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// class PermissionAndroidPage extends StatefulWidget {
//   @override
//   _PermissionAndroidPageState createState() => _PermissionAndroidPageState();
// }
//
// class _PermissionAndroidPageState extends State<PermissionAndroidPage> with WidgetsBindingObserver {
//
//   void openAppSettingsDialog() async {
//     final result = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(isArabic ? "الانتقال إلى الإعدادات" : "Go to Settings"),
//         content: Text(isArabic
//             ? "يرجى منح الأذونات المطلوبة من الإعدادات."
//             : "Please grant the required permissions in settings."),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(false),
//             child: Text(isArabic ? "إلغاء" : "Cancel"),
//           ),
//           TextButton(
//             onPressed: () async {
//               Navigator.of(context).pop(true);
//               await openAppSettings();
//             },
//             child: Text(isArabic ? "فتح الإعدادات" : "Open Settings"),
//           ),
//         ],
//       ),
//     );
//
//     if (result == true) {
//       // User opted to open settings, handle accordingly
//       print(isArabic ? "تم فتح الإعدادات" : "Settings opened");
//     }
//   }
//
//   void OpenSettingFun() {
//     openAppSettingsDialog();
//   }
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     updateStatuses();
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     super.dispose();
//   }
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     if (state == AppLifecycleState.resumed) {
//       // Update statuses when the app is resumed
//       // updateStatuses();
//     }
//   }
//
//   Future<void> openAppSettingsAndHandleCallback() async {
//     await PermissionHelper.openAppSettingsWithCallback(context);
//     // Handle any UI updates or permission refresh after returning
//     // updateStatuses();
//   }
//
//
//   String notificationStatus = "Unknown";
//   String mediaStatus = "Unknown";
//   String locationStatus = "Unknown";
//   String callStatus = "Unknown";
//   String photosStatus = "Unknown";
//   bool isArabic = true;
//
//   /// Update the status of all permissions
//   Future<void> updateStatuses() async {
//     notificationStatus = await PermissionHelper.checkNotificationPermission()
//         ? (isArabic ? "مسموح" : "Granted")
//         : (isArabic ? "مرفوض" : "Denied");
//
//     mediaStatus = await PermissionHelper.checkMediaPermissions()
//         ? (isArabic ? "مسموح" : "Granted")
//         : (isArabic ? "مرفوض" : "Denied");
//
//     locationStatus = await PermissionHelper.checkLocationPermission()
//         ? (isArabic ? "مسموح" : "Granted")
//         : (isArabic ? "مرفوض" : "Denied");
//
//     if (Platform.isAndroid)
//     callStatus = await PermissionHelper.checkCallPermission()
//         ? (isArabic ? "مسموح" : "Granted")
//         : (isArabic ? "مرفوض" : "Denied");
//
//     photosStatus = await PermissionHelper.checkPhotosPermission()
//         ? (isArabic ? "مسموح" : "Granted")
//         : (isArabic ? "مرفوض" : "Denied");
//
//     setState(() {});
//   }
//
//
//   void toggleLanguage() {
//     isArabic = !isArabic;
//     updateStatuses();
//     setState(() {
//
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(isArabic ? " الأذونات" : "Permission"),
//           actions: [
//             IconButton(
//               icon: Icon(Icons.settings),
//               onPressed: OpenSettingFun,
//               tooltip: isArabic ? 'Open setting' : 'الانتقال الى الاعدادات',
//             ),
//             IconButton(
//               icon: Icon(Icons.language),
//               onPressed: toggleLanguage,
//               tooltip: isArabic ? 'Switch to English' : 'التبديل إلى العربية',
//             ),
//
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: ListView(
//             children: [
//               buildPermissionGroup(
//                 title: isArabic ? "إذن الإشعارات" : "Notification Permission",
//                 status: notificationStatus,
//                 icon: Icons.notifications,
//                 onRequest: () async {
//                   bool granted =
//                   await PermissionHelper.requestNotificationPermission(context);
//                   setState(() {
//                     notificationStatus =
//                     granted ? (isArabic ? "مسموح" : "Granted") : (isArabic ? "مرفوض" : "Denied");
//                   });
//                 },
//               ),
//               buildPermissionGroup(
//                 title: isArabic ? "إذن الوسائط، الكاميرا، والصوت" : "Media, Camera, and Audio Permissions",
//                 status: mediaStatus,
//                 icon: Icons.linked_camera_outlined,
//                 onRequest: () async {
//                   bool granted = await PermissionHelper.requestMediaPermissions(context);
//                   setState(() {
//                     mediaStatus =
//                     granted ? (isArabic ? "مسموح" : "Granted") : (isArabic ? "مرفوض" : "Denied");
//                   });
//                 },
//               ),
//               buildPermissionGroup(
//                 title: isArabic ? "إذن الموقع" : "Location Permission",
//                 status: locationStatus,
//                 icon: Icons.location_on,
//                 onRequest: () async {
//                   bool granted =
//                   await PermissionHelper.requestLocationPermission(context);
//                   setState(() {
//                     locationStatus =
//                     granted ? (isArabic ? "مسموح" : "Granted") : (isArabic ? "مرفوض" : "Denied");
//                   });
//                 },
//               ),
//
//               if (Platform.isAndroid)
//               buildPermissionGroup(
//                 title: isArabic ? "إذن المكالمات الهاتفية" : "Phone Call Permission",
//                 status: callStatus,
//                 icon: Icons.phone,
//                 onRequest: () async {
//                   bool granted = await PermissionHelper.requestCallPermission(context);
//                   setState(() {
//                     callStatus =
//                     granted ? (isArabic ? "مسموح" : "Granted") : (isArabic ? "مرفوض" : "Denied");
//                   });
//                 },
//               ),
//               buildPermissionGroup(
//                 title: isArabic ? "إذن الصور والفيديوهات" : "Photos and Videos Permission",
//                 status: photosStatus,
//                 icon: Icons.photo,
//                 onRequest: () async {
//                   bool granted = await PermissionHelper.requestPhotosPermission(context);
//                   setState(() {
//                     photosStatus =
//                     granted ? (isArabic ? "مسموح" : "Granted") : (isArabic ? "مرفوض" : "Denied");
//                   });
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Widget for each permission group
//   Widget buildPermissionGroup({
//     required String title,
//     required String status,
//     required IconData icon,
//     required VoidCallback onRequest,
//   }) {
//     // Determine the color based on the status
//     Color statusColor = status == (isArabic ? "مسموح" : "Granted")
//         ? Colors.green
//         : Colors.red;
//     return Card(
//       elevation: 4,
//       margin: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Icon(icon, size: 36, color: Colors.blue),
//             SizedBox(width: 16),
//
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 8),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "${isArabic ? "الحالة" : "Status"}: $status",
//                         style: TextStyle(fontSize: 12, color:statusColor ),
//                       ),
//                       ElevatedButton(
//                         onPressed: onRequest,
//                         child: Text(isArabic ? "طلب الإذن" : "Request Permission",
//                             style: TextStyle(fontSize: 12),),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
