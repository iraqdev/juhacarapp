// import 'package:permission_handler/permission_handler.dart';
// import 'package:flutter/material.dart';
// import 'dart:io' show Platform;  // To detect the platform
//
// Future<void> checkPermissions(BuildContext context) async {
//   // Check for camera and photo/gallery permission status
//   PermissionStatus cameraPermission = await Permission.camera.status;
//   PermissionStatus storagePermission = await Permission.photos.status;
//
//   // Handle scenario for iOS or Android if necessary
//   if (Platform.isIOS) {
//     print('Running on iOS');
//   } else if (Platform.isAndroid) {
//     print('Running on Android');
//   }
//
//   // Request permission if denied or limited
//   if (cameraPermission.isDenied || storagePermission.isDenied || storagePermission.isLimited) {
//     // Request both camera and photo permissions
//     Map<Permission, PermissionStatus> statuses = await [
//       Permission.camera,
//       Permission.photos,
//     ].request();
//
//     if (statuses[Permission.camera]!.isDenied || statuses[Permission.photos]!.isDenied) {
//       print('Permissions not granted');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Permissions not granted')),
//       );
//       // Prompt the user to go to settings to grant full access
//       if (await showPermissionDialog(context)) {
//         openAppSettings();
//       }
//     } else if (statuses[Permission.photos]!.isLimited) {
//       print('Limited access to photos');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Limited photo access. Go to settings to allow full access.')),
//       );
//       // Prompt the user to go to settings to grant full access
//       if (await showPermissionDialog(context)) {
//         openAppSettings();
//       }
//     } else {
//       print('Permissions granted');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Permissions granted')),
//       );
//
//     }
//   }
//
//   // Handle permanently denied permissions
//   if (await Permission.camera.isPermanentlyDenied || await Permission.photos.isPermanentlyDenied) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Please enable permissions in settings')),
//     );
//
//     // Open the app settings page
//     if (await showPermissionDialog(context)) {
//       openAppSettings();
//     }
//   }
// }
//
// // Function to show a permission dialog when user needs to enable from settings
// Future<bool> showPermissionDialog(BuildContext context) async {
//   return await showDialog<bool>(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: Text('Permissions Required'),
//       content: Text('The app requires full access to photos and the camera. Please go to settings to enable the required permissions.'),
//       actions: [
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop(false);  // Do not open settings
//           },
//           child: Text('Cancel'),
//         ),
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop(true);   // Open settings
//           },
//           child: Text('Open Settings'),
//         ),
//       ],
//     ),
//   ) ?? false;
// }
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;

Future<void> checkPermissions(BuildContext context) async {
  // Check permission status for photos and videos
  PermissionStatus photoPermission = await Permission.photos.status;
  PermissionStatus videoPermission = PermissionStatus.denied; // default for iOS

  // On Android, check for separate video permission if available
  if (Platform.isAndroid) {
    videoPermission = await Permission.videos.status;
  }

  // Request permissions if any are denied or limited
  if (photoPermission.isDenied || videoPermission.isDenied || photoPermission.isLimited) {
    // Request permissions based on platform
    Map<Permission, PermissionStatus> statuses = await [
      Permission.photos,
      if (Platform.isAndroid) Permission.videos,
    ].request();

    if (statuses[Permission.photos]!.isDenied || (Platform.isAndroid && statuses[Permission.videos]!.isDenied)) {
      // Permissions not granted
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Photo or video permissions not granted')),
      );
      // Show dialog to prompt settings access for permissions
      if (await showPermissionDialog(context)) {
        openAppSettings();
      }
    } else if (Platform.isAndroid && statuses[Permission.photos]!.isLimited) {
      // Limited access to photos (Android 14+)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Limited photo access. Go to settings to allow full access.')),
      );
      if (await showPermissionDialog(context)) {
        openAppSettings();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Permissions granted')),
      );
    }
  }

  // Handle permanently denied permissions
  if (await Permission.photos.isPermanentlyDenied || (Platform.isAndroid && await Permission.videos.isPermanentlyDenied)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Please enable photo and video permissions in settings')),
    );
    if (await showPermissionDialog(context)) {
      openAppSettings();
    }
  }
}

// Dialog to prompt user to go to settings if permissions are permanently denied
Future<bool> showPermissionDialog(BuildContext context) async {
  return await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Permissions Required'),
      content: Text('The app requires full access to photos and videos. Please go to settings to enable the required permissions.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),  // Cancel
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),   // Open settings
          child: Text('Open Settings'),
        ),
      ],
    ),
  ) ?? false;
}

Future<void> checkPermissionsOld(BuildContext context) async {
  PermissionStatus cameraPermission = await Permission.camera.status;
  PermissionStatus photoPermission = await (Platform.isIOS ? Permission.photos : Permission.storage).status;

  // Request permissions if they are denied, limited, or restricted
  if (cameraPermission.isDenied || photoPermission.isDenied || photoPermission.isLimited) {
    // Request permissions based on platform
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Platform.isIOS ? Permission.photos : Permission.storage,
    ].request();

    if (statuses[Permission.camera]!.isDenied || statuses[Platform.isIOS ? Permission.photos : Permission.storage]!.isDenied) {
      print('Permissions not granted');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Camera or photo permissions not granted')),
      );
      // Prompt the user to go to settings to grant full access
      if (await showPermissionDialog(context)) {
        openAppSettings();
      }
    } else if (Platform.isIOS && statuses[Permission.photos]!.isLimited) {
      print('Limited access to photos');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Limited photo access. Go to settings to allow full access.')),
      );
      // Prompt the user to go to settings to grant full access
      if (await showPermissionDialog(context)) {
        openAppSettings();
      }
    } else {
      print('Permissions granted');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Permissions granted')),
      );
    }
  }

  // Handle permanently denied permissions
  if (await Permission.camera.isPermanentlyDenied || await (Platform.isIOS ? Permission.photos : Permission.storage).isPermanentlyDenied) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Please enable camera and photo permissions in settings')),
    );
    if (await showPermissionDialog(context)) {
      openAppSettings();
    }
  }
}

// // Function to show a permission dialog when user needs to enable from settings
// Future<bool> showPermissionDialog(BuildContext context) async {
//   return await showDialog<bool>(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: Text('Permissions Required'),
//       content: Text('The app requires full access to photos and the camera. Please go to settings to enable the required permissions.'),
//       actions: [
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop(false);  // Do not open settings
//           },
//           child: Text('Cancel'),
//         ),
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop(true);   // Open settings
//           },
//           child: Text('Open Settings'),
//         ),
//       ],
//     ),
//   ) ?? false;
// }
