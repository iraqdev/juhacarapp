import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MediaAndCameraAccessWidget extends StatefulWidget {
  const MediaAndCameraAccessWidget({Key? key}) : super(key: key);

  @override
  _MediaAndCameraAccessWidgetState createState() => _MediaAndCameraAccessWidgetState();
}

class _MediaAndCameraAccessWidgetState extends State<MediaAndCameraAccessWidget> {
  String _mediaStatus = 'غير محدد';
  String _cameraStatus = 'غير محدد';

  @override
  void initState() {
    super.initState();
    _checkMediaPermission();
    _checkCameraPermission();
  }

  // Function to check media permission
  Future<void> _checkMediaPermission() async {
    PermissionStatus status = await Permission.photos.status;
    setState(() {
      _mediaStatus = status.isGranted ? 'الاذن ممنوح' : 'الاذن مرفوض';
    });
  }

  // Function to check camera permission
  Future<void> _checkCameraPermission() async {
    PermissionStatus status = await Permission.camera.status;
    setState(() {
      _cameraStatus = status.isGranted ? 'الاذن ممنوح' : 'الاذن مرفوض';
    });
  }

  // Function to request media access
  Future<void> _requestMediaAccess() async {
    PermissionStatus status = await Permission.photos.request();
    setState(() {
      _mediaStatus = status.isGranted ? 'الاذن ممنوح' : 'الاذن مرفوض';
    });
  }

  // Function to request camera access
  Future<void> _requestCameraAccess() async {
    PermissionStatus status = await Permission.camera.request();
    setState(() {
      _cameraStatus = status.isGranted ? 'الاذن ممنوح' : 'الاذن مرفوض';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Media Access
        _buildPermissionSection(
          context,
          title: "الوصول إلى الوسائط",
          status: _mediaStatus,
          onPress: _requestMediaAccess,
          icon: Icons.photo_library,
        ),
        // Camera Access
        _buildPermissionSection(
          context,
          title: "الوصول إلى الكاميرا",
          status: _cameraStatus,
          onPress: _requestCameraAccess,
          icon: Icons.camera_alt,
        ),
      ],
    );
  }

  // Widget to display permission status and button to change it
  Widget _buildPermissionSection(BuildContext context,
      {required String title, required String status, required VoidCallback onPress, required IconData icon}) {
    return Column(
      children: [
        Directionality(
          textDirection: TextDirection.rtl,
          child: ListTile(
            leading: Icon(icon, color: ColorsConstant.appBlue),
            title: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            subtitle: Text('حالة: $status'),
            trailing: ElevatedButton(
              onPressed: onPress,
              child: Text('تعديل الإذن'),
            ),
          ),
        ),

      ],
    );
  }
}
