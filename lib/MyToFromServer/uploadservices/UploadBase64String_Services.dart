import 'dart:async';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
var uuid = Uuid();
class UploadUint8List_Services {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  //delete image
  //delete list image
  //replace image
  Future<List<String>> uploadUint8ListImageReturnlistPath(List<Uint8List> images,
      String token,
      String OrginalName,
      String FileMIME,
      int FileSize
      ) async {
    List<String> imageUrls = [];
    if (images.length > 0) {
      for (int i = 0; i < images.length; i++)  {
        // String st1 = images[i].path;
        // List<String> lst = st1.split("/");
        // String OrginalName = lst[lst.length - 1];
        OrginalName = uuid.v1() + OrginalName;
        String? str = await uploadImage(images[i], '', token, OrginalName);


        if (str != null)
          imageUrls.add(OrginalName);
      }
    }
    return imageUrls;
  }

  Future<String?> uploadImage(Uint8List uint8List, url, String token,
      String filename) async {
    try {
      final ref = _storage.ref().child('uploads/$filename');
      await ref.putData(uint8List);
      return await ref.getDownloadURL();
    } catch (_) {
      return null;
    }
  }
}