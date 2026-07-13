import 'dart:io'; import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';


import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';

import 'package:flutter/material.dart';
import 'package:juhacar/widgets/ListValueOfPropertyViewWidCus.dart';
import 'package:juhacar/widgets/TextFormInputWidCus.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/model/juhacarModels/MyVehicleModel.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:nanoid/nanoid.dart';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class MainAddEditMyVehicleModelPage extends StatefulWidget {
  const MainAddEditMyVehicleModelPage({Key? key}) : super(key: key);

  @override
  _MainAddEditMyVehicleModelPageState createState() => _MainAddEditMyVehicleModelPageState();
}

class _MainAddEditMyVehicleModelPageState extends State<MainAddEditMyVehicleModelPage> {
  late MyVehicleModel
  myVehicleModelFormData ;

  int AddEditMode = 0;

  // bool isNotHaveImage = false;
  var task;


  bool beginSave=false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  late   MyUsersApp_Provider myUsersApp_Provider;
  late   GSpecialLocalDataProvider gSpecialLocalDataProvider;
  @override
  void initState() {
    super.initState();


    final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);


    this.myVehicleModelFormData  = provider.myVehicleModel;

    AddEditMode = provider.viewMyVehicleModelAddEdit;

    if (AddEditMode == 1) {
      myVehicleModelFormData.VehicleType= 'select';
    }

    lATitlePropertyForAllAppModel =  gSpecialLocalDataProvider.LATitlePropertyForAllAppModel;
    print(' lATitlePropertyForAllAppModel ${lATitlePropertyForAllAppModel.length}');
    lAValuePropertyForAllAppModel = gSpecialLocalDataProvider.LAValuePropertyForAllAppModel;
    print(' lAValuePropertyForAllAppModel ${lAValuePropertyForAllAppModel.length}');
    MapListAValuePropertyForAll = gSpecialLocalDataProvider.MapListAValuePropertyForAll;


  }





  @override
  Widget build(BuildContext context) {
    return Form(
      // <-- Add this widget. (Don't forget to close it!)
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
      key: _key, // <-- Add this line
      child: Container(
        alignment: Alignment.center,
        child: Column(
          children: <Widget>[




            Padding(
              padding: const EdgeInsets.all(0),
              child:
              Column(
                children: [
                  AddImageContainer(),
                  AddImageVideoButtons()
                ],
              )
              //imageProfileChange( ),
            ),

            Padding(
              padding: const EdgeInsets.all(defaultPadding),

              child:
                TextFormInputWidCus(
                  myontab: (){   _displayBottemSheet(context,'VehicleType');},
                  content:  myVehicleModelFormData.getDynVal('VehicleType')== null?'':
                            myVehicleModelFormData.getDynVal('VehicleType')!.isEmpty?'':
                            MapListAValuePropertyForAll['VehicleType'] != null?
                            MapListAValuePropertyForAll['VehicleType']!.firstWhere((element) => element.id.toString().trim()==
                            myVehicleModelFormData.getDynVal('VehicleType').toString().trim()).AValueDescpAr.toString():
                            '',
                  title: myVehicleModelFormData.getTransEnAr('VehicleType','ar'),

                )
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),

              child:
              TextFormInputWidCus(
                myontab: (){   _displayBottemSheet(context,'BodyStyle');},
                content:  myVehicleModelFormData.getDynVal('BodyStyle')== null?'':
                myVehicleModelFormData.getDynVal('BodyStyle')!.isEmpty?'':
                MapListAValuePropertyForAll['BodyStyle'] != null?
                MapListAValuePropertyForAll['BodyStyle']!.firstWhere((element) => element.id.toString().trim()==
                    myVehicleModelFormData.getDynVal('BodyStyle').toString().trim()).AValueDescpAr.toString():
                '',
                title: myVehicleModelFormData.getTransEnAr('BodyStyle','ar'),

              )
            
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),

              child:
                  //MakeBrand
              TextFormInputWidCus(
                myontab: (){   _displayBottemSheet(context,'MakeBrand');},
                content:  myVehicleModelFormData.getDynVal('MakeBrand')== null?'':
                myVehicleModelFormData.getDynVal('MakeBrand')!.isEmpty?'':
                MapListAValuePropertyForAll['MakeBrand'] != null?
                MapListAValuePropertyForAll['MakeBrand']!.firstWhere((element) => element.id.toString().trim()==
                    myVehicleModelFormData.getDynVal('MakeBrand').toString().trim()).AValueDescpAr.toString():
                '',
                title: myVehicleModelFormData.getTransEnAr('MakeBrand','ar'),

              )

            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child:
                  //VehicleModel
              TextFormInputWidCus(
                myontab: (){   _displayBottemSheet(context,'VehicleModel');},
                content:  myVehicleModelFormData.getDynVal('VehicleModel')== null?'':
                myVehicleModelFormData.getDynVal('VehicleModel')!.isEmpty?'':
                MapListAValuePropertyForAll['VehicleModel'] != null?
                MapListAValuePropertyForAll['VehicleModel']!.firstWhere((element) => element.id.toString().trim()==
                    myVehicleModelFormData.getDynVal('VehicleModel').toString().trim()).AValueDescpAr.toString():
                '',
                title: myVehicleModelFormData.getTransEnAr('VehicleModel','ar'),

              )
            ),



           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildVehicleModelField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildYearMakeField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildCarColorField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildRegionalSpecificationsField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildExternalSpecificationsField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildInternalSpecificationsField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildFuelTypeField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildTransmissionTypeField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildPaintConditionField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildChassisConditionField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildOdometerField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildCountryField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildDrivingTrainField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildCylinderField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildEngineSizeField,
           //  ),
           //  Padding(
           //    padding: const EdgeInsets.all(defaultPadding),
           //    child: _buildEngineTypeField,
           //  ),



            SizedBox(height: defaultPadding),
            beginSave==true
                ?SizedBox(width:50,child: Center(child: CircularProgressIndicator()))
                :rowAction()
          ],
        ),
      ),
    );
  }


  bool beginLoad = true;

  //https://medium.com/@emanyaqoob/map-in-dart-flutter-adf80a0299b5

  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];

  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];

  Map<String,List<AValuePropertyForAllAppModel>> MapListAValuePropertyForAll =  {};




  Future _displayBottemSheet(BuildContext context,textProperty){
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height-80,
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: secondaryColor,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[

                SizedBox(
                  height: 40,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      Text(myVehicleModelFormData.getTransEnAr(textProperty, "ar"),style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)
                    ],),
                  ),
                ),

                //AutoComWithBottomSheetCus(
            Expanded(
              child: ListValueOfPropertyViewWidCus(
              token: myUsersApp_Provider.userApp.token.toString(),
              textProperty:textProperty,
              TextAVAlue: myVehicleModelFormData.getDynVal(textProperty),
              MapListAValuePropertyForAll:MapListAValuePropertyForAll,
              onselect:onselect ,
                  ),
            )
              ],
            ),
          ),
        );
      },
    );
  }


void onselect(AValuePropertyForAllAppModel selection,String textProperty){


    // debugPrint('You just selected ${_displayStringForOption(selection)}');

    myVehicleModelFormData.setDynVal(textProperty, selection.id.toString().trim());
    print(myVehicleModelFormData.getDynVal(textProperty));


    // lSubLinkModel[Index].IdMainValue = selection!.id.toString();
    // lSubLinkModel[Index].MainValue = selection!.AValueDescpAr.toString();
    // lSubLinkModel[Index].IdMainSubLink = selection!.id.toString() +  lSubLinkModel[Index].IdSubValue.toString();
    // lSubLinkModel[Index].AddEditMode =
    // lSubLinkModel[Index].AddEditMode == 1 ? 1 : 2;
    Navigator.pop(context);
    setState(() {});

}










  Widget rowAction() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      Padding(
        padding: const EdgeInsets.all(4.0),
        child: ActionWid(AddEditMode == 1 ? "حفظ" : "حفظ", 1),
      ),
      Padding(
        padding: const EdgeInsets.all(4.0),
        child: ActionWid("الغاء", 2),
      )
    ]);
  }

  bool flag = false;

  Widget ActionWid(String title, int doCancel) {
    return Container(
      width: 180,
      height: 60,


      child: ElevatedButton(
        onPressed: () {
          gotoAction(doCancel);
        },
        child: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: doCancel == 1
              ? flag
              ? Colors.greenAccent
              : Colors.green
              : flag
              ? Colors.redAccent
              : Colors.red, // This is what you need!
        ),
      ),
    );
  }

  Future gotoAction(int doCancel) async {
    setState(() {
      flag = !flag;
    });
    print('enter gotoAction');
    if (doCancel == 1) {

      _doRegister();
    } else if (doCancel == 2){
      final provider = Provider.of<GeneralProvider_provider>(
          context,
          listen: false);

      provider.setViewMyVehicleModelAddEdit(0,new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));


    }
  }

  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
  Future _doRegister() async {

    final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
    MyVehicleModel myVehicleModelToAddFromUpload = provider.myVehicleModel;




    if (_key.currentState!.validate()    ) {


      _key.currentState!.save();

      if (AddEditMode == 1) {
        if (_photo == null) return;
        setState(() {
          beginSave=true;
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

//// Encode the thumbnail as a JPEG file
        List<int> thumbnailData = myimage.encodeJpg(thumbnail);
        Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

        MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
        String headerB64 = uint8ListTob64(FileData);
        String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);
        Filename = (custom_length_id + Filename);

        if (!(FileMIME == 'image/jpeg' || FileMIME == 'image/png')) return;

        final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
        myVehicleModelFormData.setDynVal(
            'ATitlePropertyLogo',
            [{ "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }]);
        final listImage = [{ "blop": headerB64,
          "blopthumbnail": thumbnailDataU8HeaderB64,
          "filename": Filename,
          "mime": FileMIME,
          "filesize": FileSize,
        }];
        String id = await basicInfo.addAnyDocWithRetFun(MyVehicleModel.staticNameCollection(),myVehicleModelFormData.toJson(),myUsersApp_Provider.userApp.token.toString(),listImage,context);
        setState(() {
          beginSave=false;
        });

        provider.setViewMyVehicleModelAddEdit(0,new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));


      }else{
        setState(() {
          beginSave=true;
        });
        print('beginEdit');

        final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

        await basicInfo.updateDocFun(MyVehicleModel.staticNameCollection(),myVehicleModelFormData.id.toString(),myVehicleModelFormData.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString() ,context);

        setState(() {
          beginSave=false;
        });
        //toJsonWithOutImage
        provider.setViewMyVehicleModelAddEdit(0,new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));

      }
    }

  }


  ///upload image


  final picker = ImagePicker();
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
                myVehicleModelFormData.GalleryOfImages!=null ?
                Image.network(
                  //userApp.urlImageAvatar!['filename'].toString()
                  // '${firebaseUploadPublicUrl("thumbnail"+myVehicleModelFormData.ATitlePropertyLogo!['filename'].toString())}',
                  '${firebaseUploadPublicUrl(myVehicleModelFormData.GalleryOfImages![0]['filename'].toString())}',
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
  File? _photo;
  Future MypickImage(BuildContext context) async {

    final ImagePicker _picker = ImagePicker();
    final pickedFile=
    await picker.pickImage(source: ImageSource.gallery);
    // final pickedFile = await picker.getImage(source: ImageSource.camera);

    setState(() {
      if (pickedFile != null) {
        _photo = File(pickedFile.path);
        if(AddEditMode==1){
          print('ready for add');
        }else{
          uploadFile(context);
        }

      } else {
        print('No image selected.');
      }
    });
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
          MyVehicleModel.staticNameCollection(),
          myVehicleModelFormData.id.toString(),
          // {"urlImageAvatar": Filename},
          {'GalleryOfImages':{ "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'GalleryOfImages',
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
        myVehicleModelFormData.GalleryOfImages!.add({ "filename": Filename,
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

String ChkSelectItemID(List<String> lldO,String? IDITem) {

  if(IDITem==null || IDITem.isEmpty) return 'select';


  // String rtid ='select';
  bool itshere=false;
  lldO.forEach((elementId) {
    if(elementId==IDITem)
    {
      itshere=true;
    }
  });

  if(itshere==true) return IDITem;


  return 'select';

}






class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}

class TypeAheadModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  TypeAheadModel(this.id, this.name);
}


class PhotoItem {
  final String image;
  final String name;
  final String type;
  PhotoItem(this.image, this.name, this.type);

}

class AddImageContainer extends StatelessWidget {

  AddImageContainer({Key? key}) : super(key: key);
  List images=[
    'https://www.mitsubishicars.com/content/dam/mitsubishi-motors-us/images/siteimages/events/2022-year-end-sales/2022-mitsubishi-outlander-phev-white-desert-m.jpg',
    'https://thumbor.bigedition.com/bugatti-la-voiture-noire/bGyOiNjik-jH2PL2fDE1dSLb2SQ=/0x261:1080x1072/800x0/filters:quality(80)/granite-web-prod/c5/b5/c5b560876aad4c398006579b25ef75c6.jpeg',
    'https://www.kia.lk/wp-content/uploads/2023/03/nrio1.png',
    'https://www.topgear.com/sites/default/files/2022/12/19%20sf90.jpeg',
    'https://www.topgear.com/sites/default/files/2022/07/2_0.jpg',
    'https://www.topgear.com/sites/default/files/2022/07/3_0.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRViuuHxOTX8TvcC9WNwLfrxvAs_SVeo_SY-8-UvxK25HpOq-M4yTtsyrIdBwLrat7-3fY&usqp=CAU',

  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        (images.isNotEmpty)?
        Container(margin: const EdgeInsets.all(10),padding: const EdgeInsets.all(5),height: 200,child: ListView.builder(shrinkWrap: false,reverse: true,itemCount: images.length,scrollDirection: Axis.horizontal,itemBuilder: (context, index) {
          return  Stack(
            children: [
              Container(
                margin: const EdgeInsets.all(4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(images[index].toString()),
                ),
              ),
              GestureDetector(
                onTap: (){

                  images.removeAt(index);

                },
                child:   Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      shape: BoxShape.circle
                  ),
                  child:  const Icon(Icons.clear,color: Colors.white,),
                ),
              )
            ],
          ) ;
        },),):
        Container(
          height: 200,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: ColorsConstant.whiteWithGray),
          child: Column(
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
        Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Text("الصور: ${images.length}/10",
              style: TextStyle(color: ColorsConstant.graniteGray)),
        )
      ],
    );
  }
}

class AddImageVideoButtons extends StatelessWidget {
  const AddImageVideoButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(
          width: 15,
        ),
        Expanded(
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                height: 62,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                      colors: [
                        Color(0xFF9930BE),
                        Color(0xFFCA60F1),
                      ],
                      begin: FractionalOffset(0.0, 1.0),
                      end: FractionalOffset(0.0, 0.0),
                      stops: [0.0, 0.8],
                      tileMode: TileMode.clamp),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "إضافة فيديو",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    SvgPicture.asset(
                      ImageLinksConstant.addVideo2Icon,
                      height: 30,
                    ),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.topRight,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: Text("الفيديو يزيد من فرص انتشار منشورك",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        fontSize: 12, color: ColorsConstant.graniteGray)),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                height: 62,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                      colors: [
                        Colors.black87,
                        Color(0xFF282828),
                      ],
                      begin: FractionalOffset(0.0, 0.0),
                      end: FractionalOffset(1.0, 0.0),
                      stops: [0.0, 1.0],
                      tileMode: TileMode.clamp),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "إضافة صور",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    SvgPicture.asset(ImageLinksConstant.addImageIcon),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.topRight,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: Text("قم باختيار صور تبين كل جوانب السيارة",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        fontSize: 12, color: ColorsConstant.graniteGray)),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 15,
        ),
      ],
    );
  }
}







