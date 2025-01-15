import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  /// عرض رسالة توضيحية للمستخدم
  static Future<void> showPermissionDialog({
    required BuildContext context,
    required String title,
    required String message,
  }) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // إغلاق الحوار
              },
              child: Text("إلغاء"),
            ),
            TextButton(
              onPressed: () {
                openAppSettings(); // فتح إعدادات التطبيق
                Navigator.of(context).pop(); // إغلاق الحوار
              },
              child: Text("فتح الإعدادات"),
            ),
          ],
        );
      },
    );
  }

  /// استدعاء الإذن مع الرسالة
  static Future<bool> requestPhotosPermissionWithDialog(BuildContext context) async {
    var status = await Permission.photos.request();

    if (status.isGranted || status.isLimited) {
      return true;
    } else if (status.isPermanentlyDenied) {
      await showPermissionDialog(
        context: context,
        title: "الوصول إلى الصور",
        message:
        "الوصول إلى مكتبة الصور ضروري لتتمكن من استخدام هذه الميزة. يمكنك تمكين الإذن من الإعدادات.",
      );
    }

    return false;
  }
}
