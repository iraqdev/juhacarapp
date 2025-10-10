import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  /// عرض رسالة توضيحية للمستخدم
  static Future<ScaffoldFeatureController<SnackBar, SnackBarClosedReason>>
      showPermissionDialog({
    required BuildContext context,
    required String title,
    required String message,
  }) async {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: Duration(milliseconds: 500)),
    );
    // return showDialog(
    //   context: context,
    //   builder: (BuildContext context) {
    //     return AlertDialog(
    //       title: Text(title),
    //       content: Text(message),
    //       actions: [
    //         TextButton(
    //           onPressed: () {
    //             Navigator.of(context).pop(); // إغلاق الحوار
    //           },
    //           child: Text("إلغاء"),
    //         ),
    //         TextButton(
    //           onPressed: () {
    //             openAppSettings(); // فتح إعدادات التطبيق
    //             Navigator.of(context).pop(); // إغلاق الحوار
    //           },
    //           child: Text("فتح الإعدادات"),
    //         ),
    //       ],
    //     );
    //   },
    // );
  }

  /// Check notification permission
  static Future<bool> checkNotificationPermission() async {
    if (await Permission.notification.isGranted) return true;
    return false;
  }

  /// Request notification permission
  static Future<bool> requestNotificationPermission(
      BuildContext context) async {
    if (Platform.isAndroid || Platform.isIOS) {
      var status = await Permission.notification.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        // openAppSettings();
        // Navigator.of(context).pop();
        return false;
        // await showPermissionDialog(
        //   context: context,
        //   title: "الاشعارات",
        //   message:
        //   "تفعيل الاشعارات ضروري لتتمكن من استخدام هذه الميزة. يمكنك تمكين الإذن من الإعدادات.",
        // );
      }
    }
    return false;
  }

  /// Check media permissions (camera, microphone)
  static Future<bool> checkMediaPermissions() async {
    var cameraStatus = await Permission.camera.status;
    var micStatus = await Permission.microphone.status;

    return cameraStatus.isGranted && micStatus.isGranted;
  }

  /// Request media permissions
  static Future<bool> requestMediaPermissions(BuildContext context) async {
    var statuses = await [Permission.camera, Permission.microphone].request();
    if (statuses.values.every((status) => status.isGranted)) {
      return true;
    } else if (statuses.values.any((status) => status.isPermanentlyDenied)) {
      // openAppSettings();
      Navigator.of(context).pop();
      return false;
      // await showPermissionDialog(
      //   context: context,
      //   title: "تحديد الوسائط",
      //   message:
      //   "تحديد الوسائط ضروري لتتمكن من استخدام هذه الميزة. يمكنك تمكين الإذن من الإعدادات.",
      // );
    }
    return false;
  }

  /// Check location permission
  static Future<bool> checkLocationPermission() async {
    var status = await Permission.locationWhenInUse.status;
    return status.isGranted;
  }

  /// Request location permission
  static Future<bool> requestLocationPermission(BuildContext context) async {
    var status = await Permission.locationWhenInUse.request();
    if (status.isGranted) {
      return true;
    } else if (status.isPermanentlyDenied) {
      // openAppSettings();
      Navigator.of(context).pop();
      return false;
      // await showPermissionDialog(
      //   context: context,
      //   title: "تحديد الموقع",
      //   message:
      //   " تحديد الموقع ضروري لتتمكن من استخدام هذه الميزة. يمكنك تمكين الإذن من الإعدادات.",
      // );
    }
    return false;
  }

  /// Check phone permission
  static Future<bool> checkCallPermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.phone.status;
      return status.isGranted;
    }
    return false; // Phone permission not required on iOS
  }

  /// Request phone permission
  static Future<bool> requestCallPermission(BuildContext context) async {
    if (Platform.isAndroid) {
      var status = await Permission.phone.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        // openAppSettings();
        Navigator.of(context).pop();
        return false;
        // await showPermissionDialog(
        //   context: context,
        //   title: "الوصول إلى المكالمات",
        //   message:
        //   "الوصول إلى اجراء المكالمات ضروري لتتمكن من استخدام هذه الميزة. يمكنك تمكين الإذن من الإعدادات.",
        // );
      }
    }
    return false;
  }

  /// Helper function to determine the Android version as an integer
  static Future<int> _getAndroidVersion() async {
    int sdkInt = 0;
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      sdkInt = androidInfo.version.sdkInt; // Get API level
      // Android 13+
    }
    print('_getAndroidVersion');
    print(sdkInt);
    return sdkInt; // Not Android
  }

  /// Check Photos and Videos permission
  static Future<bool> checkPhotosPermission() async {
    // if (Platform.isAndroid) {
    //   int androidVersion = await _getAndroidVersion();

    //   print('androidVersion');
    //   print(androidVersion);
    //   // Android 13+ (API 33 and above)
    //   if (androidVersion >= 33) {
    //     bool photosGranted = await Permission.photos.isGranted ||
    //         (await Permission.photos.request()).isGranted;
    //     bool videosGranted = await Permission.videos.isGranted ||
    //         (await Permission.videos.request()).isGranted;

    //     if (photosGranted && videosGranted) {
    //       return true;
    //     }
    //   }

    //   // Android 10-12 (API 29-32) - Scoped Storage
    //   if (androidVersion >= 29 && androidVersion < 33) {
    //     bool storageGranted = await Permission.storage.isGranted ||
    //         (await Permission.storage.request()).isGranted;

    //     if (storageGranted) {
    //       return true;
    //     }
    //   }

    //   // Android <10 (API 28 and below)
    //   if (androidVersion < 29) {
    //     bool readStorageGranted = await Permission.storage.isGranted ||
    //         (await Permission.storage.request()).isGranted;

    //     if (readStorageGranted) {
    //       return true;
    //     }
    //   }
    // } else
    if (Platform.isIOS) {
      // Handle iOS photos permission
      var status = await Permission.photos.status;
      if (status.isGranted || status.isLimited) {
        return true;
      } else if ((await Permission.photos.request()).isGranted) {
        return true;
      }
    } else if (Platform.isAndroid) {
      return true;
    }

    // Permission not granted
    return false;
  }

  /// Request Photos and Videos permission

  static Future<bool> requestPhotosPermission(BuildContext context) async {
    if (Platform.isAndroid) {
      // // Request necessary permissions individually
      // var statuses = await checkPhotosPermission();
      // if (!statuses) openAppSettings();

      return true;
    } else if (Platform.isIOS) {
      // Request permissions for iOS
      var status = await Permission.photos.request();

      if (status.isGranted || status.isLimited) {
        return true;
      }

      // Handle permanently denied permissions for iOS
      if (status.isPermanentlyDenied) {
        // openAppSettings();
        Navigator.of(context).pop();
        return false;
        // await showPermissionDialog(
        //   context: context,
        //   title: "الوصول إلى الصور",
        //   message:
        //   "الوصول إلى مكتبة الصور ضروري لتتمكن من استخدام هذه الميزة. يمكنك تمكين الإذن من الإعدادات.",
        // );
      }
    }

    return false;
  }
}
