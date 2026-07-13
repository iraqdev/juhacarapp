import 'dart:io'; import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';


import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';

import 'package:flutter/material.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:nanoid/nanoid.dart';


// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;

class MainAddEditSettingCategoriesModelPage extends StatefulWidget {
  const MainAddEditSettingCategoriesModelPage({Key? key}) : super(key: key);

  @override
  _MainAddEditSettingCategoriesModelPageState createState() => _MainAddEditSettingCategoriesModelPageState();
}

class _MainAddEditSettingCategoriesModelPageState extends State<MainAddEditSettingCategoriesModelPage> {
  late SettingCategoriesModel
  settingCategoriesModelFormData ;


  int AddEditMode = 0;

  // bool isNotHaveImage = false;
  var task;


  bool beginSave=false;
  bool beginLoad=false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  late   MyUsersApp_Provider myUsersApp_Provider;
  List<SettingDepartmentModel> LocListSettingDepartmentModel =[] ;
  List<SettingActivitiesModel> LocListSettingActivitiesModel =[] ;
  List<SettingOperationModel> LocListSettingOperationModel =[] ;
  late  GSpecialLocalDataProvider  gSpecialLocalDataProvider;
  @override
  void initState() {
    super.initState();


    final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    // LocListSettingDepartmentModel =  gSpecialLocalDataProvider.ListSettingDepartmentModel;
    // LocListSettingActivitiesModel =  gSpecialLocalDataProvider.ListSettingActivitiesModel;
    LocListSettingOperationModel = gSpecialLocalDataProvider.ListSettingOperationModel;
    this.settingCategoriesModelFormData  = provider.settingCategoriesModel;


    AddEditMode = provider.viewSettingCategoriesModelAddEdit;

    if (AddEditMode == 1) {

      settingCategoriesModelFormData.DepartmentId = 'select';

      settingCategoriesModelFormData.ActivitiesId = 'select';


    }
    getDataFutureDepartment();
    getDataFutureActivities();
    // getDataListToSet();

  }

  getDataListToSetDepartment(){

    lddDepartmentId = [CompoModel('select', "select")];
    LocListSettingDepartmentModel.forEach((element) {

      lddDepartmentId.add(CompoModel(element.Department.toString().trim(), element.Department.toString().trim()));

    });


    lddActivitiesId = [CompoModel('select', "select")];
    LocListSettingActivitiesModel.forEach((element) {

      lddActivitiesId.add(CompoModel(element.ActivitiesSystem.toString().trim(), element.ActivitiesSystem.toString().trim()));

    });


  }
  getDataListToSetActivities(){

    lddDepartmentId = [CompoModel('select', "select")];
    LocListSettingDepartmentModel.forEach((element) {

      lddDepartmentId.add(CompoModel(element.Department.toString().trim(), element.Department.toString().trim()));

    });


    lddActivitiesId = [CompoModel('select', "select")];
    LocListSettingActivitiesModel.forEach((element) {

      lddActivitiesId.add(CompoModel(element.ActivitiesSystem.toString().trim(), element.ActivitiesSystem.toString().trim()));

    });


  }
  //getDataFutureDepartment()
  //getDataFutureActivities()
  //Department
  getDataFutureDepartment() async {

    print(' getDataFuture()');
    beginLoad=true;
    try{
      final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

      final providerAddEditBufferProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
      List<SettingDepartmentModel>? lSettingDepartmentModeltmp =  await dataBaseProvider().getSettingDepartmentModelServiceFutureList(myUsersApp_Provider.userApp.token.toString(),
          0,
          200,
          '',
          null) ;
      //lSettingDepartmentModel = (await dataBaseProvider().getSettingDepartmentModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SettingDepartmentModel>();
      if(lSettingDepartmentModeltmp!=null){

        LocListSettingDepartmentModel = lSettingDepartmentModeltmp.toList();

        LocListSettingDepartmentModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
        providerAddEditBufferProvider.setMax_SettingDepartmentModel( LocListSettingDepartmentModel.last.Index!+1 );

      } else{
        LocListSettingDepartmentModel=[];
        providerAddEditBufferProvider.setMax_SettingDepartmentModel(1);

      }

      beginLoad=false;
      setState(() {

      });
    }catch(exp){
      beginLoad=false;
      setState(() {

      });
    }finally{
      getDataListToSetDepartment();
    }




  }

  //Activite
  getDataFutureActivities() async {

    print(' getDataFuture()');
    beginLoad=true;
    try{
      final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

      final providerAddEditBufferProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
      List<SettingActivitiesModel>? lSettingActivitiesModeltmp =  await dataBaseProvider().getSettingActivitiesModelServiceFutureList(myUsersApp_Provider.userApp.token.toString(),
          0,
          200,
          '',
          null) ;
      //lSettingActivitiesModel = (await dataBaseProvider().getSettingActivitiesModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SettingActivitiesModel>();
      if(lSettingActivitiesModeltmp!=null){

        LocListSettingActivitiesModel = lSettingActivitiesModeltmp.toList();
        LocListSettingActivitiesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
        providerAddEditBufferProvider.setMax_SettingActivitiesModel( LocListSettingActivitiesModel.last.Index!+1 );

      } else{
        LocListSettingActivitiesModel=[];
        providerAddEditBufferProvider.setMax_SettingActivitiesModel(1);

      }

      beginLoad=false;
      setState(() {

      });
    }catch(exp){
      beginLoad=false;
      setState(() {

      });
    }finally{
      getDataListToSetActivities();
    }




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
              child: _buildCategoriesField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildCategoriesArField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildCategoriesKrField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildCategoriesEnField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildDepartmentIdField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildActivitiesIdField,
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

     String  idint  IndexString  ATitlePropertydynamic  CategoriesLogoMainString  ATitlePropertyTypeInpute
   */






  Widget get _buildCategoriesField {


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

                      "Categories Declare* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingCategoriesModelFormData.Categories.toString(),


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

                    onSaved: (String? val) {
                      String stvaltmp = val.toString();
                      if(stvaltmp.trim().length>0){
                        stvaltmp = stvaltmp.replaceAll(" ", "");
                        settingCategoriesModelFormData.Categories = stvaltmp.trim();
                      }else{
                        return ;
                      }
                   },
                    validator: _validateCategories,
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
  String? _validateCategories(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildCategoriesArField {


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

                      "Categories Ar * :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingCategoriesModelFormData.CategoriesAr.toString(),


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
                    onSaved: (String? val) => settingCategoriesModelFormData.CategoriesAr = val.toString().trim(),
                    validator: _validateCategoriesAr,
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
  String? _validateCategoriesAr(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildCategoriesKrField {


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

                      "Categories Kr * :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingCategoriesModelFormData.CategoriesKr.toString(),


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
                    onSaved: (String? val) => settingCategoriesModelFormData.CategoriesKr = val.toString().trim(),
                    validator: _validateCategoriesKr,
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
  String? _validateCategoriesKr(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  Widget get _buildCategoriesEnField {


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

                      "Categories En :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                    settingCategoriesModelFormData.CategoriesEn.toString(),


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
                    onSaved: (String? val) => settingCategoriesModelFormData.CategoriesEn = val.toString().trim(),
                    validator: _validateCategoriesEn,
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
  String? _validateCategoriesEn(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }




  List<CompoModel> lddDepartmentId =[];
  Widget get _buildDepartmentIdField {
    List<String> LID =[];
    lddDepartmentId.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddDepartmentId
              .firstWhere(
                (element) => element.id == ChkSelectItemID(LID, settingCategoriesModelFormData.DepartmentId),
            orElse: () => CompoModel('select', 'select'), // يرجع عنصر افتراضي
          )
              .id,
          onSaved: (String? val) =>
          settingCategoriesModelFormData.DepartmentId = val.toString(),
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

                        " Department * : ",style:   TextStyle(fontWeight: FontWeight.bold),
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

                                      "Department * ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: settingCategoriesModelFormData
                                  .DepartmentId, //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  settingCategoriesModelFormData.DepartmentId =
                                      newValue.toString();
                                });
                                state.didChange(newValue.toString());
                              },
                              items: lddDepartmentId.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.id,
                                  child: map.id == 'select'
                                      ? Text(map.id.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.id.toString(),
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
          validator: _validateDepartmentIdDropDown,
        ));
  }


  String? _validateDepartmentIdDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
  List<CompoModel> lddActivitiesId =[];
  Widget get _buildActivitiesIdField {
    List<String> LID =[];
    lddActivitiesId.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
          // 1
          initialValue: lddActivitiesId
              .firstWhere((element) =>
          element.id ==
              ChkSelectItemID(
                  LID, settingCategoriesModelFormData.ActivitiesId),
            orElse: () => CompoModel('select', 'select'))
              .id,
          onSaved: (String? val) =>
          settingCategoriesModelFormData.ActivitiesId = val.toString(),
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

                        "Activities*" +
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
                                  "Activities*" +
                                      "* ",style: new TextStyle(
                                  color: Colors.black, fontSize: 18)),
                              value: settingCategoriesModelFormData
                                  .ActivitiesId, //?? 'select',
                              isDense: true,
                              onChanged: (String? newValue) {
                                setState(() {
                                  settingCategoriesModelFormData.ActivitiesId =
                                      newValue.toString();
                                });
                                state.didChange(newValue.toString());
                              },
                              items: lddActivitiesId.map((CompoModel map) {
                                return new DropdownMenuItem<String>(
                                  value: map.id,
                                  child: map.id == 'select'
                                      ? Text(map.id.toString(),
                                      style: new TextStyle(
                                          color: Colors.grey, fontSize: 16))
                                      : Text(map.id.toString(),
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
          validator: _validateActivitiesIdDropDown,
        ));
  }


  String? _validateActivitiesIdDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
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

      provider.setViewSettingCategoriesModelAddEdit(0,new SettingCategoriesModel.fromMapID('', SettingCategoriesModel.staticToJsonID()));


    }
  }

  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
  Future _doRegister() async {

    print('enter do it');
    final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
    SettingCategoriesModel settingCategoriesModelToAddFromUpload = provider.settingCategoriesModel;
 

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
         settingCategoriesModelFormData.setDynVal(
             'CategoriesLogoMain',
             MetaDataModel.fromMap(   { "filename": Filename,
               "mime": FileMIME,
               "filesize": FileSize,
             })
             );
         final listImage = [{ "blop": headerB64,
           "blopthumbnail": thumbnailDataU8HeaderB64,
           "filename": Filename,
           "mime": FileMIME,
           "filesize": FileSize,
         }];
     
       

         String id = await basicInfo.addAnyDocWithRetFun(SettingCategoriesModel.staticNameCollection(),settingCategoriesModelFormData.toJson(),myUsersApp_Provider.userApp.token.toString(),listImage,context);
         List<Map<String,dynamic>> listSettingSchemaModel =[];
         int ks=1;
         LocListSettingOperationModel.forEach((element) {
           SettingSchemaModel settingSchemaModel = new SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());
           settingSchemaModel.Index= settingCategoriesModelFormData.Index! *1000+ks;
           ks++;
           settingSchemaModel.CategurayId = settingCategoriesModelFormData.Categories;
           settingSchemaModel.OperationId = element.OperationType;
           settingSchemaModel.Roles = 'select';
           settingSchemaModel.SchemaTitle = '';
           settingSchemaModel.SchemaDetails=null;

           listSettingSchemaModel.add(settingSchemaModel.toJson());

         });

         if(listSettingSchemaModel.length>0){
           bool ssf = await basicInfo.addAnyDocMAnyFun(SettingSchemaModel.staticNameCollection(),listSettingSchemaModel,myUsersApp_Provider.userApp.token.toString(),context);
         }

         setState(() {
           beginSave=false;
         });


         provider.setViewSettingCategoriesModelAddEdit(0,new SettingCategoriesModel.fromMapID('', SettingCategoriesModel.staticToJsonID()));


       }else{
         setState(() {
           beginSave=true;
         });
         print('beginEdit');

         final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

  

         await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),settingCategoriesModelFormData.id.toString(),settingCategoriesModelFormData.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString() ,context);

         setState(() {
           beginSave=false;
         });
         //toJsonWithOutImage
         provider.setViewSettingCategoriesModelAddEdit(0,new SettingCategoriesModel.fromMapID('', SettingCategoriesModel.staticToJsonID()));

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
                      settingCategoriesModelFormData.CategoriesLogoMain!=null ?
                      Image.network(
                        //userApp.urlImageAvatar!['filename'].toString()
                        // '${firebaseUploadPublicUrl("thumbnail"+settingCategoriesModelFormData.CategoriesLogoMain!['filename'].toString())}',
                        '${firebaseUploadPublicUrl(settingCategoriesModelFormData.CategoriesLogoMain!.filename.toString())}',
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
          SettingCategoriesModel.staticNameCollection(),
          settingCategoriesModelFormData.id.toString(),
          // {"urlImageAvatar": Filename},
          {'CategoriesLogoMain':{ "filename": Filename,
                                    "mime": FileMIME,
                                    "filesize": FileSize,
                                  }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'CategoriesLogoMain',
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
        settingCategoriesModelFormData.CategoriesLogoMain=new MetaDataModel.fromMap({ "filename": Filename,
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








  