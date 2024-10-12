import 'dart:async';
import 'package:juhacar/constants/global_variables.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'dart:io';
var uuid = Uuid();
class UploadFiles_Services {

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
        String? str = await uploadImage(
            images[i].path,
            uploadRoute,
            token,
            OrginalName);


        if (str != null)
          imageUrls.add(OrginalName);
      }
    }
    return imageUrls;
  }

  Future<String?> uploadImage(filepath, url, String token,
      String filename) async {
    http.MultipartRequest request = http.MultipartRequest(
        'POST', Uri.parse(url));

    //request.fields['title'] = "dummyImage";

    request.headers['x-auth-token'] = token;
    request.headers['x-auth-filename'] = filename;

    request.files.add(await http.MultipartFile.fromPath('picture', filepath));
    var res = await request.send();
    // int? cl = await res.contentLength;
    // print(cl);
    // res.stream.listen((value) {
    //   print(value);
    // });
    var resData = await res.stream.toBytes();
    var reslut = String.fromCharCodes(resData);
    print(reslut);

    return res.reasonPhrase;
  }
}