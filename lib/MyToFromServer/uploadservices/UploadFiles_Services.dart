import 'dart:async';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import 'dart:io';
var uuid = Uuid();
class UploadFiles_Services {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  //delete image
  //delete list image
  //replace image
  Future<List<String>> uploadImageReturnlistPath(List<File> images,
      String token) async {
    List<String> imageUrls = [];
    if (images.length > 0) {
      for (int i = 0; i < images.length; i++) {
        String st1 = images[i].path;
        List<String> lst = st1.split("/");
        String OrginalName = lst[lst.length - 1];
        OrginalName = uuid.v1() + OrginalName;
        String? str = await uploadImage(images[i].path, '', token, OrginalName);


        if (str != null)
          imageUrls.add(OrginalName);
      }
    }
    return imageUrls;
  }

  Future<String?> uploadImage(filepath, url, String token,
      String filename) async {
    try {
      final file = File(filepath);
      final ref = _storage.ref().child('uploads/$filename');
      await ref.putFile(file);
      return await ref.getDownloadURL();
    } catch (_) {
      return null;
    }
  }
}