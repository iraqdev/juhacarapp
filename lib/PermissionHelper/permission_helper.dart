import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {



  /// Check notification permission
  static Future<bool> checkNotificationPermission() async {
    if (await Permission.notification.isGranted) return true;
    return false;
  }



  /// Request notification permission
  static Future<bool> requestNotificationPermission() async {
    if (Platform.isAndroid || Platform.isIOS) {
      var status = await Permission.notification.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        openAppSettings();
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
  static Future<bool> requestMediaPermissions() async {
    var statuses = await [Permission.camera, Permission.microphone].request();
    if (statuses.values.every((status) => status.isGranted)) {
      return true;
    } else if (statuses.values.any((status) => status.isPermanentlyDenied)) {
      openAppSettings();
    }
    return false;
  }


  /// Check location permission
  static Future<bool> checkLocationPermission() async {
    var status = await Permission.locationWhenInUse.status;
    return status.isGranted;
  }

  /// Request location permission
  static Future<bool> requestLocationPermission() async {
    var status = await Permission.locationWhenInUse.request();
    if (status.isGranted) {
      return true;
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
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
  static Future<bool> requestCallPermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.phone.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        openAppSettings();
      }
    }
    return false;
  }

  // /// Check Photos and Videos permission
  // static Future<bool> checkPhotosPermission() async {
  //   // Permission.storage,
  //   // Permission.manageExternalStorage,
  //   if (Platform.isAndroid) {
  //     // Handle Android 13+ (READ_MEDIA_IMAGES/READ_MEDIA_VIDEO)
  //     if (await Permission.photos.status.isGranted &&
  //         await Permission.mediaLibrary.status.isGranted &&
  //         (await Permission.videos.status.isGranted)) {
  //       return true;
  //     }
  //   } else if (Platform.isIOS) {
  //     var status = await Permission.photos.status;
  //     if (status.isGranted || status.isLimited) {
  //       return true;
  //     }
  //   }
  //   return false;
  // }
  /// Helper function to determine the Android version as an integer
  static  Future<int> _getAndroidVersion() async {
    int sdkInt=0;
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      sdkInt= androidInfo.version.sdkInt; // Get API level
       // Android 13+
    }
    print('_getAndroidVersion');
    print(sdkInt);
    return sdkInt; // Not Android
  }

  /// Check Photos and Videos permission
  static Future<bool> checkPhotosPermission() async {
    if (Platform.isAndroid) {
      int androidVersion = await _getAndroidVersion();

      print('androidVersion');
      print(androidVersion);
      // Android 13+ (API 33 and above)
      if (androidVersion >= 33) {
        bool photosGranted = await Permission.photos.isGranted ||
            (await Permission.photos.request()).isGranted;
        bool videosGranted = await Permission.videos.isGranted ||
            (await Permission.videos.request()).isGranted;

        if (photosGranted && videosGranted) {
          return true;
        }
      }

      // Android 10-12 (API 29-32) - Scoped Storage
      if (androidVersion >= 29 && androidVersion < 33) {
        bool storageGranted = await Permission.storage.isGranted ||
            (await Permission.storage.request()).isGranted;

        if (storageGranted) {
          return true;
        }
      }

      // Android <10 (API 28 and below)
      if (androidVersion < 29) {
        bool readStorageGranted = await Permission.storage.isGranted ||
            (await Permission.storage.request()).isGranted;

        if (readStorageGranted) {
          return true;
        }
      }
    } else  if (Platform.isIOS) {
      // Handle iOS photos permission
      var status = await Permission.photos.status;
      if (status.isGranted || status.isLimited) {
        return true;
      } else if ((await Permission.photos.request()).isGranted) {
        return true;
      }
    }

    // Permission not granted
    return false;
  }
  /// Request Photos and Videos permission


  static Future<bool> requestPhotosPermission() async {
    if (Platform.isAndroid) {
      // Request necessary permissions individually
      var statuses = await  checkPhotosPermission();
      if(!statuses)
          openAppSettings();


      return true;


    } else if (Platform.isIOS) {
      // Request permissions for iOS
      var status = await Permission.photos.request();

      if (status.isGranted || status.isLimited) {
        return true;
      }

      // Handle permanently denied permissions for iOS
      if (status.isPermanentlyDenied) {
        openAppSettings();
      }
    }

    return false;
  }
  // static Future<bool> requestPhotosPermission() async {
  //   if (Platform.isAndroid) {
  //     // Request necessary permissions individually
  //     var statuses = await [
  //       // Permission.storage,
  //       // Permission.manageExternalStorage,
  //       Permission.mediaLibrary,
  //         Permission.photos,
  //         Permission.videos,
  //     ].request();
  //     // Check each permission status
  //     if (
  //         statuses[Permission.mediaLibrary]!.isDenied ||
  //         statuses[Permission.photos]!.isDenied ||
  //         statuses[Permission.videos]!.isDenied
  //
  //     ) {
  //       // Some permissions are denied. Handle accordingly (e.g., show a message or open app settings)
  //       if (
  //           statuses[Permission.mediaLibrary]!.isPermanentlyDenied ||
  //           statuses[Permission.photos]!.isPermanentlyDenied ||
  //           statuses[Permission.videos]!.isPermanentlyDenied
  //
  //       ) {
  //         openAppSettings();
  //       }
  //       return false;
  //     }
  //
  //     return true;
  //
  //
  //   } else if (Platform.isIOS) {
  //     // Request permissions for iOS
  //     var status = await Permission.photos.request();
  //
  //     if (status.isGranted || status.isLimited) {
  //       return true;
  //     }
  //
  //     // Handle permanently denied permissions for iOS
  //     if (status.isPermanentlyDenied) {
  //       openAppSettings();
  //     }
  //   }
  //
  //   return false;
  // }


}




/*



import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {

  /// Notify the app that permissions might have changed
  static void notifyPermissionChanges(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // if(Navigator.of(context).canPop()){
      //   Navigator.of(context).maybePop(); // Close the settings screen
      // }

    });
  }

  /// Open app settings with a notification callback
  static Future<void> openAppSettingsWithCallback(BuildContext context) async {
    await openAppSettings();
    notifyPermissionChanges(context);
    // LocationPermissionChanges(context);
    // MediaPermissionChanges(context);
    // CallPermissionChanges(context);
    // PhotosPermissionChanges(context);
  }
  static void openSettingsFun(BuildContext context) async {
    await openAppSettingsWithCallback(context);
    // Permissions will be refreshed automatically on app resume
  }

  /// Check notification permission
  static Future<bool> checkNotificationPermission() async {
    if (await Permission.notification.isGranted) return true;
    return false;
  }




  /// Request notification permission
  static Future<bool> requestNotificationPermission(BuildContext context) async {
    if (Platform.isAndroid || Platform.isIOS) {
      var status = await Permission.notification.request();
      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        openAppSettings();
        // openSettingsFun(context);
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
      openAppSettings();
      // openSettingsFun(context);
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
      openAppSettings();
      // openSettingsFun(context);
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
        openAppSettings();
        // openSettingsFun(context);
      }
    }
    return false;
  }

  /// Check Photos and Videos permission
  static Future<bool> checkPhotosPermission() async {
    if (Platform.isAndroid) {
      // Handle Android 13+ (READ_MEDIA_IMAGES/READ_MEDIA_VIDEO)
      if (await Permission.photos.status.isGranted &&
          await Permission.mediaLibrary.status.isGranted &&
          (await Permission.videos.status.isGranted)) {
        return true;
      }
    } else if (Platform.isIOS) {
      var status = await Permission.photos.status;
      if (status.isGranted || status.isLimited) {
        return true;
      }
    }
    return false;
  }

  /// Request Photos and Videos permission
  static Future<bool> requestPhotosPermission(BuildContext context) async {
    if (Platform.isAndroid) {
      // Request necessary permissions individually
      var statuses = await [
        // Permission.manageExternalStorage,
        Permission.mediaLibrary,

          // Permission.storage,
          // Permission.manageExternalStorage,
          Permission.photos,
          Permission.videos,

      ].request();

      // Check each permission status
      if (
          statuses[Permission.mediaLibrary]!.isDenied ||
          statuses[Permission.photos]!.isDenied ||
          statuses[Permission.videos]!.isDenied

      ) {
        // Some permissions are denied. Handle accordingly (e.g., show a message or open app settings)
        if (
            statuses[Permission.mediaLibrary]!.isPermanentlyDenied ||
            statuses[Permission.photos]!.isPermanentlyDenied ||
            statuses[Permission.videos]!.isPermanentlyDenied

        ) {
          openAppSettings();
          // openSettingsFun(context);
        }
        return false;
      }

      return true;


    } else if (Platform.isIOS) {
      // Request permissions for iOS
      var status = await Permission.photos.request();

      if (status.isGranted || status.isLimited) {
        return true;
      }

      // Handle permanently denied permissions for iOS
      if (status.isPermanentlyDenied) {
        openAppSettings();
        // openSettingsFun(context);
      }
    }

    return false;
  }


}

 */