
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; 
import 'dart:io';
import 'dart:typed_data';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart'; 
import 'package:juhacar/provider/ViewEditAvatar.dart'; 
import 'package:mime/mime.dart';
import 'package:provider/provider.dart';
import 'package:nanoid/nanoid.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;

import 'ViewProFileScreen.dart';



class EditimageProfileScreen extends StatefulWidget {
  const EditimageProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditimageProfileScreen> createState() => _EditimageProfileScreenState();
}

class _EditimageProfileScreenState extends State<EditimageProfileScreen> {
  final picker = ImagePicker();
  @override
  Widget build(BuildContext context) {
    return imageProfileChange( );
  }

  Widget imageProfileChange( ) {
    return GestureDetector(
      onTap: () async {
        bool granted =await PermissionHelper.requestPhotosPermission(context);
        if(granted){
          editInfo==true?
          showSnackBar(context, 'توجد عملية تحديث غير منتهية')
              :
          MypickImage(context);
        }else{
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
        }

      },
      child:
      Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.only(top: 40),
        width: double.infinity,
        child: Stack(
          children: [
            editInfo==true?
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 40,
              child:

              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 39,


                backgroundImage: Image.asset("assets/loader.gif").image,
              )
              ,
            )

                :
            ViewAvatarWid()

            ,
            // buildZone1(context),
            Positioned(
                bottom: 0,
                left: 50,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 10.6,
                    backgroundColor: const Color(0xFF0B090A),
                    child:  const Icon(Icons.camera_alt,color: Colors.amber,size: 20,),
                  ),
                ))
          ],
        ),
      ),
    );
  }

  File? _photo;

 Future<void> MypickImage(BuildContext context) async {
    final ImagePicker _picker = ImagePicker();
    XFile? pickedFile;

    // Show a dialog or bottom sheet to choose the source
    await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Gallery'),
                onTap: () async {
                  pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Camera'),
                onTap: () async {
                  pickedFile = await _picker.pickImage(source: ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );

    if (pickedFile != null) {
      setState(() {
        _photo = File(pickedFile!.path);
        uploadFile(context);
      });
    } else {
      print('No image selected.');
    }
  }

  // Future MypickImage(BuildContext context) async {
  //
  //   final ImagePicker _picker = ImagePicker();
  //   final pickedFile=
  //   await picker.pickImage(source: ImageSource.gallery);
  //   // final pickedFile = await picker.getImage(source: ImageSource.camera);
  //
  //   setState(() {
  //     if (pickedFile != null) {
  //       _photo = File(pickedFile.path);
  //       uploadFile(context);
  //     } else {
  //       print('No image selected.');
  //     }
  //   });
  //   //.buffer.asUint8List()
  //   //   uploadImageToFirebase(context);
  //   //
  // }

  bool editInfo = false;
  Future uploadFile(BuildContext context) async {
    if (_photo == null) return;

    setState(() {
      editInfo=true;
    });

    String Filename = pathF.basename(_photo!.path);

    var FileMIME = lookupMimeType(
        Filename); //_photo.absolute;// await controller1.getFileMIME(event);
    var FileSize = await _photo!.length();
    var FileData = await _photo!.readAsBytes();
    var FileUrl = _photo!.path;
    var custom_length_id = nanoid(10);

    print(FileMIME);
    print(FileSize);
    // print(FileData);
    print(FileUrl);
    print(custom_length_id);
    var fileType = FileMIME!.split('/')[0];
    myimage.Image? image = await myimage.decodeImage(FileData);
    myimage.Image thumbnail = myimage.copyResize( image!, width: 128, height: 128);
    GStoreListManagement_provider _gStoreListManagement=   Provider.of<GStoreListManagement_provider>(context, listen: false);
//// Encode the thumbnail as a JPEG file
    List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);
    final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
    String headerB64 = uint8ListTob64(FileData);
    String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);
    Filename = (custom_length_id + Filename);
    if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
      // if(mounted){}
      // bool retAvatar =   await mDbBasicInfoFun.setReplaceOnceImageFun(
      //     UserApp.staticNameCollection(),
      //     myUsersApp_Provider.userApp.id.toString(),
      //     // {"urlImageAvatar": Filename},
      //     {"urlImageAvatar":
      //     { "filename": Filename,
      //       "mime": FileMIME,
      //       "filesize": FileSize,
      //     }},
      //     myUsersApp_Provider.userApp.token.toString(),
      //     "urlImageAvatar",
      //     { "blop": headerB64,
      //       "blopthumbnail": thumbnailDataU8HeaderB64,
      //       "filename": Filename,
      //       "mime": FileMIME,
      //       "filesize": FileSize,
      //     },
      //
      //     context
      // );
      //
      // print(retAvatar);
      // if(retAvatar==true){
      //
      //   UserApp userApp = myUsersApp_Provider.userApp;
      //   userApp.setDynVal("urlImageAvatar",
      //
      //       { "filename": Filename,
      //         "mime": FileMIME,
      //         "filesize": FileSize,
      //       });
      //   // doc[field]);
      //   print(userApp.toJson());
      //   myUsersApp_Provider.setUserApp(userApp, userApp.token!);
      // }
      bool retAvatar = await mDbBasicInfoFun.setReplaceOnceImageFun(
        // StoresModel.staticNameCollection(),
        // storeModel.id.toString(),
        // // {"urlImageAvatar": Filename},
        // {
        //   'StroeLogoImg': {
        //     "filename": Filename,
        //     "mime": FileMIME,
        //     "filesize": FileSize,
        //   }
        // },
        // myUsersApp_Provider.userApp.token.toString(),
        // 'StroeLogoImg',
        // {
        //   "blop": headerB64,
        //   "blopthumbnail": thumbnailDataU8HeaderB64,
        //   "filename": Filename,
        //   "mime": FileMIME,
        //   "filesize": FileSize,
        // },
          myUsersApp_Provider.userApp.role.toString()=='store'?
          StoresModel.staticNameCollection()
              :
          UserApp.staticNameCollection()
          ,
          myUsersApp_Provider.userApp.role.toString()=='store'?

          myUsersApp_Provider.userApp.id.toString()
              :
          myUsersApp_Provider.userApp.id.toString(),

          {
            myUsersApp_Provider.userApp.role.toString()=='store'?
            StoresModel.StroeLogoImgFN()
                :
            UserApp.urlImageAvatarFN()
                : {
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }
          },
          myUsersApp_Provider.userApp.token.toString(),
          myUsersApp_Provider.userApp.role.toString()=='store'?
          StoresModel.StroeLogoImgFN()
              :
          UserApp.urlImageAvatarFN() ,
          {
            "blop": headerB64,
            "blopthumbnail": thumbnailDataU8HeaderB64,
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          },
          context);

      print(retAvatar);
      if (retAvatar == true) {
        // storeModel.StroeLogoImg = new MetaDataModel.fromMap({
        //   "filename": Filename,
        //   "mime": FileMIME,
        //   "filesize": FileSize,
        // });
        // // GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
        // gSpecialLocalDataProvider.setStoreModelToLocal(StoresModel.fromMap(storeModel.toJsonID()));
        // myUsersApp_Provider.setUserAppImageStore(new MetaDataModel.fromMap({
        //   "filename": Filename,
        //   "mime": FileMIME,
        //   "filesize": FileSize,
        // }).toJson());

          myUsersApp_Provider.setUserAppImageAvatar(new MetaDataModel.fromMap({
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }).toJson());

          if(_gStoreListManagement.userOfJuhaProfile.id.toString()== myUsersApp_Provider.userApp.id.toString()){
            _gStoreListManagement.changeAvataImgForJuhaProfile(new MetaDataModel.fromMap({
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }).toJson());
          }



      }
      setState(() {
        editInfo=false;
      });
      if (mounted) {}
      final provider = Provider.of<ViewEditAvatarProvider>(
          context, listen: false);
      provider.setVieweditFlage(false);
      // setState(() {
      //   highlighted1 = false;
      // });
    } else {
      final provider = Provider.of<ViewEditAvatarProvider>(
          context, listen: false);
      provider.setVieweditFlage(false);
      // setState(() {
      //   highlighted1 = false;
      // });
    }
  }
}
