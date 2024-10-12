import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/model/generateMOd/AnyListModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/CoreDetailesModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/widgets/builderSchemaDetailesForm/MultiChoose.dart';
import 'package:juhacar/widgets/builderSchemaDetailesForm/SingleChoose.dart';
import 'package:juhacar/widgets/builderSchemaDetailesForm/bottomsheetFromAnyWhere.dart';
import 'package:provider/provider.dart';


class AddEdit_CoreDetails_SecondScreen extends StatefulWidget {
  const AddEdit_CoreDetails_SecondScreen({Key? key}) : super(key: key);

  @override
  State<AddEdit_CoreDetails_SecondScreen> createState() => _AddEdit_CoreDetails_SecondScreenState();
}

class _AddEdit_CoreDetails_SecondScreenState extends State<AddEdit_CoreDetails_SecondScreen> {
  late CoreMainModel coreMainModelFormData ;


  List<SettingDepartmentModel> ListDepartment =[];
  List<SettingCategoriesModel> ListCategories =[];
  late SettingDepartmentModel settingDepartmentModel;


  // final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late SettingSchemaModel settingSchemaModel;// = SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());


  String token='';
  int AddEditMode = 0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    coreMainModelFormData         = generalProvider.coreMainModel;
    AddEditMode = generalProvider.viewCoreMainModelAddEdit;
    try{
      coreMainModelFormData.ListMedia!.forEach((action){
        action.AddEditMode=AddEditMode;
      });
    }catch(expM){}
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);


    ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
    //--
    if(myUsersApp_Provider.userApp.role.toString()=='store'){
      storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    }

    if (AddEditMode == 1) {
      settingDepartmentModel  = myUsersApp_Provider.userApp.role.toString()=='store'? storeModel.ListDepartmentActive![0]  : gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((test)=>test.Index==4,orElse: ()=> SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID()));
      ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();

    }else{
      settingDepartmentModel = gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((test)=>test.Department.toString().trim()==coreMainModelFormData.DepartmentId.toString().trim(),orElse: ()=> SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID()));
      ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();

    }
    //--




    settingSchemaModel            = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere((element) => (element.CategurayId == coreMainModelFormData.CategoryId.toString() && element.OperationId == 'supply' && element.SchemaStatus=='Ready'),  orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
    if(settingSchemaModel.id.toString().isEmpty){
      settingSchemaModel            = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere((element) => (element.DepartmentId == coreMainModelFormData.DepartmentId.toString()   && element.SchemaStatus=='Ready'),  orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
    }





    lATitlePropertyForAllAppModel = gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
    // lAValuePropertyForAllAppModel = gSpecialLocalDataProvider.lAValuePropertyForAllAppModel;
    mapListAValuePropertyForAll   = gSpecialLocalDataProvider.mapListAValuePropertyForAll;



    buildFormFun(0);

  }

  void buildFormFun([int secondbuild=1]){




    int indexSD=0;
    ListFieldWidget =[];
    //ListFieldWidget.add(SizedBox(height: 45,child:InkWell(child: Text('Re-build'),onTap: (){ buildFormFun();},) ,));

    settingSchemaModel.SchemaDetails!.forEach((elementSD) {

      SettingSchemaDetailsModel settingSchemaDetailsModel = elementSD;

      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel = lATitlePropertyForAllAppModel.firstWhere((elementProperty) => elementProperty.ATitlePropertyDeclareName.toString()==settingSchemaDetailsModel.TitleProperty.toString());


      //اولاً ناخذ قيمة كل خاصية مع التحقق من السنين
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel =[];
      try{
        if(aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString().trim()=='YearMake'){
          print('in  YearModel');
          for(int i=DateTime.now().year+1;i>1900;i--){

            AValuePropertyForAllAppModel aValuePropertyForAllAppModel = new AValuePropertyForAllAppModel.fromMap(AValuePropertyForAllAppModel.staticToJsonID());
            aValuePropertyForAllAppModel.id=i.toString();
            aValuePropertyForAllAppModel.Index=i;
            aValuePropertyForAllAppModel.AValueDescp=i.toString();
            aValuePropertyForAllAppModel.AValueDescpAr=i.toString();
            aValuePropertyForAllAppModel.AValueDescpKr=i.toString();
            aValuePropertyForAllAppModel.AValueDescpFT=i.toString();
            lAValuePropertyForAllAppModel.add(aValuePropertyForAllAppModel);
          }
          print(lAValuePropertyForAllAppModel.length);

        }else{

          mapListAValuePropertyForAll.keys.forEach((elementKey) {
            if(elementKey.toString().compareTo(aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString()) == 0 ){
              print(aTitlePropertyForAllAppModel.ATitlePropertyDeclareName);
              lAValuePropertyForAllAppModel =   mapListAValuePropertyForAll[elementKey] !=null? mapListAValuePropertyForAll[elementKey]!.toList():[];
              print(lAValuePropertyForAllAppModel.length);
            }
          });


        }


         /// second check if have parent التحقق اذا كان لديه صفة اب لاخذ قيم الابناء الصفة التي ترتبط بالاب مثل براند الشركة اب لطراز السيارة
        // التحقق من وجب كاستينك للقائمة اذا كان هناك اب
        // قائمة تتاثر بقائمة
        if(aTitlePropertyForAllAppModel.ATitlePropertyParent!.length>0){//التحقق من وجود اباء
          print('h1');
          print(aTitlePropertyForAllAppModel.ATitlePropertyValAr);

          aTitlePropertyForAllAppModel.ATitlePropertyParent!.forEach((elementPropertyParent) {//الوصول الى الاباء
            ATitlePropertyForAllAppModel aTitlePropertyForAllAppModelParentProperty = ATitlePropertyForAllAppModel.fromMap(elementPropertyParent);//استخراج الاب
            settingSchemaModel.SchemaDetails!.forEach((elementSDcheck) {//الرجوع على السكيما والمقاطعة مع معلومات الاب
              SettingSchemaDetailsModel settingSchemaDetailsModelForCheckParent = elementSDcheck;

              ATitlePropertyForAllAppModel aTitlePropertyForAllAppModelParentForCheck = lATitlePropertyForAllAppModel.firstWhere((elementPropertyForCheckParent) =>
              elementPropertyForCheckParent.ATitlePropertyDeclareName.toString() == settingSchemaDetailsModelForCheckParent.TitleProperty.toString());

              if (aTitlePropertyForAllAppModelParentProperty.ATitlePropertyDeclareName.toString().trim()==aTitlePropertyForAllAppModelParentForCheck.ATitlePropertyDeclareName.toString().trim()){
                print('h2');
                print(aTitlePropertyForAllAppModelParentProperty.ATitlePropertyValAr);

                CoreDetailesModel CoreDetailesModelSelectFromParent = new CoreDetailesModel.fromMap( coreMainModelFormData.ListAttributes!.firstWhere((elementListAttributes) => elementListAttributes.AProperty == aTitlePropertyForAllAppModelParentProperty.ATitlePropertyDeclareName.toString(),orElse: ()=> CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID())).toJsonID());
                print('length h4 ' + CoreDetailesModelSelectFromParent.AValueString.toString() );
                List<SubLinkModel> lSubLinkModelForPreperty = gSpecialLocalDataProvider.LSubLinkModel.where((elementSL) => elementSL.IdParentMasterProperty.toString() == aTitlePropertyForAllAppModelParentProperty.id && elementSL.IdParentSubProperty.toString() == aTitlePropertyForAllAppModel.id && elementSL.IdMainValue.toString() == CoreDetailesModelSelectFromParent.AValueId.toString() ).toList();
                print('length h3 ' + lSubLinkModelForPreperty.length.toString());




               // AValuePropertyForAllAppModel aValuePropertyForAllAppModelSelectedFromParent = new AValuePropertyForAllAppModel(co)
                if( lSubLinkModelForPreperty.length>0){
                  lAValuePropertyForAllAppModel =[];
                  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModeltmp =    mapListAValuePropertyForAll[aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString().trim()]!.toList();
                  print('h 5 ${lAValuePropertyForAllAppModeltmp.length}');
                  lSubLinkModelForPreperty.forEach((elementSLFromParent) {
                    if(elementSLFromParent.IdParentMasterProperty == aTitlePropertyForAllAppModelParentProperty.id){
                      AValuePropertyForAllAppModel aValuePropertyForAllAppModelTmp = lAValuePropertyForAllAppModeltmp.firstWhere((elementSf) => elementSf.id == elementSLFromParent.IdSubValue ,orElse: ()=>AValuePropertyForAllAppModel.fromMap(AValuePropertyForAllAppModel.staticToJsonID()));
                    // print('h 6 ${aValuePropertyForAllAppModelTmp.AValueDescpAr}');
                    lAValuePropertyForAllAppModel.add(aValuePropertyForAllAppModelTmp);
                    }

                  });
                  // if(){
                  //
                  // }
                //lAValuePropertyForAllAppModel
                }




              }
            });
          });



        }
        //

      }catch(exp){
        print('not have value');
      }

      ///third التحقق من الصفة لديها ابناء صفات مرتبطة كي ننقل متغير مضاء ان لديه ابناء مع اسماء صفات الابناء للنتعامل معها لاحقاً
      bool itsHaveChildren=false;
      List<String> listChildren=[];
      try{
        settingSchemaModel.SchemaDetails!.forEach((elementSDcheck) {
          SettingSchemaDetailsModel settingSchemaDetailsModelForCheckParent = elementSDcheck;
          print('R1');
          ATitlePropertyForAllAppModel aTitlePropertyForAllAppModelchildrenForCheck = lATitlePropertyForAllAppModel.firstWhere((elementPropertyForCheckParent) =>

          elementPropertyForCheckParent.ATitlePropertyDeclareName.toString() == settingSchemaDetailsModelForCheckParent.TitleProperty.toString()   );
          print('R2');
          if(aTitlePropertyForAllAppModelchildrenForCheck.ATitlePropertyParent!.length>0){
            print('R3');
            aTitlePropertyForAllAppModelchildrenForCheck.ATitlePropertyParent!.forEach((elementPropertyParent) { //الوصول الى الاباء
              print('R4');
              ATitlePropertyForAllAppModel aTitlePropertyForAllAppModelParentProperty = ATitlePropertyForAllAppModel.fromMap(elementPropertyParent);
              print('R5');
              if(aTitlePropertyForAllAppModelParentProperty.ATitlePropertyDeclareName.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString()){
                //if()
                print('R6');
                itsHaveChildren = true;
                listChildren.add(aTitlePropertyForAllAppModelchildrenForCheck.ATitlePropertyDeclareName.toString());
                /// send name chlidren property سننقل اسماء الابناء لكي يحذف قيمتهن عند كل اختيار جديد وفق عملية خاصة
                print('R7');
              }
            });
          }

        });
      }catch(exp){
        print('error 2'+ exp.toString());
      }
      print(elementSD);
      if(settingSchemaDetailsModel.SingleOrMultiOrLock=='Single'){
        bool itsHaveParent=false;

        if(aTitlePropertyForAllAppModel.ATitlePropertyParent!=null ){
          itsHaveParent=true;
        }
        ListFieldWidget.add(
            buildFieldSingleChooseDynamics(indexSD,settingSchemaDetailsModel,aTitlePropertyForAllAppModel,lAValuePropertyForAllAppModel,itsHaveChildren,listChildren,false)
        );
      }else if(settingSchemaDetailsModel.SingleOrMultiOrLock=='Lock'){
        bool itsHaveParent=false;

        if(aTitlePropertyForAllAppModel.ATitlePropertyParent!=null ){
          itsHaveParent=true;
        }
        /// set value if lock
        if(secondbuild==0){
          AValuePropertyForAllAppModel aValuePropertyForAllAppModelIfLock = lAValuePropertyForAllAppModel.firstWhere((elementValueIfLock) => elementValueIfLock.id.toString() == settingSchemaDetailsModel.SelectedValueIfLock.toString(),orElse: ()=>AValuePropertyForAllAppModel.fromMap(AValuePropertyForAllAppModel.staticToJsonID()))  ;
          print('set if lock = ${aValuePropertyForAllAppModelIfLock.AValueDescpAr}');
          CoreDetailesModel coreDetailesModel = new CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID());
          coreDetailesModel.Core_id =  coreMainModelFormData.id;
          coreDetailesModel.AProperty = aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
          coreDetailesModel.AValueId = aValuePropertyForAllAppModelIfLock.id.toString();
          coreDetailesModel.AValueString = aValuePropertyForAllAppModelIfLock.AValueDescp.toString() + aValuePropertyForAllAppModelIfLock.AValueDescpAr.toString() + aValuePropertyForAllAppModelIfLock.AValueDescpKr.toString();
          coreMainModelFormData.ListAttributes!.removeWhere((element) => element.AProperty.toString()==aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString());
          coreMainModelFormData.ListAttributes!.add(coreDetailesModel);
          // generalProvider.setCoreMainModel(coreMainModelFormData);

        }


        ListFieldWidget.add(buildFieldSingleChooseDynamics(indexSD,settingSchemaDetailsModel,aTitlePropertyForAllAppModel,lAValuePropertyForAllAppModel,itsHaveChildren,listChildren,true)
        );
      }else if(settingSchemaDetailsModel.SingleOrMultiOrLock=='Multi'){
        bool itsHaveParent=false;

        if(aTitlePropertyForAllAppModel.ATitlePropertyParent!=null ){
          itsHaveParent=true;
        }
        ListFieldWidget.add(
            buildFieldMultiChooseDynamics(indexSD,settingSchemaDetailsModel,aTitlePropertyForAllAppModel,lAValuePropertyForAllAppModel,itsHaveChildren,listChildren,false)
        );
      }

      indexSD++;
    });

    /// Form Validation التحقق من القيم المختاره تتطابق مع المطلوب ، عدا ذلك لامكن الانتقال
    List<bool> ListCheckField=[];
    int CountCheckField=0;
    bool checkField=false;
    settingSchemaModel.SchemaDetails!.forEach((elementSD) {
      SettingSchemaDetailsModel settingSchemaDetailsModel =  elementSD;
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel = lATitlePropertyForAllAppModel.firstWhere((elementProperty) => elementProperty.ATitlePropertyDeclareName.toString()==settingSchemaDetailsModel.TitleProperty.toString());

      if(settingSchemaDetailsModel.RequiredOrOptional.toString()=='Required'){
        CountCheckField++;
        if(coreMainModelFormData.ListAttributes !=null && coreMainModelFormData.ListAttributes!.length > 0 &&  coreMainModelFormData.ListAttributes!.where((element) => element.AProperty.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName ).toList().length>0) {
          ListCheckField.add(true);
        }
      }

    });
    ListFieldWidget.add(SizedBox(height: 200,));
    if(ListCheckField.length==CountCheckField){
      print('its ok');
      checkField=true;
    }
    checkStatus(checkField);
    setState(() {

    });
  }


  Future<void> checkStatus(bool checkField)async {
    Future.delayed(Duration(milliseconds: 500),(){
      if(checkField==true){
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      }else{
        globalKeyStatusForm_Provider.setKeyFormStateGK(false);
      }
    });

  }


  @override
  void dispose() {

    print('dispose');
    super.dispose();

  }



  List<Widget> ListFieldWidget = [];
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];

  Map<String,List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =  {};
  List<SettingSchemaDetailsModel> listSettingSchemaDetailsModel = [];



  Widget buildFieldSingleChooseDynamics(int index,SettingSchemaDetailsModel settingSchemaDetailsModel, ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel,List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel,bool itsHaveChildren,List<String> listChildren,bool ItsReadOnly){


    return
    InkWell(
              onTap: () async {


                if(ItsReadOnly==true){

                }else{
                  print(settingSchemaDetailsModel.TitleProperty);
                  //SelectListAnyWid
                  List<AnyListModel> listAnyListModel = [];
                  bool itsColor=false;
                  bool itsGrid=false;

                  if(settingSchemaDetailsModel.TitleProperty.toString().trim()=='CarColor'){
                    itsColor=true;
                    itsGrid=true;
                  }

                  lAValuePropertyForAllAppModel.forEach((elementAVAlueProperty) {
                    bool isSelect=false;
                    try{
                      coreMainModelFormData.ListAttributes!.where((elementAttributes) => elementAttributes.AProperty.toString()==aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString()).toList().forEach((elementAttributesSelected) {

                        if(elementAttributesSelected.AValueId.toString()==elementAVAlueProperty.id){
                          isSelect=true;
                        }
                      });
                    }catch(exp){
                      print(exp.toString());
                    }


                    AnyListModel anyListModel  = new AnyListModel.fromMap(AnyListModel.staticToJsonID());
                    anyListModel.ImageInfo     = elementAVAlueProperty.AValueLogo;
                    anyListModel.id            = elementAVAlueProperty.id.toString();
                    anyListModel.Index         = elementAVAlueProperty.Index;
                    anyListModel.NameVal       = elementAVAlueProperty.AValueDescpAr;
                    anyListModel.DiscrptionVal = elementAVAlueProperty.AValueDescp.toString();
                    anyListModel.OtherValue    = elementAVAlueProperty.OtherVal.toString();
                    anyListModel.FilterVal = elementAVAlueProperty.AValueDescpAr.toString() + " " +elementAVAlueProperty.AValueDescp.toString() + " " +elementAVAlueProperty.AVGroup.toString() ;
                    anyListModel.isSelect=isSelect;
                    listAnyListModel.add(anyListModel);


                  });

                  await  displayBottemSheetFromANyWhere(context,
                    aTitlePropertyForAllAppModel.ATitlePropertyValAr.toString(),
                    SingleChoose(
                      itsColor: itsColor,
                      itsGrid: itsGrid,
                      haveImage: true,token: token, ListAnyListModel:listAnyListModel,onselectAnyList: (AnyListModel anyListModelSelect){


                      ///begin remove chlidren اذا كان لديه ابناء نحذف الخيارات اذا كان الاختبار الجديد لا يشبه الاختبار السابق
                      if(itsHaveChildren==true){
                        listChildren.forEach((elementlistChildren) {
                          print('R6');

                          if(coreMainModelFormData.ListAttributes!.where((element) => element.AValueId.toString()==anyListModelSelect.id.toString()).toList().length==0){
                            coreMainModelFormData.ListAttributes!.removeWhere((elementListAttributes) => elementListAttributes.AProperty.toString()==elementlistChildren.toString());
                          }

                          print('R7');
                        });
                      }
                      ///end remove chlidren
                      ///
                      setState(() {
                        print(anyListModelSelect.id);
                        CoreDetailesModel coreDetailesModel = new CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID());
                        coreDetailesModel.Core_id =  coreMainModelFormData.id;
                        coreDetailesModel.AProperty = aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
                        coreDetailesModel.AValueId = anyListModelSelect.id;
                        coreDetailesModel.AValueString = anyListModelSelect.FilterVal;
                        coreMainModelFormData.ListAttributes!.removeWhere((element) => element.AProperty.toString()==aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString());
                        coreMainModelFormData.ListAttributes!.add(coreDetailesModel);
                        generalProvider.setCoreMainModel(coreMainModelFormData);

                        Navigator.pop(context);
                        setState(() { });


                        // showTextField=true;
                      });
                      buildFormFun();


                    },),
                  );
                  print('t1');

                }

              },
              child:
              SingleTitleCustomTextFiled(
                Requered:settingSchemaDetailsModel.RequiredOrOptional.toString()=='Required' ,
                title:   aTitlePropertyForAllAppModel.ATitlePropertyValAr,
                value:
                (coreMainModelFormData.ListAttributes !=null && coreMainModelFormData.ListAttributes!.length > 0 &&  coreMainModelFormData.ListAttributes!.where((element) => element.AProperty.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName ).toList().length>0) ?
                lAValuePropertyForAllAppModel.firstWhere((elementAV) => elementAV.id.toString() == coreMainModelFormData.ListAttributes!.firstWhere((element) => element.AProperty.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName, orElse:()=>CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID())).AValueId.toString()).AValueDescpAr.toString()
                    :
                '',
              )


            );


  }

  Widget buildFieldMultiChooseDynamics(int index,SettingSchemaDetailsModel settingSchemaDetailsModel, ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel ,List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel,bool itsHaveChildren,List<String> listChildren,bool ItsReadOnly){

    Widget FD =
    InkWell(
        onTap: (){

          //SelectListAnyWid
          List<AnyListModel> listAnyListModel = [];


          lAValuePropertyForAllAppModel.forEach((elementAVAlueProperty) {
            bool isSelect=false;
            try{
              coreMainModelFormData.ListAttributes!.where((elementAttributes) => elementAttributes.AProperty.toString()==aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString()).toList().forEach((elementAttributesSelected) {
                if(  elementAttributesSelected.AValueId.toString()==elementAVAlueProperty.id){
                  isSelect=true;
                }
              });
            }catch(exp){
              print(exp.toString());
            }
            AnyListModel anyListModel = new AnyListModel.fromMap(AnyListModel.staticToJsonID());
            anyListModel.ImageInfo = elementAVAlueProperty.AValueLogo;
            anyListModel.id        = elementAVAlueProperty.id.toString();
            anyListModel.Index     = elementAVAlueProperty.Index;
            anyListModel.NameVal   = elementAVAlueProperty.AValueDescpAr;
            anyListModel.DiscrptionVal = elementAVAlueProperty.AValueDescp.toString();
            anyListModel.FilterVal = elementAVAlueProperty.AValueDescpAr.toString() + " " +elementAVAlueProperty.AValueDescp.toString() + " " +elementAVAlueProperty.AVGroup.toString() ;
            anyListModel.isSelect=isSelect;
            listAnyListModel.add(anyListModel);


          });

          displayBottemSheetFromANyWhere(context,
            aTitlePropertyForAllAppModel.ATitlePropertyValAr.toString(),
            MultiChoose( title:  aTitlePropertyForAllAppModel.ATitlePropertyValAr.toString(), haveImage: true,token: token, ListAnyListModel:listAnyListModel,onselectAnyList: (List<AnyListModel> anyListModelSelect){

              // ///begin remove chlidren
              // if(itsHaveChildren==true){
              //   listChildren.forEach((elementlistChildren) {
              //     print('R6');
              //     coreMainModelFormData.ListAttributes!.removeWhere((elementListAttributes) => elementListAttributes.AProperty.toString()==elementlistChildren.toString());
              //     print('R7');
              //   });
              // }
              // ///end remove chlidren

              ///reset value
              setState(() {

                coreMainModelFormData.ListAttributes!.removeWhere((element) => element.AProperty.toString().trim()==aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString().trim());
                anyListModelSelect.forEach((elementAnyListModelSelect) {
                  // if(elementAnyListModelSelect.isSelect==false){
                  //   CoreDetailesModel coreDetailesModel = new CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID());
                  //   coreDetailesModel.Core_id =  coreMainModelFromData.id;
                  //   coreDetailesModel.AProperty = aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
                  //   coreDetailesModel.AValueId = elementAnyListModelSelect.id;
                  //   coreDetailesModel.AValueString = elementAnyListModelSelect.FilterVal;
                  //   //storeModelFromData.ListAttributes!.removeWhere((element) => element.AProperty.toString()==aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString() &&  element.AValueId == elementAnyListModelSelect.id);
                  //   storeModelFromData.ListAttributes!.removeWhere((element) => element.AProperty.toString()==coreDetailesModel.AProperty.toString() &&  element.AValueId == coreDetailesModel.AValueId);
                  //
                  // }else{
                  CoreDetailesModel coreDetailesModel = new CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID());
                  coreDetailesModel.Core_id =  coreMainModelFormData.id;
                  coreDetailesModel.AProperty = aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
                  coreDetailesModel.AValueId = elementAnyListModelSelect.id;
                  coreDetailesModel.AValueString = elementAnyListModelSelect.FilterVal;
                    coreMainModelFormData.ListAttributes!.add(coreDetailesModel);
                  // }
                });



                generalProvider.setCoreMainModel(coreMainModelFormData);
                Navigator.pop(context);


                // showTextField=true;
              });
              buildFormFun();
              ///end reset


            },),
            false
          );
        },
        child:
        MultiTitleCustomTextFiled(
            Requered:settingSchemaDetailsModel.RequiredOrOptional.toString()=='Required' ,
          lAValuePropertyForAllAppModel :lAValuePropertyForAllAppModel,

          title:aTitlePropertyForAllAppModel.ATitlePropertyValAr,
          value:
          (coreMainModelFormData.ListAttributes !=null && coreMainModelFormData.ListAttributes!.length > 0 &&  coreMainModelFormData.ListAttributes!.where((element) => element.AProperty.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName ).toList().length>0) ?
              coreMainModelFormData.ListAttributes!.where((element) => element.AProperty.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName ).toList()
              :
              []
        )
      /*
       Directionality(textDirection: TextDirection.rtl, child: SizedBox(height: 40,
               child: ListView.builder(shrinkWrap: false,scrollDirection: Axis.horizontal,padding: const EdgeInsets.only(top: 15),itemCount: LocListAnyListModel.where((element) => element.isSelect==true).toList().length,itemBuilder: (context, index) {
                 return InkWell(
                   onTap: (){
                     setState(() {

                       LocListAnyListModel[index].isSelect=false;

                     });
                   },
                   child: Container(

                     padding: const EdgeInsets.symmetric(horizontal: 4),
                     height: 30,
                     alignment: Alignment.center,
                     decoration: BoxDecoration(
                         color: Colors.black,
                         borderRadius: BorderRadius.circular(8)
                     ),
                     margin: const EdgeInsets.symmetric(horizontal: 8),
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       crossAxisAlignment: CrossAxisAlignment.center,
                       children:   [

                         Text('${LocListAnyListModel[index].NameVal}' ,style: const TextStyle(
                             color: Colors.white,fontSize: 12,
                             fontWeight: FontWeight.bold
                         ),),
                         const SizedBox(width: 5,),
                         GestureDetector(

                           child:  const Padding(padding: EdgeInsets.only(top: 2,left: 5),child: Icon(Icons.clear,color: Colors.white,size: 15,),),
                         ),
                       ],
                     ),
                   ),
                 );
               },),),),
       */
    );

    return FD;
  }

  @override
  Widget build(BuildContext context) {
    return   SingleChildScrollView(
      child: Column(
        children:
        ListFieldWidget

      ),
    );
  }
}


class SingleTitleCustomTextFiled extends StatelessWidget {
  final bool Requered;
  final String? value;
  final String? title;

  const SingleTitleCustomTextFiled({Key? key, this.title, this.value, required this.Requered})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),

        Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
              border:
              Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child:
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 10,top: 4),
                alignment: Alignment.centerRight,
                width: double.infinity,
                child:
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    (Requered)
                        ? Row(
                                              children: [
                                                if(this.value==null || this.value!.isEmpty)
                                                  Container(
                                                    margin: const EdgeInsets.only(left: 10),
                                                    child: Text(" هذا الحقل ضروري ",
                                                        textDirection: TextDirection.rtl,
                                                        style: TextStyle(
                                                            fontSize: 12, color: ColorsConstant.appRed)),
                                                  ),
                                                (this.value==null || this.value!.isEmpty)?
                                                Icon(Icons.info,size: 16,color: Colors.redAccent,)
                                                    :
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                  child: Icon(Icons.download_done_sharp,size: 16,color: Colors.green,),
                                                )
                        // Container(
                        //   margin: const EdgeInsets.only(left: 10),
                        //   child: Text(" هذا الحقل ضروري ",
                        //       textDirection: TextDirection.rtl,
                        //       style: TextStyle(
                        //           fontSize: 12, color: ColorsConstant.appRed)),
                        // ),
                        // Icon(Icons.info,size: 16,color: Colors.redAccent,)
                                              ],
                                            )
                        : const SizedBox(),

                    Text(
                      title!,
                      style: const TextStyle(color: Colors.black,  fontWeight: FontWeight.w600,
                          fontSize: 14),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 5),
                alignment: Alignment.centerRight,
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Text(value.toString(),
                      style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                          fontSize: 16)),
                ),
              )
            ],
          )

        ),

      ],
    );
  }
}

class MultiTitleCustomTextFiled extends StatelessWidget {

  final bool Requered;
  final List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel;
  final List<CoreDetailesModel>? value;
  final String? title;

  const MultiTitleCustomTextFiled({Key? key, this.title, this.value, required this.Requered, required this.lAValuePropertyForAllAppModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),

        Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
              border:
              Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child:
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 10,top: 4),
                alignment: Alignment.centerRight,
                width: double.infinity,
                child:
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    (Requered)
                        ? Row(
                      children: [
                        if(this.value!.length==0)
                          Container(
                            margin: const EdgeInsets.only(left: 10),
                            child: Text(" هذا الحقل ضروري ",
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                    fontSize: 12, color: ColorsConstant.appRed)),
                          ),
                        this.value!.length==0?
                        Icon(Icons.info,size: 16,color: Colors.redAccent,)
                            :
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Icon(Icons.download_done_sharp,size: 16,color: Colors.green,),
                        )
                        // Container(
                        //   margin: const EdgeInsets.only(left: 10),
                        //   child: Text(" هذا الحقل ضروري ",
                        //       textDirection: TextDirection.rtl,
                        //       style: TextStyle(
                        //           fontSize: 12, color: ColorsConstant.appRed)),
                        // ),
                        // Icon(Icons.info,size: 16,color: Colors.redAccent,)
                      ],
                    )
                        : const SizedBox(),

                    Text(
                      title!,
                      style: const TextStyle(color: Colors.black,  fontWeight: FontWeight.w600,
                          fontSize: 14),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.only(right: 10),
                alignment: Alignment.centerRight,
                width: double.infinity,
                child:  Directionality(textDirection: TextDirection.rtl, child:
                SizedBox(height: 40,
                  child:
                  ListView.builder(shrinkWrap: false,scrollDirection: Axis.horizontal,padding: const EdgeInsets.only(top: 15),itemCount: value!.length,itemBuilder: (context, index) {
                    return Container(

                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      margin: const EdgeInsets.symmetric(horizontal:4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children:   [
                          const SizedBox(width: 5,),
                          Text('${lAValuePropertyForAllAppModel.firstWhere((elementAV) => elementAV.id.toString() == value![index].AValueId.toString()).AValueDescpAr.toString()}' ,style: const TextStyle(
                              color: Colors.white,fontSize: 12,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(width: 5,),
                        ],
                      ),
                    );
                  },),),
                ),
              )
            ],
          )

        ),
        (Requered)
            ? Row(
          children: [
            Container(
              margin: const EdgeInsets.only(left: 10),
              child: Text(" هذا الحقل ضروري ",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 14, color: ColorsConstant.appRed)),
            ),
            SvgPicture.asset(ImageLinksConstant.wrongIcon),
          ],
        )
            : const SizedBox(),
      ],
    );
  }
}



