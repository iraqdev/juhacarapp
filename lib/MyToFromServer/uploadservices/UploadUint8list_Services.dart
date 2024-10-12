import 'dart:async';
import 'dart:typed_data';
import 'package:juhacar/constants/global_variables.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
var uuid = Uuid();
class UploadUint8List_Services {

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
        String? str = await uploadImage(
            images[i],
            uploadRoute,
            token,
            OrginalName);


        if (str != null)
          imageUrls.add(OrginalName);
      }
    }
    return imageUrls;
  }

  Future<String?> uploadImage(Uint8List uint8List, url, String token,
      String filename) async {


    http.MultipartRequest request = http.MultipartRequest(
        'POST', Uri.parse(url));

    request.headers['x-auth-token'] = token;
    request.headers['x-auth-filename'] = filename;

    // request.files.add(await http.MultipartFile.fromBytes('picture', filepath));
    List<int> li = List<int>.from(uint8List);
    request.files.add(
      http.MultipartFile.fromBytes(
        'file', li,
//  contentType: MediaType('application', 'octet-stream'),
        filename: filename,
      ),
    );
    var res = await request.send();

    var resData = await res.stream.toBytes();
    var reslut = String.fromCharCodes(resData);
    print(reslut);

    return res.reasonPhrase;
  }
}