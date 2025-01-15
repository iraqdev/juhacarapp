import 'package:flutter/material.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';

Future<String?> showImageSourceDialog(BuildContext context, {bool isArabic = true}) async {
  return showDialog<String>(
    context: context,
    builder: (BuildContext context) {
      return
        Directionality(
          textDirection: isArabic ? TextDirection.ltr : TextDirection.rtl,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            title: Text(
              isArabic ? 'اختر مصدر الصورة' : 'Select Image Source',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            content: Text(
              isArabic
                  ? 'هل ترغب في التقاط صورة بالكاميرا أو اختيار صورة من المعرض؟'
                  : 'Would you like to pick an image from the camera or the gallery?',
              style: TextStyle(fontSize: 16),
            ),
            actions: [
              TextButton.icon(
                onPressed: ()async {

        bool granted =await PermissionHelper.requestMediaPermissions(context);
        granted?
        Navigator.of(context).pop('camera')
            :
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));

        ;
                },
                icon: Icon(Icons.camera_alt, color: Colors.blue),
                label: Text(
                  isArabic ? 'الكاميرا' : 'Camera',
                  style: TextStyle(fontSize: 14, color: Colors.blue),
                ),
              ),
              TextButton.icon(
                // onPressed: () {
                //   Navigator.of(context).pop('gallery');
                // },

                onPressed: ()async {

                  bool granted =await PermissionHelper.requestPhotosPermission(context);
                  granted?
                  Navigator.of(context).pop('gallery')
                      :
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));

                  ;
                },

                icon: Icon(Icons.photo_library, color: Colors.green),
                label: Text(
                  isArabic ? 'المعرض' : 'Gallery',
                  style: TextStyle(fontSize: 14, color: Colors.green),
                ),
              ),
            ],
          ),
        );
    },
  );
}
