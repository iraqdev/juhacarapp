import 'dart:io'; import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/ATypePropertyModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';


import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:nanoid/nanoid.dart';


// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;

class MainAddEditATitlePropertyForAllAppModelPage extends StatefulWidget {
  const MainAddEditATitlePropertyForAllAppModelPage({Key? key}) : super(key: key);

  @override
  _MainAddEditATitlePropertyForAllAppModelPageState createState() => _MainAddEditATitlePropertyForAllAppModelPageState();
}

class _MainAddEditATitlePropertyForAllAppModelPageState extends State<MainAddEditATitlePropertyForAllAppModelPage> {
  late ATitlePropertyForAllAppModel
  aTitlePropertyForAllAppModelFormData ;
   List<ATypePropertyModel> lATypePropertyModel = [];//GSpecialLocalDataProvider
  // List<String> items = ['Item 1', 'Item 2', 'Item 3', 'Item 4'];
  Set<ATitlePropertyForAllAppModel> selATitlePropertyParent = {};
  Set<ATitlePropertyForAllAppModel> selATitlePropertyChildren = {};//selATitlePropertyParent//selATitlePropertyChildren
  Widget get setATitlePropertyParenttWid{
    return
      SizedBox(
      height: 400,
      child:
          Column(
            children: [
              Text('Parent'),
              SizedBox(
                height: 50,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _textController1,
                  ),
                ),
              ),
              Expanded(child:
              ListView.builder(
                itemCount: LocListATitlePropertyForAllAppModel.length,
                itemBuilder: (context, index) {
                  ATitlePropertyForAllAppModel item = LocListATitlePropertyForAllAppModel[index];
                  bool isSelected =false;
                  selATitlePropertyParent.forEach((element) {
                    if(element.id.toString()== item.id.toString()){
                      isSelected=true;
                    }
                  });



                  return ListTile(
                    title: Text(item.ATitlePropertyValAr.toString().trim()),
                    leading: Checkbox(
                      value: isSelected,
                      onChanged: (newValue) {
                        print(newValue);
                        if (newValue!) {
                          selATitlePropertyParent.add(item);
                        } else {
                          print('here');

                          bool tst=false;
                          selATitlePropertyParent.removeWhere((element) => element.id.toString()==item.id.toString());

                          // selATitlePropertyParent.remove(element);
                        }
                        setState(() {});
                      },
                    ),
                    trailing: Text('Selected: ${selATitlePropertyParent.length}'),
                  );
                },
              ),)
            ],
          )
    );

  }
  Widget get setAselATitlePropertyChildrentWid{
    return
      SizedBox(
          height: 400,
          child:
          Column(
            children: [
              Text('cheledren'),
              SizedBox(
                height: 50,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _textController2,
                  ),
                ),
              ),
              Expanded(child:
              ListView.builder(
                itemCount: LocListATitlePropertyForAllAppModel.length,
                itemBuilder: (context, index) {
                  ATitlePropertyForAllAppModel item = LocListATitlePropertyForAllAppModel[index];
                  // bool isSelected = selATitlePropertyChildren.contains(item);
                  bool isSelected =false;
                  selATitlePropertyChildren.forEach((element) {
                    if(element.id.toString()== item.id.toString()){
                      isSelected=true;
                    }
                  });
                  return ListTile(
                    title: Text(item.ATitlePropertyValAr.toString().trim()),
                    leading: Checkbox(
                      value: isSelected,
                      onChanged: (newValue) {
                        print(newValue);
                        if (newValue!) {
                          selATitlePropertyChildren.add(item);
                        } else {
                          selATitlePropertyChildren.removeWhere((element) => element.id.toString()==item.id.toString());

                        }
                        setState(() {});
                      },
                    ),
                    trailing: Text('Selected: ${selATitlePropertyChildren.length}'),
                  );
                },
              ),)
            ],
          )
      );

  }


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
    lATypePropertyModel = gSpecialLocalDataProvider.LATypePropertyModel;//GSpecialLocalDataProvider

    print( 'lATypePropertyModel');
    print( lATypePropertyModel.length);
    lATypePropertyModel.forEach((element) {
      print( element.ATypeProperty);
    });

    this.aTitlePropertyForAllAppModelFormData  = provider.aTitlePropertyForAllAppModel;

    print(  'aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource' );
    print(  aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource );

    AddEditMode = provider.viewATitlePropertyForAllAppModelAddEdit;

    if (AddEditMode == 1) {

      LocListATitlePropertyForAllAppModel =  gSpecialLocalDataProvider.LATitlePropertyForAllAppModel;
      aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeValue= 'select';

      aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeInput = 'select';

      aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeFillter = 'select';

      aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource = 'select';

      aTitlePropertyForAllAppModelFormData.ATitlePropertyHaveImage = 0;
      aTitlePropertyForAllAppModelFormData.ATValueHaveImage = 0;

      aTitlePropertyForAllAppModelFormData.ATitlePropertyParent = null;
      aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren = null;


      aTitlePropertyForAllAppModelFormData.ATypePropertyId = 'feature';
 
    }else{
      LocListATitlePropertyForAllAppModel =  gSpecialLocalDataProvider.LATitlePropertyForAllAppModel.where((element) => element.id.toString().trim()!= aTitlePropertyForAllAppModelFormData.id.toString().trim()).toList();
      print( aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource );
      print( aTitlePropertyForAllAppModelFormData.ATitlePropertyHaveImage);

      print( aTitlePropertyForAllAppModelFormData.ATitlePropertyParent );
      print( aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren);

     //  if(aTitlePropertyForAllAppModelFormData.ATitlePropertyParent !=null){

     //  }else{
     //    selATitlePropertyParent= {};
     //
     //  }
     // if(aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren!=null){
     //  aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren!.forEach((element) {
     //    selATitlePropertyChildren.add(ATitlePropertyForAllAppModel.fromMap(element as Map<String,dynamic>));
     //  });
     // }else{
     //   selATitlePropertyChildren= {};
     //
     // }

    }
    lddATitlePropertyTypeValue = [CompoModel('select', "select")];
    lddATitlePropertyTypeValue.add(CompoModel('String', 'String'));
    lddATitlePropertyTypeValue.add(CompoModel('int', 'int'));
    lddATitlePropertyTypeValue.add(CompoModel('double', 'double'));
    lddATitlePropertyTypeValue.add(CompoModel('GeoPoint', 'GeoPoint'));
    lddATitlePropertyTypeValue.add(CompoModel('DateTime', 'DateTime'));
    lddATitlePropertyTypeValue.add(CompoModel('Date', 'Date'));
    lddATitlePropertyTypeValue.add(CompoModel('bool', 'bool'));
    lddATitlePropertyTypeValue.add(CompoModel('dynamic', 'dynamic'));
    lddATitlePropertyTypeValue.add(CompoModel('List<dynamic>', 'List<dynamic>'));

    lddATitlePropertyTypeInput = [CompoModel('select', "select")];
    lddATitlePropertyTypeInput.add(CompoModel('ShortPlainText', 'ShortPlainText'));
    lddATitlePropertyTypeInput.add(CompoModel('LongPlainText', 'LongPlainText'));
    lddATitlePropertyTypeInput.add(CompoModel('RichTextTool', 'RichTextTool'));
    lddATitlePropertyTypeInput.add(CompoModel('EmailTool', 'EmailTool'));
    lddATitlePropertyTypeInput.add(CompoModel('PasswordTool', 'PasswordTool'));
    lddATitlePropertyTypeInput.add(CompoModel('MobTool', 'MobTool'));
    lddATitlePropertyTypeInput.add(CompoModel('URLTool', 'URLTool'));
    lddATitlePropertyTypeInput.add(CompoModel('intNumberTool', 'intNumberTool'));
    lddATitlePropertyTypeInput.add(CompoModel('doubleNumberTool', 'doubleNumberTool'));
    lddATitlePropertyTypeInput.add(CompoModel('GeoPointTool', 'GeoPointTool'));
    lddATitlePropertyTypeInput.add(CompoModel('DateTool', 'DateTool'));
    lddATitlePropertyTypeInput.add(CompoModel('TimeTool', 'TimeTool'));
    lddATitlePropertyTypeInput.add(CompoModel('DateTimeTool', 'DateTimeTool'));
    lddATitlePropertyTypeInput.add(CompoModel('SwitchTool', 'SwitchTool'));
    lddATitlePropertyTypeInput.add(CompoModel('CheckBoxTool', 'CheckBoxTool'));
    lddATitlePropertyTypeInput.add(CompoModel('RadioBoxTool', 'RadioBoxTool'));
    lddATitlePropertyTypeInput.add(CompoModel('CompoBoxLocal', 'CompoBoxLocal'));
    lddATitlePropertyTypeInput.add(CompoModel('CompoBoxDBLocal', 'CompoBoxDBLocal'));
    lddATitlePropertyTypeInput.add(CompoModel('CompoBoxDataBase', 'CompoBoxDataBase'));
    lddATitlePropertyTypeInput.add(CompoModel('TypeAheadWithImage', 'TypeAheadWithImage'));
    lddATitlePropertyTypeInput.add(CompoModel('TypeAheadFromModel', 'TypeAheadFromModel'));
    lddATitlePropertyTypeInput.add(CompoModel('CheckBoxGroupTool', 'CheckBoxGroupTool'));
    lddATitlePropertyTypeInput.add(CompoModel('MultiChoiceTool', 'MultiChoiceTool'));
    lddATitlePropertyTypeInput.add(CompoModel('LinerScaleCheckBox', 'LinerScaleCheckBox'));
    lddATitlePropertyTypeInput.add(CompoModel('LinerScaleMultiChoice', 'LinerScaleMultiChoice'));
    lddATitlePropertyTypeInput.add(CompoModel('AttachesTool', 'AttachesTool'));

    lddATitlePropertyTypeFillter = [CompoModel('select', "select")];
    lddATitlePropertyTypeFillter.add(CompoModel('ShortPlainText', 'ShortPlainText'));
    lddATitlePropertyTypeFillter.add(CompoModel('LongPlainText', 'LongPlainText'));
    lddATitlePropertyTypeFillter.add(CompoModel('RichTextTool', 'RichTextTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('EmailTool', 'EmailTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('PasswordTool', 'PasswordTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('MobTool', 'MobTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('URLTool', 'URLTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('intNumberTool', 'intNumberTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('doubleNumberTool', 'doubleNumberTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('GeoPointTool', 'GeoPointTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('DateTool', 'DateTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('TimeTool', 'TimeTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('DateTimeTool', 'DateTimeTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('SwitchTool', 'SwitchTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('CheckBoxTool', 'CheckBoxTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('RadioBoxTool', 'RadioBoxTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('CompoBoxLocal', 'CompoBoxLocal'));
    lddATitlePropertyTypeFillter.add(CompoModel('CompoBoxDBLocal', 'CompoBoxDBLocal'));
    lddATitlePropertyTypeFillter.add(CompoModel('CompoBoxDataBase', 'CompoBoxDataBase'));
    lddATitlePropertyTypeFillter.add(CompoModel('TypeAheadWithImage', 'TypeAheadWithImage'));
    lddATitlePropertyTypeFillter.add(CompoModel('TypeAheadFromModel', 'TypeAheadFromModel'));
    lddATitlePropertyTypeFillter.add(CompoModel('CheckBoxGroupTool', 'CheckBoxGroupTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('MultiChoiceTool', 'MultiChoiceTool'));
    lddATitlePropertyTypeFillter.add(CompoModel('LinerScaleCheckBox', 'LinerScaleCheckBox'));
    lddATitlePropertyTypeFillter.add(CompoModel('LinerScaleMultiChoice', 'LinerScaleMultiChoice'));
    lddATitlePropertyTypeFillter.add(CompoModel('AttachesTool', 'AttachesTool'));


    lddATitlePropertyTypeSource = [CompoModel('select', "select")];
    lddATitlePropertyTypeSource.add(CompoModel('ServerDB', "ServerDB"));
    lddATitlePropertyTypeSource.add(CompoModel('LocalDB', "LocalDB"));

    lddATitlePropertesHaveImage = [CompoModel('0', "لا يملك صور تفصيلية")];
    lddATitlePropertesHaveImage.add(CompoModel('1', "يملك صور"));


    bool ef=false;
    lddATitlePropertyTypeSource.forEach((element) {
    if(element.id == aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource.toString().trim()){
       ef=true;
    }
    });
    if(ef==false){
      aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource = 'select';
    }


    bool FATitlePropertyHaveImage=false;
    lddATitlePropertesHaveImage.forEach((element) {
      if(element.id == aTitlePropertyForAllAppModelFormData.ATitlePropertyHaveImage.toString().trim()){
        FATitlePropertyHaveImage=true;
      }
    });
    if(FATitlePropertyHaveImage==false){
      aTitlePropertyForAllAppModelFormData.ATitlePropertyHaveImage = 0;
    }
    bool FATValueHaveImage=false;
    lddATitlePropertesHaveImage.forEach((element) {
      if(element.id == aTitlePropertyForAllAppModelFormData.ATValueHaveImage.toString().trim()){
        FATValueHaveImage=true;
      }
    });
    if(FATValueHaveImage==false){
      aTitlePropertyForAllAppModelFormData.ATValueHaveImage = 0;
    }
    
    bool gtype=false;
    //aTitlePropertyForAllAppModelFormData.ATypePropertyId = 'other';
    lATypePropertyModel.forEach((element) {
      if(element.ATypeProperty.toString().trim() == aTitlePropertyForAllAppModelFormData.ATypePropertyId.toString().trim()){
        gtype=true;
      }
    });
    if(gtype==false){
      aTitlePropertyForAllAppModelFormData.ATypePropertyId = 'feature';
    }



    _textController1.addListener((){
      //here you have the changes of your textfield
      print("value 2: ${_textController1.text}");
      //use setState to rebuild the widget
      setState(() {
        TextFilter1=_textController1.text;
        if(TextFilter1.trim().length>0){
          LocListATitlePropertyForAllAppModel =  gSpecialLocalDataProvider.LATitlePropertyForAllAppModel.where((element) => element.id.toString().trim()!= aTitlePropertyForAllAppModelFormData.id.toString().trim()).toList().where(
                  (element)   =>
                  (
                      element.ATitlePropertyValAr.toString().trim().toLowerCase() +
                          element.ATitlePropertyValAr.toString().trim()
                      // +  element.AValueDescpKr.toString().trim()
                  ).toString().contains(TextFilter1.trim().toLowerCase())).toList();
          // LocListATitlePropertyForAllAppModel =  tmpLocListATitlePropertyForAllAppModel.where(
          //         (element)   =>
          //         (
          //             element.ATitlePropertyValAr.toString().trim().toLowerCase() +
          //                 element.ATitlePropertyValAr.toString().trim()
          //             // +  element.AValueDescpKr.toString().trim()
          //         ).toString().contains(TextFilter.trim().toLowerCase())).toList();
        }else{
          LocListATitlePropertyForAllAppModel =  gSpecialLocalDataProvider.LATitlePropertyForAllAppModel.where((element) => element.id.toString().trim()!= aTitlePropertyForAllAppModelFormData.id.toString().trim()).toList();
        }

      });
    });
    _textController2.addListener((){
      //here you have the changes of your textfield
      print("value 2: ${_textController2.text}");
      //use setState to rebuild the widget
      setState(() {
        TextFilter2=_textController2.text;
        if(TextFilter2.trim().length>0){
          LocListATitlePropertyForAllAppModel =  gSpecialLocalDataProvider.LATitlePropertyForAllAppModel.where((element) => element.id.toString().trim()!= aTitlePropertyForAllAppModelFormData.id.toString().trim()).toList().where(
                  (element)   =>
                  (
                      element.ATitlePropertyValAr.toString().trim().toLowerCase() +
                          element.ATitlePropertyValAr.toString().trim()
                      // +  element.AValueDescpKr.toString().trim()
                  ).toString().contains(TextFilter2.trim().toLowerCase())).toList();
          // LocListATitlePropertyForAllAppModel =  tmpLocListATitlePropertyForAllAppModel.where(
          //         (element)   =>
          //         (
          //             element.ATitlePropertyValAr.toString().trim().toLowerCase() +
          //                 element.ATitlePropertyValAr.toString().trim()
          //             // +  element.AValueDescpKr.toString().trim()
          //         ).toString().contains(TextFilter.trim().toLowerCase())).toList();
        }else{
          LocListATitlePropertyForAllAppModel =  gSpecialLocalDataProvider.LATitlePropertyForAllAppModel.where((element) => element.id.toString().trim()!= aTitlePropertyForAllAppModelFormData.id.toString().trim()).toList();
        }

      });
    });
    getDataToSetList();//Future.delayed(new Duration(seconds: 3),(){ });

  }

  getDataToSetList(){
    setState(() {
      if(aTitlePropertyForAllAppModelFormData.ATitlePropertyParent !=null){
        aTitlePropertyForAllAppModelFormData.ATitlePropertyParent!.forEach((element) {
          selATitlePropertyParent.add(ATitlePropertyForAllAppModel.fromMap(element));
        });
      }

      if(aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren !=null){
        aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren!.forEach((element) {
          selATitlePropertyChildren.add(ATitlePropertyForAllAppModel.fromMap(element));
        });
      }

    });
  }

  List<ATitlePropertyForAllAppModel> LocListATitlePropertyForAllAppModel =[] ;
  var _textController1 = TextEditingController();
  var _textController2 = TextEditingController();
 String TextFilter1='';
  String TextFilter2='';
  @override
  void dispose() {
    // Clean up the controller when the Widget is disposed
    _textController1.dispose();
    _textController2.dispose();
    super.dispose();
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
              child: _buildATypePropertyIdField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyField,
            ),
            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child:
            //
            //   UploadListUrlAttachATitlePropertyLogoProviderField
            //     (
            //       title:
            //       aTitlePropertyForAllAppModelFormData.getTransEnAr('ATitlePropertyLogo',
            //           "ar")
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyDeclareNameField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyValEnField,
            ),

            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyValArField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyValKrField,
            ),

            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyTypeValueField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyTypeInputField,
            ),

            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyTypeFillterField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertyTypeSourceField,
            ),

            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildATitlePropertesHaveImageField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildAValueHaveLogoField,
            ),

            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: setATitlePropertyParenttWid,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: setAselATitlePropertyChildrentWid,
            ),





            SizedBox(height: defaultPadding),
            beginSave==true
                ?Image.asset('assets/loader.gif')
                :rowAction()
          ],
        ),
      ),
    );
  }

  /*

     String  idint  IndexString  ATitlePropertydynamic  ATitlePropertyLogoString  ATitlePropertyTypeInpute
   */




  Widget get _buildATitlePropertyField {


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
                  aTitlePropertyForAllAppModelFormData.getTransEnAr('ATitleProperty',"ar"
                  //    "ar"
                  ) +
                      "* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    aTitlePropertyForAllAppModelFormData.ATitleProperty.toString(),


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
                    onSaved: (String? val) => aTitlePropertyForAllAppModelFormData.ATitleProperty = val.toString(),
                    validator: _validateATitleProperty,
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
  String? _validateATitleProperty(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }


  Widget get _buildATitlePropertyDeclareNameField {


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
                  aTitlePropertyForAllAppModelFormData.getTransEnAr('ATitlePropertyDeclareName',
                      "ar") +
                      "* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    aTitlePropertyForAllAppModelFormData.ATitlePropertyDeclareName.toString(),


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
                    onSaved: (String? val) => aTitlePropertyForAllAppModelFormData.ATitlePropertyDeclareName = val.toString(),
                    validator: _validateATitlePropertyDeclareName,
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
  String? _validateATitlePropertyDeclareName(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildATitlePropertyValEnField {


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
                  aTitlePropertyForAllAppModelFormData.getTransEnAr('ATitlePropertyValEn',
                      "ar") +
                      "* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    aTitlePropertyForAllAppModelFormData.ATitlePropertyValEn.toString(),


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
                    onSaved: (String? val) => aTitlePropertyForAllAppModelFormData.ATitlePropertyValEn = val.toString(),
                    validator: _validateATitlePropertyValEn,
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
  String? _validateATitlePropertyValEn(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildATitlePropertyValArField {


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
                  aTitlePropertyForAllAppModelFormData.getTransEnAr('ATitlePropertyValAr',
                      "ar") +
                      "* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    aTitlePropertyForAllAppModelFormData.ATitlePropertyValAr.toString(),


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
                    onSaved: (String? val) => aTitlePropertyForAllAppModelFormData.ATitlePropertyValAr = val.toString(),
                    validator: _validateATitlePropertyValAr,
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
  String? _validateATitlePropertyValAr(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildATitlePropertyValKrField {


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
                  aTitlePropertyForAllAppModelFormData.getTransEnAr('ATitlePropertyValKr',
                      "ar") +
                      "* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    aTitlePropertyForAllAppModelFormData.ATitlePropertyValKr.toString(),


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
                    onSaved: (String? val) => aTitlePropertyForAllAppModelFormData.ATitlePropertyValKr = val.toString(),
                    validator: _validateATitlePropertyValKr,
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


  String? _validateATitlePropertyValKr(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  List<CompoModel> lddATitlePropertyTypeValue =[];
  Widget get _buildATitlePropertyTypeValueField {
    List<String> LID =[];
    lddATitlePropertyTypeValue.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddATitlePropertyTypeValue
              .firstWhere((element) =>
          element.id ==
              ChkSelectItemID(
                  LID, aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeValue))
              .name,
          onSaved: (String? val) =>
          aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeValue = val.toString(),
          builder: (FormFieldState<String> state) {
            // 2
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: Text(
                    aTitlePropertyForAllAppModelFormData.getTransEnAr(
                        'ATitlePropertyTypeValue',
                        "ar") +
                        "*" +
                        " : ",style:   TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all( 4),
                  child: Container(
                      height:45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:

                        DropdownButtonHideUnderline(
                          child: new DropdownButton<String>(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              dropdownColor: Colors.white, //<
                              focusColor: Colors.white,
                              hint: new Text(
                                  aTitlePropertyForAllAppModelFormData.getTransEnAr(
                                      'ATitlePropertyTypeValue',
                                      "ar") +
                                      "* ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: aTitlePropertyForAllAppModelFormData
                                  .ATitlePropertyTypeValue, //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeValue =
                                      newValue.toString();
                                });
                                state.didChange(newValue.toString());
                              },
                              items: lddATitlePropertyTypeValue.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.name,
                                  child: map.name == 'select'
                                      ? Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.black, fontSize: 18)),
                                );
                              }).toList()),
                        ),
                      )
                  ),
                ),

                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )


              ],
            );
          },
          // 7
          // validator: _validateATitlePropertyTypeValueDropDown,
        ));
  }


  String? _validateATitlePropertyTypeValueDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  List<CompoModel> lddATitlePropertyTypeInput =[];
  Widget get _buildATitlePropertyTypeInputField {
    List<String> LID =[];
    lddATitlePropertyTypeInput.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddATitlePropertyTypeInput
              .firstWhere((element) =>
          element.id ==
              ChkSelectItemID(
                  LID, aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeInput))
              .name,
          onSaved: (String? val) =>
          aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeInput = val.toString(),
          builder: (FormFieldState<String> state) {
            // 2
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: Text(
                    aTitlePropertyForAllAppModelFormData.getTransEnAr(
                        'ATitlePropertyTypeInput',
                        "ar") +
                        "*" +
                        " : ",style:   TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all( 4),
                  child: Container(
                      height:45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:

                        DropdownButtonHideUnderline(
                          child: new DropdownButton<String>(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              dropdownColor: Colors.white, //<
                              focusColor: Colors.white,
                              hint: new Text(
                                  aTitlePropertyForAllAppModelFormData.getTransEnAr(
                                      'ATitlePropertyTypeInput',
                                      "ar") +
                                      "* ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: aTitlePropertyForAllAppModelFormData
                                  .ATitlePropertyTypeInput, //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeInput =
                                      newValue.toString();
                                });
                                state.didChange(newValue.toString());
                              },
                              items: lddATitlePropertyTypeInput.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.name,
                                  child: map.name == 'select'
                                      ? Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.black, fontSize: 18)),
                                );
                              }).toList()),
                        ),
                      )
                  ),
                ),

                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )


              ],
            );
          },
          // 7
          // validator: _validateATitlePropertyTypeInputDropDown,
        ));
  }


  String? _validateATitlePropertyTypeInputDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  List<CompoModel> lddATitlePropertyTypeFillter =[];
  Widget get _buildATitlePropertyTypeFillterField {
    List<String> LID =[];
    lddATitlePropertyTypeFillter.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddATitlePropertyTypeFillter
              .firstWhere((element) =>
          element.id ==
              ChkSelectItemID(
                  LID, aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeFillter))
              .name,
          onSaved: (String? val) =>
          aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeFillter = val.toString(),
          builder: (FormFieldState<String> state) {
            // 2
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: Text(
                    aTitlePropertyForAllAppModelFormData.getTransEnAr(
                        'ATitlePropertyTypeFillter',"ar") +
                        "*" +
                        " : ",style:   TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all( 4),
                  child: Container(
                      height:45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:

                        DropdownButtonHideUnderline(
                          child: new DropdownButton<String>(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              dropdownColor: Colors.white, //<
                              focusColor: Colors.white,
                              hint: new Text(
                                  aTitlePropertyForAllAppModelFormData.getTransEnAr(
                                      'ATitlePropertyTypeFillter',
                                      "ar") +
                                      "* ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: aTitlePropertyForAllAppModelFormData
                                  .ATitlePropertyTypeFillter, //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeFillter =
                                      newValue.toString();
                                });
                                state.didChange(newValue.toString());
                              },
                              items: lddATitlePropertyTypeFillter.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.name,
                                  child: map.name == 'select'
                                      ? Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.black, fontSize: 18)),
                                );
                              }).toList()),
                        ),
                      )
                  ),
                ),

                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )


              ],
            );
          },
          // 7
          // validator: _validateATitlePropertyTypeFillterDropDown,
        ));
  }
  List<CompoModel> lddATitlePropertyTypeSource =[];
  Widget get _buildATitlePropertyTypeSourceField {
    List<String> LID =[];
    lddATitlePropertyTypeSource.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddATitlePropertyTypeSource
              .firstWhere((element) =>  element.id == ChkSelectItemID(LID, aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource))
              .name,
          onSaved: (String? val) =>
          aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource = val.toString(),
          builder: (FormFieldState<String> state) {
            // 2
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: Text(
                    // aTitlePropertyForAllAppModelFormData.getTransEnAr(
                    //     'ATitlePropertyTypeSource',
                    //     AppLocalizations.of(context)!
                    //         .localeName
                    //         .toString()) +
                    //     "*" +
                        "Type Source : ",style:   TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all( 4),
                  child: Container(
                      height:45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:

                        DropdownButtonHideUnderline(
                          child: new DropdownButton<String>(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              dropdownColor: Colors.white, //<
                              focusColor: Colors.white,
                              hint: new Text(
                                  // aTitlePropertyForAllAppModelFormData.getTransEnAr(
                                  //     'ATitlePropertyTypeSource',
                                  //     AppLocalizations.of(context)!
                                  //         .localeName
                                  //         .toString()) +
                                      "TypeSource * ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: aTitlePropertyForAllAppModelFormData
                                  .ATitlePropertyTypeSource, //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  aTitlePropertyForAllAppModelFormData.ATitlePropertyTypeSource =
                                      newValue.toString();
                                });
                                state.didChange(newValue.toString());
                              },
                              items: lddATitlePropertyTypeSource.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.name,
                                  child: map.name == 'select'
                                      ? Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.black, fontSize: 18)),
                                );
                              }).toList()),
                        ),
                      )
                  ),
                ),

                // if (state.isValid == false)
                //   Padding(
                //     padding: const EdgeInsets.all(8.0),
                //     child: Text(
                //       '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                //       style: TextStyle(color: Colors.redAccent),
                //     ),
                //   )


              ],
            );
          },
          // 7
          // validator: _validateATitlePropertyTypeSourceDropDown,
        ));
  }

  String? _validateATitlePropertyTypeSourceDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  String? _validateATitlePropertyTypeFillterDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }




//lddATitlePropertesHaveImage

  List<CompoModel> lddATitlePropertesHaveImage =[];
  Widget get _buildATitlePropertesHaveImageField {
    List<String> LID =[];
    lddATitlePropertesHaveImage.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddATitlePropertesHaveImage.firstWhere((element) =>  element.id == aTitlePropertyForAllAppModelFormData.ATitlePropertyHaveImage.toString()).id,
          onSaved: (String? val) =>
          aTitlePropertyForAllAppModelFormData.ATitlePropertyHaveImage = int.parse(val ??'0') ,
          builder: (FormFieldState<String> state) {
            // 2
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: Text(
                    // aTitlePropertyForAllAppModelFormData.getTransEnAr(
                    //     'ATitlePropertesHaveImage',
                    //     AppLocalizations.of(context)!
                    //         .localeName
                    //         .toString()) +
                    //     "*" +
                    "Have Image : ",style:   TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all( 4),
                  child: Container(
                      height:45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:

                        DropdownButtonHideUnderline(
                          child: new DropdownButton<String>(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              dropdownColor: Colors.white, //<
                              focusColor: Colors.white,
                              hint: new Text(
                                // aTitlePropertyForAllAppModelFormData.getTransEnAr(
                                //     'ATitlePropertesHaveImage',
                                //     AppLocalizations.of(context)!
                                //         .localeName
                                //         .toString()) +
                                  "TypeSource * ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: aTitlePropertyForAllAppModelFormData
                                  .ATitlePropertyHaveImage.toString(), //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  aTitlePropertyForAllAppModelFormData.ATitlePropertyHaveImage =  int.parse(newValue??'0');
                                });
                                state.didChange(newValue ??'0');
                              },
                              items: lddATitlePropertesHaveImage.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.id,
                                  child: map.id == '0'
                                      ? Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.black, fontSize: 18)),
                                );
                              }).toList()),
                        ),
                      )
                  ),
                ),

                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )


              ],
            );
          },
          // 7
          // validator: _validateATitlePropertesHaveImageDropDown,
        ));
  }

  Widget get _buildAValueHaveLogoField {
    List<String> LID =[];
    lddATitlePropertesHaveImage.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddATitlePropertesHaveImage
              .firstWhere((element) =>  element.id == aTitlePropertyForAllAppModelFormData.ATValueHaveImage.toString())
              .id,
          onSaved: (String? val) =>
          aTitlePropertyForAllAppModelFormData.ATValueHaveImage = int.parse(val ??'0') ,
          builder: (FormFieldState<String> state) {
            // 2
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: Text(
                    // aTitlePropertyForAllAppModelFormData.getTransEnAr(
                    //     'AValueHaveLogo',
                    //     AppLocalizations.of(context)!
                    //         .localeName
                    //         .toString()) +
                    //     "*" +
                    "Have Image : ",style:   TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all( 4),
                  child: Container(
                      height:45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:

                        DropdownButtonHideUnderline(
                          child: new DropdownButton<String>(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              dropdownColor: Colors.white, //<
                              focusColor: Colors.white,
                              hint: new Text(
                                // aTitlePropertyForAllAppModelFormData.getTransEnAr(
                                //     'AValueHaveLogo',
                                //     AppLocalizations.of(context)!
                                //         .localeName
                                //         .toString()) +
                                  "TypeSource * ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: aTitlePropertyForAllAppModelFormData
                                  .ATValueHaveImage.toString(), //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  aTitlePropertyForAllAppModelFormData.ATValueHaveImage =  int.parse(newValue ??'0');
                                });
                                state.didChange(newValue ??'0');
                              },
                              items: lddATitlePropertesHaveImage.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.id,
                                  child: map.id == '0'
                                      ? Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.name.toString(),
                                      style: new TextStyle(
                                          color: Colors.black, fontSize: 18)),
                                );
                              }).toList()),
                        ),
                      )
                  ),
                ),

                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )


              ],
            );
          },
          // 7
          // validator: _validateAValueHaveLogoDropDown,
        ));
  }




  //lATypePropertyModel
 //حالة خاصة
  Widget get _buildATypePropertyIdField {
    List<String> LID =[];
    lATypePropertyModel.forEach((element) {
      LID.add(element.ATypeProperty.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue:  lATypePropertyModel.firstWhere((element) =>  element.ATypeProperty.toString().trim() == aTitlePropertyForAllAppModelFormData.ATypePropertyId.toString().trim(),orElse: ()=>ATypePropertyModel.fromMap(ATypePropertyModel.staticToJsonID())).ATypeProperty,
          onSaved: (String? val) =>
          aTitlePropertyForAllAppModelFormData.ATypePropertyId =val.toString().trim(),
          builder: (FormFieldState<String> state) {
            // 2
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: Text(
                    // aTitlePropertyForAllAppModelFormData.getTransEnAr(
                    //     'ATypePropertyId',
                    //     AppLocalizations.of(context)!
                    //         .localeName
                    //         .toString()) +
                    //     "*" +
                    "Type Propert : ",style:   TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all( 4),
                  child: Container(
                      height:45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:

                        DropdownButtonHideUnderline(
                          child: new DropdownButton<String>(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              dropdownColor: Colors.white, //<
                              focusColor: Colors.white,
                              hint: new Text(
                                  "ATypePropertyId * ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: aTitlePropertyForAllAppModelFormData .ATypePropertyId.toString(), //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  aTitlePropertyForAllAppModelFormData.ATypePropertyId =  newValue.toString();
                                });
                                state.didChange(newValue.toString());
                              },
                              items: lATypePropertyModel.map((ATypePropertyModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.ATypeProperty,
                                  child: map.ATypeProperty == 'other'
                                      ? Text(map.ATypePropertyEn.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.ATypePropertyEn.toString(),
                                      style: new TextStyle(
                                          color: Colors.black, fontSize: 18)),
                                );
                              }).toList()),
                        ),
                      )
                  ),
                ),

                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )


              ],
            );
          },
          // 7
          // validator: _validateATypePropertyIdDropDown,
        ));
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

      provider.setViewATitlePropertyForAllAppModelAddEdit(0,new ATitlePropertyForAllAppModel.fromMapID('', ATitlePropertyForAllAppModel.staticToJsonID()));


    }
  }

  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
  Future _doRegister() async {

    print('enter do it');
    final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
    ATitlePropertyForAllAppModel aTitlePropertyForAllAppModelToAddFromUpload = provider.aTitlePropertyForAllAppModel;
    // setState(() {
    //   // AddEditMode==2?
    //   isNotHaveImage =  false;
    //   //: isNotHaveImage =  aTitlePropertyForAllAppModelToAddFromUpload.datatoUpload != null ? false : true;
    // });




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
         aTitlePropertyForAllAppModelFormData.setDynVal(
             'ATitlePropertyLogo',
             { "filename": Filename,
               "mime": FileMIME,
               "filesize": FileSize,
             });
         final listImage = [{ "blop": headerB64,
           "blopthumbnail": thumbnailDataU8HeaderB64,
           "filename": Filename,
           "mime": FileMIME,
           "filesize": FileSize,
         }];
         // aTitlePropertyForAllAppModelFormData.ATitlePropertyParent!.forEach((element) {
         //   selATitlePropertyParent.add(ATitlePropertyForAllAppModel.fromMap(element as Map<String,dynamic>));
         // });
         // aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren!.forEach((element) {
         //   selATitlePropertyChildren.add(ATitlePropertyForAllAppModel.fromMap(element as Map<String,dynamic>));
         // });

         if(selATitlePropertyParent.length>0){
           aTitlePropertyForAllAppModelFormData.ATitlePropertyParent=[];
           selATitlePropertyParent.forEach((element) {
             aTitlePropertyForAllAppModelFormData.ATitlePropertyParent!.add(element.toJsonID());
           });
         }else{
           aTitlePropertyForAllAppModelFormData.ATitlePropertyParent=null;
         }

         if(selATitlePropertyChildren.length>0){
           aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren=[];
           selATitlePropertyChildren.forEach((element) {
             aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren!.add(element.toJsonID());
           });
         }else{
           aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren=null;
         }



         String id = await basicInfo.addAnyDocWithRetFun(ATitlePropertyForAllAppModel.staticNameCollection(),aTitlePropertyForAllAppModelFormData.toJson(),myUsersApp_Provider.userApp.token.toString(),listImage,context);
         setState(() {
           beginSave=false;
         });


         provider.setViewATitlePropertyForAllAppModelAddEdit(0,new ATitlePropertyForAllAppModel.fromMapID('', ATitlePropertyForAllAppModel.staticToJsonID()));


       }else{
         setState(() {
           beginSave=true;
         });
         print('beginEdit');

         final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

         if(selATitlePropertyParent.length>0){
           aTitlePropertyForAllAppModelFormData.ATitlePropertyParent=[];
           selATitlePropertyParent.forEach((element) {
             aTitlePropertyForAllAppModelFormData.ATitlePropertyParent!.add(element.toJsonID());
           });
         }else{
           aTitlePropertyForAllAppModelFormData.ATitlePropertyParent=null;
         }

         if(selATitlePropertyChildren.length>0){
           aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren=[];
           selATitlePropertyChildren.forEach((element) {
             aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren!.add(element.toJsonID());
           });
         }else{
           aTitlePropertyForAllAppModelFormData.ATitlePropertyChildren=null;
         }

         print('here there');
         print(aTitlePropertyForAllAppModelFormData.toJsonWithOutImage());
         await basicInfo.updateDocFun(ATitlePropertyForAllAppModel.staticNameCollection(),aTitlePropertyForAllAppModelFormData.id.toString(),aTitlePropertyForAllAppModelFormData.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString() ,context);

         setState(() {
           beginSave=false;
         });
         //toJsonWithOutImage
         provider.setViewATitlePropertyForAllAppModelAddEdit(0,new ATitlePropertyForAllAppModel.fromMapID('', ATitlePropertyForAllAppModel.staticToJsonID()));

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
                      aTitlePropertyForAllAppModelFormData.ATitlePropertyLogo!=null ?
                      Image.network(
                        //userApp.urlImageAvatar!['filename'].toString()
                        // '${firebaseUploadPublicUrl("thumbnail"+aTitlePropertyForAllAppModelFormData.ATitlePropertyLogo!['filename'].toString())}',
                        '${firebaseUploadPublicUrl(aTitlePropertyForAllAppModelFormData.ATitlePropertyLogo!['filename'].toString())}',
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
          ATitlePropertyForAllAppModel.staticNameCollection(),
          aTitlePropertyForAllAppModelFormData.id.toString(),
          // {"urlImageAvatar": Filename},
          {'ATitlePropertyLogo':{ "filename": Filename,
                                    "mime": FileMIME,
                                    "filesize": FileSize,
                                  }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'ATitlePropertyLogo',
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
        aTitlePropertyForAllAppModelFormData.ATitlePropertyLogo={ "filename": Filename,
          "mime": FileMIME,
          "filesize": FileSize,
        };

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








  