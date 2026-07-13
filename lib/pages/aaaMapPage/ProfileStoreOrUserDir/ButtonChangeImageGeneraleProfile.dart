//ButtonChangeImageGeneraleProfile
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:nanoid/nanoid.dart';
import 'dart:typed_data';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;

class ButtonChangeImageGeneraleProfile extends StatefulWidget {
  final bool statusSilver;
  final String roleOfProfileJuha;
  final bool yourOwner;
  const ButtonChangeImageGeneraleProfile(
      {Key? key,
      required this.statusSilver,
      required this.roleOfProfileJuha,
      required this.yourOwner})
      : super(key: key);

  @override
  State<ButtonChangeImageGeneraleProfile> createState() =>
      _ButtonChangeImageGeneraleProfileState();
}

class _ButtonChangeImageGeneraleProfileState
    extends State<ButtonChangeImageGeneraleProfile> {
  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late GStoreListManagement_provider _gStoreListManagement;
  late StoresModel storeModel =
      StoresModel.fromMap(StoresModel.staticToJsonID());

  late UserApp userApp;
  late UserApp userAppMainProfile;
  late StoresModel storesModelMainModel;
  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode = 0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    _gStoreListManagement =
        Provider.of<GStoreListManagement_provider>(context, listen: false);
    storeModel =
        StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    userApp = myUsersApp_Provider.userApp;
    userAppMainProfile = _gStoreListManagement.userOfJuhaProfile;
    storesModelMainModel = _gStoreListManagement.storesModelOfJuhaProfile;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.yourOwner == true
          ? () async {
              if (widget.yourOwner == true) {
                bool granted =
                    await PermissionHelper.requestPhotosPermission(context);
                if (granted) {
                  editInfo == true
                      ? showSnackBar(context, 'توجد عملية تحديث غير منتهية')
                      : MypickImage(context);
                } else {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => PermissionAndroidPage()));
                }
              }
            }
          : null,
      child: Container(
        child: CircleAvatar(
            radius: 40,
            backgroundColor: Colors.black.withOpacity(0.5),
            child: editInfo == true
                ? SizedBox(
                    width: 50,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : Consumer<GStoreListManagement_provider>(
                    builder: (context, cart, child) {
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors
                              .blueAccent, // Set your desired border color
                          width: 2.0, // Set border thickness
                        ),
                        borderRadius:
                            BorderRadius.circular(50.0), // Round corners
                      ),
                      child: widget.statusSilver == true
                          ? ClipRRect(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(50)),
                              child: Image.network(
                                widget.roleOfProfileJuha == 'store'
                                    ? '${firebaseUploadThumbnailPublicUrl(cart.storesModelOfJuhaProfile.StroeLogoImg!.filename.toString())}'
                                    : '${firebaseUploadThumbnailPublicUrl(cart.userOfJuhaProfile.urlImageAvatar!['filename'].toString())}',
                                loadingBuilder: (BuildContext context,
                                    Widget child,
                                    ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                    ),
                                  );
                                },
                                fit: BoxFit.fitHeight,
                                errorBuilder:
                                    (context, exception, stackTrack) => Icon(
                                  Icons.error,
                                  size: 32,
                                ),
                                height: 114,
                                width: 114,
                                // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                headers: {
                                  'Content-Type':
                                      'application/json; charset=UTF-8',
                                  'x-auth-token': myUsersApp_Provider
                                      .userApp.token
                                      .toString(),
                                },
                              ))
                          : SizedBox(
                              height: 114,
                              width: 114,
                              child: Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                    );
                  })),
      ),
    );
  }

  Future MypickImage(BuildContext context) async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    // final pickedFile = await picker.getImage(source: ImageSource.camera);

    setState(() {
      if (pickedFile != null) {
        _photo = File(pickedFile.path);

        uploadFile(context);
      } else {
        print('No image selected.');
      }
    });
    //.buffer.asUint8List()
    //   uploadImageToFirebase(context);
    //
  }

  final picker = ImagePicker();
  File? _photo;
  bool editInfo = false;
  Future uploadFile(BuildContext context) async {
    if (_photo == null) return;

    setState(() {
      editInfo = true;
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
    myimage.Image thumbnail =
        myimage.copyResize(image!, width: 128, height: 128);

//// Encode the thumbnail as a JPEG file
    List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

    MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
    String headerB64 = uint8ListTob64(FileData);

    String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);

    Filename = (custom_length_id + Filename);

    if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
      // if(mounted){}
      bool retAvatar = await mDbBasicInfoFun.setReplaceOnceImageFun(
          widget.roleOfProfileJuha == 'store'
              ? StoresModel.staticNameCollection()
              : UserApp.staticNameCollection(),
          widget.roleOfProfileJuha == 'store'
              ? storesModelMainModel.id.toString()
              : userAppMainProfile.id.toString(),
          {
            widget.roleOfProfileJuha == 'store'
                ? StoresModel.StroeLogoImgFN()
                : UserApp.urlImageAvatarFN(): {
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }
          },
          myUsersApp_Provider.userApp.token.toString(),
          widget.roleOfProfileJuha == 'store'
              ? StoresModel.StroeLogoImgFN()
              : UserApp.urlImageAvatarFN(),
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
        if (widget.roleOfProfileJuha == 'store') {
          storeModel.StroeLogoImg = new MetaDataModel.fromMap({
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          });
          // GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
          gSpecialLocalDataProvider
              .setStoreModelToLocal(StoresModel.fromMap(storeModel.toJsonID()));
          myUsersApp_Provider.setUserAppImageStore(new MetaDataModel.fromMap({
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }).toJson());

          //
          if (_gStoreListManagement.storesModelOfJuhaProfile.id.toString() ==
              storeModel.id.toString()) {
            _gStoreListManagement
                .changeStoreImgForJuhaProfile(new MetaDataModel.fromMap({
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }).toJson());
          }
        } else {
          myUsersApp_Provider.setUserAppImageAvatar(new MetaDataModel.fromMap({
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }).toJson());

          //
          if (_gStoreListManagement.userOfJuhaProfile.id.toString() ==
              myUsersApp_Provider.userApp.id.toString()) {
            _gStoreListManagement
                .changeAvataImgForJuhaProfile(new MetaDataModel.fromMap({
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }).toJson());
          }
        }
      }
      setState(() {
        editInfo = false;
      });
    }
  }
}
