import 'dart:io'; import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';


import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:nanoid/nanoid.dart';


// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;

class MainAddEditSettingDepartmentModelPage extends StatefulWidget {
  const MainAddEditSettingDepartmentModelPage({Key? key}) : super(key: key);

  @override
  _MainAddEditSettingDepartmentModelPageState createState() => _MainAddEditSettingDepartmentModelPageState();
}

class _MainAddEditSettingDepartmentModelPageState extends State<MainAddEditSettingDepartmentModelPage> {
  late SettingDepartmentModel
  settingDepartmentModelFormData ;


  int AddEditMode = 0;

  // bool isNotHaveImage = false;
  var task;


  bool beginSave=false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  late   MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();


    final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);


    this.settingDepartmentModelFormData  = provider.settingDepartmentModel;


    AddEditMode = provider.viewSettingDepartmentModelAddEdit;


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

            // if (isNotHaveImage == true)
            //   Padding(
            //     padding: const EdgeInsets.all(defaultPadding),
            //     child: Text(
            //       'رجاءً قم برفع الصورة',
            //       style: TextStyle(color: Colors.redAccent, fontSize: 12),
            //     ),
            //   ),


            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: imageProfileChange( ),
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildDepartmentField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildDepartmentArField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildDepartmentKrField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildDepartmentEnField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildDepartmentAssetsField,
            ),


            SizedBox(height: defaultPadding),
            beginSave==true
                ?SizedBox(width:50,child: Center(child: CircularProgressIndicator()))
                :rowAction()
          ],
        ),
      ),
    );
  }

  /*

     String  idint  IndexString  ATitlePropertydynamic  DepartmentLogoMainString  ATitlePropertyTypeInpute
   */






  Widget get _buildDepartmentField {


    return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(

                      "Department Declare* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingDepartmentModelFormData.Department.toString(),


                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) => settingDepartmentModelFormData.Department = val.toString(),
                    validator: _validateDepartment,
                    keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validateDepartment(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildDepartmentArField {


    return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(

                      "Department Ar * :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingDepartmentModelFormData.DepartmentAr.toString(),


                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) => settingDepartmentModelFormData.DepartmentAr = val.toString(),
                    validator: _validateDepartmentAr,
                    keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validateDepartmentAr(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildDepartmentKrField {


    return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(

                      "Department Kr * :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingDepartmentModelFormData.DepartmentKr.toString(),


                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) => settingDepartmentModelFormData.DepartmentKr = val.toString(),
                    validator: _validateDepartmentKr,
                    keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validateDepartmentKr(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildDepartmentEnField {


    return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(

                      "Department En :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingDepartmentModelFormData.DepartmentEn.toString(),


                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) => settingDepartmentModelFormData.DepartmentEn = val.toString(),
                    validator: _validateDepartmentEn,
                    keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validateDepartmentEn(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }


  Widget get _buildDepartmentAssetsField {


    return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(

                  "Assets Image :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingDepartmentModelFormData.AssetsImg.toString(),


                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) => settingDepartmentModelFormData.AssetsImg = val.toString(),
                    validator: _validateDepartmentAssets,
                    keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validateDepartmentAssets(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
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

      provider.setViewSettingDepartmentModelAddEdit(0,new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID()));


    }
  }

  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
  Future _doRegister() async {

    print('enter do it');
    final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
    SettingDepartmentModel settingDepartmentModelToAddFromUpload = provider.settingDepartmentModel;
 

   try{
     if (_key.currentState!.validate()    ) {

       print('enter do currentState');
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
         settingDepartmentModelFormData.setDynVal(
             'DepartmentLogoMain',
             MetaDataModel.fromMap(  { "filename": Filename,
               "mime": FileMIME,
               "filesize": FileSize,
             }));
         final listImage = [{ "blop": headerB64,
           "blopthumbnail": thumbnailDataU8HeaderB64,
           "filename": Filename,
           "mime": FileMIME,
           "filesize": FileSize,
         }];
     
       

         String id = await basicInfo.addAnyDocWithRetFun(SettingDepartmentModel.staticNameCollection(),settingDepartmentModelFormData.toJson(),myUsersApp_Provider.userApp.token.toString(),listImage,context);
         setState(() {
           beginSave=false;
         });


         provider.setViewSettingDepartmentModelAddEdit(0,new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID()));


       }else{
         setState(() {
           beginSave=true;
         });
         print('beginEdit');

         final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

  

         await basicInfo.updateDocFun(SettingDepartmentModel.staticNameCollection(),settingDepartmentModelFormData.id.toString(),settingDepartmentModelFormData.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString() ,context);

         setState(() {
           beginSave=false;
         });
         //toJsonWithOutImage
         provider.setViewSettingDepartmentModelAddEdit(0,new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID()));

       }
     }else{
       print('youhave mise in input');
     }

   }catch(exp){
     print(exp.toString());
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
                      settingDepartmentModelFormData.DepartmentLogoMain!=null ?
                      Image.network(
                        //userApp.urlImageAvatar!['filename'].toString()
                        // '${firebaseUploadPublicUrl("thumbnail"+settingDepartmentModelFormData.DepartmentLogoMain!['filename'].toString())}',
                        '${firebaseUploadPublicUrl(settingDepartmentModelFormData.DepartmentLogoMain!.filename.toString())}',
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
          SettingDepartmentModel.staticNameCollection(),
          settingDepartmentModelFormData.id.toString(),
          // {"urlImageAvatar": Filename},
          {'DepartmentLogoMain':{ "filename": Filename,
                                    "mime": FileMIME,
                                    "filesize": FileSize,
                                  }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'DepartmentLogoMain',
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
        settingDepartmentModelFormData.DepartmentLogoMain=new MetaDataModel.fromMap({ "filename": Filename,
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








  