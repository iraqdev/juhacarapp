import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:nanoid/nanoid.dart';
import 'package:provider/provider.dart'; 
import 'dart:typed_data';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;


class CreateMarketImageCoverScreen extends StatefulWidget {
  const CreateMarketImageCoverScreen({Key? key}) : super(key: key);

  @override
  State<CreateMarketImageCoverScreen> createState() =>
      _CreateMarketImageCoverScreenState();
}

class _CreateMarketImageCoverScreenState
    extends State<CreateMarketImageCoverScreen> {
  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
  File? _photo;
  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode=0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);

     
    storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());

    _photo = generalProvider.storesModel.photoF;



 
    AddEditMode = generalProvider.viewStoresModelAddEdit;
    checkStatus();


//
  }

 Future<void> checkStatus()async {
    Future.delayed(Duration(milliseconds: 500),(){
      if(  _photo==null){
           globalKeyStatusForm_Provider.setKeyFormStateGK(false);
          }else {
           globalKeyStatusForm_Provider.setKeyFormStateGK(true);
          }
    });

  }
  @override
  void dispose() {
    print('dispose');
    super.dispose();
//
  }
  @override
  Widget build(BuildContext context) {
    return
      Column(
        children:   [
          const SizedBox(
            height: 32,
          ),
          const TextTitleImageCover(),
            AddImageCover(),
          // SizedBox(height: MediaQuery.of(context).size.height*0.28,),
          // const MyCustomStep(index: 1),
        ],
      ) ;
  }

  ///upload image

  Widget AddImageCover(){
    return Column(
      children: [
        Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: const Text("صورة الغلاف",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20)),
        ),
        GestureDetector(
          onTap: () async {
            editInfo==true?
            showSnackBar(context, 'توجد عملية تحديث غير منتهية')
                :
            MypickImage(context);
            // if (events.isEmpty) return;
            // accessFile(events.first);
          },
          child:
          // AddEditMode==1?
          // _photo != null?
          // Image.file( _photo!).image
          //     :
          // Image.asset("assets/icons/gallery.png").image
          //     :
          // storeModel.StroeLogoImg!=null ?
          // Image.network(
          //   //userApp.urlImageAvatar!['filename'].toString()
          //   // '${firebaseUploadPublicUrl("thumbnail"+storeModel.StroeLogoImg!['filename'].toString())}',
          //   '${firebaseUploadPublicUrl(storeModel.StroeLogoImg!['filename'].toString())}',
          //   loadingBuilder: (BuildContext context, Widget child,
          //       ImageChunkEvent? loadingProgress) {
          //     if (loadingProgress == null) {
          //       return child;
          //     }
          //     return Center(
          //       child: CircularProgressIndicator(
          //         value: loadingProgress.expectedTotalBytes != null
          //             ? loadingProgress.cumulativeBytesLoaded /
          //             loadingProgress.expectedTotalBytes!
          //             : null,
          //       ),
          //     );
          //   },
          //   fit: BoxFit.fitHeight,
          //   errorBuilder: (context, exception, stackTrack) => Icon(
          //     Icons.error,
          //     size: 32,
          //   ),
          //   height: 114,
          //   width: 114,
          //   // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
          //   headers: {
          //     'Content-Type': 'application/json; charset=UTF-8',
          //     'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
          //   },
          //
          //
          //
          // ).image
          //     :
          // Image.asset("assets/icons/gallery.png").image,
          Container(
            height: 200,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: ColorsConstant.whiteWithGray),
            child:
            _photo != null?
            Image.file( _photo!)
                :
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(ImageLinksConstant.addImageIcon),
                Text(
                  "العناصر المضافة سوف تظهر هنا",
                  style: TextStyle(color: ColorsConstant.graniteGray),
                )
              ],
            ),
          ),

        ),
      ],
    );
  }

  Widget imageProfileChange( ) {
    return GestureDetector(
      onTap: () async {
        editInfo==true?
        showSnackBar(context, 'توجد عملية تحديث غير منتهية')
            :
        MypickImage(context);
        // if (events.isEmpty) return;
        // accessFile(events.first);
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
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 40,
              child:


              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 39,


                backgroundImage:

                AddEditMode==1?
                _photo != null?
                Image.file( _photo!).image
                    :
                Image.asset("assets/icons/gallery.png").image
                    :
                storeModel.StroeLogoImg!=null ?
                Image.network(
                  //userApp.urlImageAvatar!['filename'].toString()
                  // '${firebaseUploadPublicUrl("thumbnail"+storeModel.StroeLogoImg!['filename'].toString())}',
                  '${firebaseUploadPublicUrl(storeModel.StroeLogoImg!.filename.toString())}',
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  fit: BoxFit.fitHeight,
                  errorBuilder: (context, exception, stackTrack) => Icon(
                    Icons.error,
                    size: 32,
                  ),
                  height: 114,
                  width: 114,
                  // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                  headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                    'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                  },



                ).image
                    :
                Image.asset("assets/icons/gallery.png").image,
              )

              ,
            )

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
                    backgroundColor: const Color(0xFF3B82F6),
                    child:  const Icon(Icons.camera_alt,color: Colors.amber,size: 20,),
                  ),
                ))
          ],
        ),
      ),
    );
  }
  final picker = ImagePicker();
  Future MypickImage(BuildContext context) async {

    final pickedFile= await picker.pickImage(source: ImageSource.gallery);
    // final pickedFile = await picker.getImage(source: ImageSource.camera);


      if (pickedFile != null) {
        _photo = File(pickedFile.path);



        if(AddEditMode==1){

          storeModel.photoF = _photo;
          generalProvider.setViewStoresModelAddEdit(AddEditMode, storeModel);

        }else{
          uploadFile(context);
        }
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);

      } else {
        print('No image selected.');
      }
      Future.delayed(Duration.zero);
    setState(() { });
    //.buffer.asUint8List()
    //   uploadImageToFirebase(context);
    //
  }

  bool editInfo = false;
  Future uploadFile(BuildContext context) async {
    if (_photo == null) return;


    setState(() {
      editInfo=true;
    });

    String Filename = pathF.basename(_photo!.path);

    var FileMIME = lookupMimeType(Filename); //_photo.absolute;// await controller1.getFileMIME(event);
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

//// Encode the thumbnail as a JPEG file
    List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

    MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
    String headerB64 = uint8ListTob64(FileData);

    String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);

    Filename = (custom_length_id + Filename);

    if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
      // if(mounted){}
      bool retAvatar =   await mDbBasicInfoFun.setReplaceOnceImageFun(
          StoresModel.staticNameCollection(),
          storeModel.id.toString(),
          // {"urlImageAvatar": Filename},
          {'StroeLogoImg':{ "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'StroeLogoImg',
          { "blop": headerB64,
            "blopthumbnail": thumbnailDataU8HeaderB64,
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          },

          context
      );

      print(retAvatar);
      if(retAvatar==true){
        storeModel.StroeLogoImg=new MetaDataModel.fromMap({ "filename": Filename,
          "mime": FileMIME,
          "filesize": FileSize,
        });

      }
      setState(() {
        editInfo=false;
      });
    }

  }

///
}

class TextTitleImageCover extends StatelessWidget {
  const TextTitleImageCover({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: const Text(
            "إضافة صورة غلاف",
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: Text(
            "اعط الناس فكرة عن متجرك من خلال اختيار صورة مناسبة لنشاطك",
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: ColorsConstant.graniteGray,
                fontWeight: FontWeight.normal,
                fontSize: 20),
          ),
        )
      ],
    );
  }
}




