import 'package:permission_handler/permission_handler.dart';

Future<void> requestManageExternalStoragePermission() async {
  var status = await Permission.manageExternalStorage.status;
  if (!status.isGranted) {
    await Permission.manageExternalStorage.request();
  }
}
