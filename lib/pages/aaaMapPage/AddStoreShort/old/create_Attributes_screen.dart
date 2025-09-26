import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/model/generateMOd/AnyListModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/CoreDetailesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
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
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';

class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}

class create_Attributes_screen extends StatefulWidget {
  const create_Attributes_screen({super.key});

  @override
  State<create_Attributes_screen> createState() =>
      _create_Attributes_screenState();
}

class _create_Attributes_screenState extends State<create_Attributes_screen> {
  final TextEditingController _DepartmentSelected = TextEditingController();
  final TextEditingController _CoreTitle = TextEditingController();

  List<SettingDepartmentModel> ListDepartment = [];
  // List<SettingCategoriesModel> ListCategories =[];

  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModelFromData;
  late SettingSchemaModel
      settingSchemaModel; // = SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());

  late GCoreMainProvider gCoreMainProvider;
  int ind = 0;
  int AddEditMode = 0;
  String token = '';

  @override
  void initState() {
    super.initState();
    print('.initState()');
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    storeModelFromData =
        StoresModel.fromMap(generalProvider.storesModel.toJsonID());

    AddEditMode = generalProvider.viewCoreMainModelAddEdit;
    storeModelFromData.AddEditMode = AddEditMode;

    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider =
        Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    ListDepartment =
        gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);

    ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel
        .toList(); //.where((test)=>test.Department.toString()!=storeModelFromData.ListDepartmentActive![0].Department.toString()).toList();

    SettingDepartmentModel settingDepartmentModel = ListDepartment.firstWhere(
        (test) =>
            test.Department.toString().trim() ==
            storeModelFromData.ListDepartmentActive![0].Department.toString(),
        orElse: () => new SettingDepartmentModel.fromMap(
            SettingDepartmentModel.staticToJsonID()));
    _DepartmentSelected.text = settingDepartmentModel.DepartmentAr.toString();

    settingSchemaModel =
        gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
            (element) => (element.DepartmentId ==
                    storeModelFromData.ListDepartmentActive![0].Department
                        .toString() &&
                element.SchemaStatus == 'Ready'),
            orElse: () => SettingSchemaModel.fromMap(
                SettingSchemaModel.staticToJsonID()));
    lATitlePropertyForAllAppModel =
        gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
    mapListAValuePropertyForAll =
        gSpecialLocalDataProvider.mapListAValuePropertyForAll;

    if (AddEditMode > 1) {
      buildFormFun(0);
    } else {
      buildFormFun(0);
    }
    if (AddEditMode == 2) {
      statusButtonColor = 2;
    }
  }

  void buildFormFun([int secondbuild = 1]) {
    int indexSD = 0;
    ListFieldWidget = [];
    //ListFieldWidget.add(SizedBox(height: 45,child:InkWell(child: Text('Re-build'),onTap: (){ buildFormFun();},) ,));

    settingSchemaModel.SchemaDetails!.forEach((elementSD) {
      SettingSchemaDetailsModel settingSchemaDetailsModel =
          SettingSchemaDetailsModel.fromMap(elementSD.toJsonID());
      settingSchemaDetailsModel.SingleOrMultiOrLock = 'Multi';
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel =
          lATitlePropertyForAllAppModel.firstWhere((elementProperty) =>
              elementProperty.ATitlePropertyDeclareName.toString() ==
              settingSchemaDetailsModel.TitleProperty.toString());

      //اولاً ناخذ قيمة كل خاصية مع التحقق من السنين
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];
      try {
        if (aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString()
                .trim() ==
            'YearMake') {
          //print('in  YearModel');
          for (int i = DateTime.now().year + 1; i > 1900; i--) {
            AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
                new AValuePropertyForAllAppModel.fromMap(
                    AValuePropertyForAllAppModel.staticToJsonID());
            aValuePropertyForAllAppModel.id = i.toString();
            aValuePropertyForAllAppModel.Index = i;
            aValuePropertyForAllAppModel.AValueDescp = i.toString();
            aValuePropertyForAllAppModel.AValueDescpAr = i.toString();
            aValuePropertyForAllAppModel.AValueDescpKr = i.toString();
            aValuePropertyForAllAppModel.AValueDescpFT = i.toString();
            lAValuePropertyForAllAppModel.add(aValuePropertyForAllAppModel);
          }
          //print(lAValuePropertyForAllAppModel.length);
        } else {
          mapListAValuePropertyForAll.keys.forEach((elementKey) {
            if (elementKey.toString().compareTo(aTitlePropertyForAllAppModel
                    .ATitlePropertyDeclareName.toString()) ==
                0) {
              //print(aTitlePropertyForAllAppModel.ATitlePropertyDeclareName);
              lAValuePropertyForAllAppModel =
                  mapListAValuePropertyForAll[elementKey] != null
                      ? mapListAValuePropertyForAll[elementKey]!.toList()
                      : [];
              //print(lAValuePropertyForAllAppModel.length);
            }
          });
        }

        /// second check if have parent التحقق اذا كان لديه صفة اب لاخذ قيم الابناء الصفة التي ترتبط بالاب مثل براند الشركة اب لطراز السيارة
        // التحقق من وجب كاستينك للقائمة اذا كان هناك اب
        // قائمة تتاثر بقائمة
        if (aTitlePropertyForAllAppModel.ATitlePropertyParent!.length > 0) {
          //التحقق من وجود اباء
          print('عنوان صفة الابن');
          print(aTitlePropertyForAllAppModel.ATitlePropertyValAr);

          aTitlePropertyForAllAppModel.ATitlePropertyParent!
              .forEach((elementPropertyParent) {
            //الوصول الى الاباء
            ATitlePropertyForAllAppModel
                aTitlePropertyForAllAppModelParentProperty =
                ATitlePropertyForAllAppModel.fromMap(
                    elementPropertyParent); //استخراج الاب
            settingSchemaModel.SchemaDetails!.forEach((elementSDcheck) {
              //الرجوع على السكيما والمقاطعة مع معلومات الاب
              SettingSchemaDetailsModel
                  settingSchemaDetailsModelForCheckParent = elementSDcheck;

              ATitlePropertyForAllAppModel
                  aTitlePropertyForAllAppModelParentForCheck =
                  lATitlePropertyForAllAppModel.firstWhere(
                      (elementPropertyForCheckParent) =>
                          elementPropertyForCheckParent
                              .ATitlePropertyDeclareName.toString() ==
                          settingSchemaDetailsModelForCheckParent.TitleProperty
                              .toString());

              if (aTitlePropertyForAllAppModelParentProperty
                          .ATitlePropertyDeclareName.toString()
                      .trim() ==
                  aTitlePropertyForAllAppModelParentForCheck
                          .ATitlePropertyDeclareName.toString()
                      .trim()) {
                print('عنوان صفة الاب');
                print(aTitlePropertyForAllAppModelParentProperty
                    .ATitlePropertyValAr);
                // هنا اخذ قيمة الاب من العنصر الكلي مثلاً اخذ تيويتا من مواصفات المتجر والفلتره من سبلينك واخذ فقط من يشابهها
                //ساقوم بتحويل مقارنة واحدة الى عدة مقارنات
                //يالله
                /*
                CoreDetailesModel CoreDetailesModelSelectFromParent = new CoreDetailesModel.fromMap( storeModelFromData.ListAttributes!.firstWhere((elementListAttributes) => elementListAttributes.AProperty == aTitlePropertyForAllAppModelParentProperty.ATitlePropertyDeclareName.toString(),orElse: ()=> CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID())).toJsonID());
                print('length h4 ' + CoreDetailesModelSelectFromParent.AValueString.toString() );
                List<SubLinkModel> lSubLinkModelForPreperty = gSpecialLocalDataProvider.LSubLinkModel.where((elementSL) => elementSL.IdParentMasterProperty.toString() == aTitlePropertyForAllAppModelParentProperty.id && elementSL.IdParentSubProperty.toString() == aTitlePropertyForAllAppModel.id && elementSL.IdMainValue.toString() == CoreDetailesModelSelectFromParent.AValueId.toString() ).toList();
                print('length h3 ' + lSubLinkModelForPreperty.length.toString());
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
                 */

                // اخذ كل قيم الماركات من مواصفات المتجر
                // يعني مثلاً تيوتا هونداي كيا الخ
                List<CoreDetailesModel> lCoreDetailesModelSelectFromParent =
                    storeModelFromData.ListAttributes!
                        .where((elementListAttributes) =>
                            elementListAttributes.AProperty ==
                            aTitlePropertyForAllAppModelParentProperty
                                .ATitlePropertyDeclareName.toString())
                        .toList();

                if (lCoreDetailesModelSelectFromParent.length > 0) {
                  lAValuePropertyForAllAppModel = [];
                  lCoreDetailesModelSelectFromParent.forEach((action) {
                    CoreDetailesModel CoreDetailesModelSelectFromParent =
                        new CoreDetailesModel.fromMap(action.toJsonID());
                    print('قيمة صفة الاب' +
                        CoreDetailesModelSelectFromParent.AValueString
                            .toString());
                    List<SubLinkModel> lSubLinkModelForPreperty =
                        gSpecialLocalDataProvider.LSubLinkModel.where(
                            (elementSL) =>
                                elementSL.IdParentMasterProperty.toString() ==
                                    aTitlePropertyForAllAppModelParentProperty
                                        .id &&
                                elementSL.IdParentSubProperty.toString() ==
                                    aTitlePropertyForAllAppModel.id &&
                                elementSL.IdMainValue.toString() ==
                                    CoreDetailesModelSelectFromParent.AValueId
                                        .toString()).toList();
                    print('عدد الابناء المرتبطين به' +
                        lSubLinkModelForPreperty.length.toString());
                    if (lSubLinkModelForPreperty.length > 0) {
                      List<AValuePropertyForAllAppModel>
                          lAValuePropertyForAllAppModeltmp =
                          mapListAValuePropertyForAll[
                                  aTitlePropertyForAllAppModel
                                          .ATitlePropertyDeclareName.toString()
                                      .trim()]!
                              .toList();
                      print('h 5 ${lAValuePropertyForAllAppModeltmp.length}');
                      print('قيم الابناء');
                      lSubLinkModelForPreperty.forEach((elementSLFromParent) {
                        print(elementSLFromParent.SubValue.toString());
                        if (elementSLFromParent.IdParentMasterProperty ==
                            aTitlePropertyForAllAppModelParentProperty.id) {
                          AValuePropertyForAllAppModel
                              aValuePropertyForAllAppModelTmp =
                              lAValuePropertyForAllAppModeltmp.firstWhere(
                                  (elementSf) =>
                                      elementSf.id ==
                                      elementSLFromParent.IdSubValue,
                                  orElse: () =>
                                      AValuePropertyForAllAppModel.fromMap(
                                          AValuePropertyForAllAppModel
                                              .staticToJsonID()));
                          // print('h 6 ${aValuePropertyForAllAppModelTmp.AValueDescpAr}');
                          lAValuePropertyForAllAppModel
                              .add(aValuePropertyForAllAppModelTmp);
                        }
                      });
                      // if(){
                      //
                      // }
                      //lAValuePropertyForAllAppModel
                    }
                  });

                  //10 / 1 شغل واحد عشرة محاولة اضافة الابناء عند اختيار الاب
                  if (lAValuePropertyForAllAppModel.length > 0) {
                    print('يالله');
                    storeModelFromData.ListAttributes!.removeWhere((element) =>
                        element.AProperty.toString().trim() ==
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                                .toString()
                            .trim());
                    lAValuePropertyForAllAppModel
                        .forEach((AValueResetChildrenOfParen) {
                      print('يالله');
                      AValuePropertyForAllAppModel aValueResetChildrenOfParen =
                          new AValuePropertyForAllAppModel.fromMap(
                              AValueResetChildrenOfParen.toJsonID());
                      CoreDetailesModel coreDetailesModel =
                          new CoreDetailesModel.fromMap(
                              CoreDetailesModel.staticToJsonID());
                      coreDetailesModel.Core_id = storeModelFromData.id;
                      coreDetailesModel.AProperty = aTitlePropertyForAllAppModel
                          .ATitlePropertyDeclareName;
                      coreDetailesModel.AValueId =
                          aValueResetChildrenOfParen.id.toString();
                      coreDetailesModel
                          .AValueString = aValueResetChildrenOfParen.AValueDescp
                              .toString() +
                          aValueResetChildrenOfParen.AValueDescpAr.toString() +
                          aValueResetChildrenOfParen.AValueDescpKr.toString();
                      storeModelFromData.ListAttributes!.add(coreDetailesModel);
                    });
                  }
                  //نهاية شغل 1 /10
                  //done والحمد الله
                } else {
                  lAValuePropertyForAllAppModel =
                      []; //لم يتم اختيار قيمة للاب يعني مثلاٍ لم نختر تيوتا بالماركات فلا تظهر طرازات
                  storeModelFromData.ListAttributes!.removeWhere((element) =>
                      element.AProperty.toString().trim() ==
                      aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                              .toString()
                          .trim());
                }
              }
            });
          });
        }
        //
      } catch (exp) {
        print('not have value');
      }

      ///third التحقق من الصفة لديها ابناء صفات مرتبطة كي ننقل متغير مضاء ان لديه ابناء مع اسماء صفات الابناء للنتعامل معها لاحقاً
      bool itsHaveChildren = false;
      List<String> listChildren = [];
      //new work 1/10
      // كنت مخليها للبحث عن اباء الابناء ولم اجد لها فائدة بتاريخ ١ سمبتمر الشهر التاسع ٢٠٢٤
      // try{
      //   settingSchemaModel.SchemaDetails!.forEach((elementSDcheck) {
      //     SettingSchemaDetailsModel settingSchemaDetailsModelForCheckParent = elementSDcheck;
      //
      //     ATitlePropertyForAllAppModel aTitlePropertyForAllAppModelchildrenForCheck = lATitlePropertyForAllAppModel.firstWhere((elementPropertyForCheckParent) => elementPropertyForCheckParent.ATitlePropertyDeclareName.toString() == settingSchemaDetailsModelForCheckParent.TitleProperty.toString()   );
      //
      //     if(aTitlePropertyForAllAppModelchildrenForCheck.ATitlePropertyParent!.length>0){
      //       print('are there father have children ${aTitlePropertyForAllAppModelchildrenForCheck.ATitleProperty}');
      //       aTitlePropertyForAllAppModelchildrenForCheck.ATitlePropertyParent!.forEach((elementPropertyParent) { //الوصول الى الاباء
      //
      //         ATitlePropertyForAllAppModel aTitlePropertyForAllAppModelParentProperty = ATitlePropertyForAllAppModel.fromMap(elementPropertyParent);
      //
      //         if(aTitlePropertyForAllAppModelParentProperty.ATitlePropertyDeclareName.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString()){
      //           //if()
      //
      //           itsHaveChildren = true;
      //           listChildren.add(aTitlePropertyForAllAppModelchildrenForCheck.ATitlePropertyDeclareName.toString());
      //           /// send name chlidren property سننقل اسماء الابناء لكي يحذف قيمتهن عند كل اختيار جديد وفق عملية خاصة
      //
      //         }
      //       });
      //     }
      //
      //   });
      // }catch(exp){
      //   print('error 2'+ exp.toString());
      // }

      //end new work 1/10
      print(elementSD.TitleProperty.toString() + 'Multi');
      if (settingSchemaDetailsModel.SingleOrMultiOrLock == 'Single') {
        bool itsHaveParent = false;

        if (aTitlePropertyForAllAppModel.ATitlePropertyParent != null) {
          itsHaveParent = true;
        }
        ListFieldWidget.add(buildFieldSingleChooseDynamics(
            indexSD,
            settingSchemaDetailsModel,
            aTitlePropertyForAllAppModel,
            lAValuePropertyForAllAppModel,
            itsHaveChildren,
            listChildren,
            false));
      } else if (settingSchemaDetailsModel.SingleOrMultiOrLock == 'Lock') {
        bool itsHaveParent = false;

        if (aTitlePropertyForAllAppModel.ATitlePropertyParent != null) {
          itsHaveParent = true;
        }

        /// set value if lock
        if (secondbuild == 0) {
          AValuePropertyForAllAppModel aValuePropertyForAllAppModelIfLock =
              lAValuePropertyForAllAppModel.firstWhere(
                  (elementValueIfLock) =>
                      elementValueIfLock.id.toString() ==
                      settingSchemaDetailsModel.SelectedValueIfLock.toString(),
                  orElse: () => AValuePropertyForAllAppModel.fromMap(
                      AValuePropertyForAllAppModel.staticToJsonID()));
          print(
              'set if lock = ${aValuePropertyForAllAppModelIfLock.AValueDescpAr}');
          CoreDetailesModel coreDetailesModel =
              new CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID());
          coreDetailesModel.Core_id = storeModelFromData.id;
          coreDetailesModel.AProperty =
              aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
          coreDetailesModel.AValueId =
              aValuePropertyForAllAppModelIfLock.id.toString();
          coreDetailesModel.AValueString =
              aValuePropertyForAllAppModelIfLock.AValueDescp.toString() +
                  aValuePropertyForAllAppModelIfLock.AValueDescpAr.toString() +
                  aValuePropertyForAllAppModelIfLock.AValueDescpKr.toString();
          storeModelFromData.ListAttributes!.removeWhere((element) =>
              element.AProperty.toString() ==
              aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                  .toString());
          storeModelFromData.ListAttributes!.add(coreDetailesModel);
          // generalProvider.setStoresModel(storeModelFromData);
        }

        ListFieldWidget.add(buildFieldSingleChooseDynamics(
            indexSD,
            settingSchemaDetailsModel,
            aTitlePropertyForAllAppModel,
            lAValuePropertyForAllAppModel,
            itsHaveChildren,
            listChildren,
            true));
      } else if (settingSchemaDetailsModel.SingleOrMultiOrLock == 'Multi') {
        bool itsHaveParent = false;

        if (aTitlePropertyForAllAppModel.ATitlePropertyParent != null) {
          itsHaveParent = true;
        }
        ListFieldWidget.add(buildFieldMultiChooseDynamics(
            indexSD,
            settingSchemaDetailsModel,
            aTitlePropertyForAllAppModel,
            lAValuePropertyForAllAppModel,
            itsHaveChildren,
            listChildren,
            false));
      }

      indexSD++;
    });

    if (secondbuild > 0) {
      setStatusElement(checkStatusElement());
    }

    setState(() {});
  }

  List<Widget> ListFieldWidget = [];
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];

  Map<String, List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =
      {};
  List<SettingSchemaDetailsModel> listSettingSchemaDetailsModel = [];

  Widget buildFieldSingleChooseDynamics(
      int index,
      SettingSchemaDetailsModel settingSchemaDetailsModel,
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel,
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel,
      bool itsHaveChildren,
      List<String> listChildren,
      bool ItsReadOnly) {
    return InkWell(
        onTap: () async {
          if (ItsReadOnly == true) {
          } else {
            print(settingSchemaDetailsModel.TitleProperty);
            //SelectListAnyWid
            List<AnyListModel> listAnyListModel = [];
            bool itsColor = false;
            bool itsGrid = false;

            if (settingSchemaDetailsModel.TitleProperty.toString().trim() ==
                'CarColor') {
              itsColor = true;
              itsGrid = true;
            }

            lAValuePropertyForAllAppModel.forEach((elementAVAlueProperty) {
              bool isSelect = false;
              try {
                storeModelFromData.ListAttributes!
                    .where((elementAttributes) =>
                        elementAttributes.AProperty.toString() ==
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                            .toString())
                    .toList()
                    .forEach((elementAttributesSelected) {
                  if (elementAttributesSelected.AValueId.toString() ==
                      elementAVAlueProperty.id) {
                    isSelect = true;
                  }
                });
              } catch (exp) {
                print(exp.toString());
              }

              AnyListModel anyListModel =
                  new AnyListModel.fromMap(AnyListModel.staticToJsonID());
              anyListModel.ImageInfo = elementAVAlueProperty.AValueLogo;
              anyListModel.id = elementAVAlueProperty.id.toString();
              anyListModel.Index = elementAVAlueProperty.Index;
              anyListModel.NameVal = elementAVAlueProperty.AValueDescpAr;
              anyListModel.DiscrptionVal =
                  elementAVAlueProperty.AValueDescp.toString();
              anyListModel.OtherValue =
                  elementAVAlueProperty.OtherVal.toString();
              anyListModel.FilterVal =
                  elementAVAlueProperty.AValueDescpAr.toString() +
                      " " +
                      elementAVAlueProperty.AValueDescp.toString() +
                      " " +
                      elementAVAlueProperty.AVGroup.toString();
              anyListModel.isSelect = isSelect;
              listAnyListModel.add(anyListModel);
            });

            await displayBottemSheetFromANyWhere(
              context,
              aTitlePropertyForAllAppModel.ATitlePropertyValAr.toString(),
              SingleChoose(
                itsColor: itsColor,
                itsGrid: itsGrid,
                haveImage: true,
                token: token,
                ListAnyListModel: listAnyListModel,
                onselectAnyList: (AnyListModel anyListModelSelect) {
                  ///begin remove chlidren اذا كان لديه ابناء نحذف الخيارات اذا كان الاختبار الجديد لا يشبه الاختبار السابق
                  if (itsHaveChildren == true) {
                    listChildren.forEach((elementlistChildren) {
                      print('R6');

                      if (storeModelFromData.ListAttributes!
                              .where((element) =>
                                  element.AValueId.toString() ==
                                  anyListModelSelect.id.toString())
                              .toList()
                              .length ==
                          0) {
                        storeModelFromData.ListAttributes!.removeWhere(
                            (elementListAttributes) =>
                                elementListAttributes.AProperty.toString() ==
                                elementlistChildren.toString());
                      }

                      print('R7');
                    });
                  }

                  ///end remove chlidren
                  ///
                  setState(() {
                    print(anyListModelSelect.id);
                    CoreDetailesModel coreDetailesModel =
                        new CoreDetailesModel.fromMap(
                            CoreDetailesModel.staticToJsonID());
                    coreDetailesModel.Core_id = storeModelFromData.id;
                    coreDetailesModel.AProperty =
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
                    coreDetailesModel.AValueId = anyListModelSelect.id;
                    coreDetailesModel.AValueString =
                        anyListModelSelect.FilterVal;
                    storeModelFromData.ListAttributes!.removeWhere((element) =>
                        element.AProperty.toString() ==
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                            .toString());
                    storeModelFromData.ListAttributes!.add(coreDetailesModel);
                    generalProvider.setStoresModel(storeModelFromData);

                    Navigator.pop(context);
                    setState(() {});

                    // showTextField=true;
                  });
                  buildFormFun();
                },
              ),
            );
            print('t1');
          }
        },
        child: SingleTitleCustomTextFiled(
          Requered: settingSchemaDetailsModel.RequiredOrOptional.toString() ==
              'Required',
          title: aTitlePropertyForAllAppModel.ATitlePropertyValAr,
          value: (storeModelFromData.ListAttributes != null &&
                  storeModelFromData.ListAttributes!.length > 0 &&
                  storeModelFromData.ListAttributes!
                          .where((element) =>
                              element.AProperty.toString() ==
                              aTitlePropertyForAllAppModel
                                  .ATitlePropertyDeclareName)
                          .toList()
                          .length >
                      0)
              ? lAValuePropertyForAllAppModel
                  .firstWhere((elementAV) =>
                      elementAV.id.toString() ==
                      storeModelFromData.ListAttributes!
                          .firstWhere(
                              (element) =>
                                  element.AProperty.toString() ==
                                  aTitlePropertyForAllAppModel
                                      .ATitlePropertyDeclareName,
                              orElse: () => CoreDetailesModel.fromMap(
                                  CoreDetailesModel.staticToJsonID()))
                          .AValueId
                          .toString())
                  .AValueDescpAr
                  .toString()
              : '',
        ));
  }

  Widget buildFieldMultiChooseDynamics(
      int index,
      SettingSchemaDetailsModel settingSchemaDetailsModel,
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel,
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel,
      bool itsHaveChildren,
      List<String> listChildren,
      bool ItsReadOnly) {
    Widget FD = InkWell(
        onTap: () {
          // //SelectListAnyWid
          List<AnyListModel> listAnyListModel = [];
          //
          //
          lAValuePropertyForAllAppModel.forEach((elementAVAlueProperty) {
            bool isSelect = false;
            try {
              storeModelFromData.ListAttributes!
                  .where((elementAttributes) =>
                      elementAttributes.AProperty.toString() ==
                      aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                          .toString())
                  .toList()
                  .forEach((elementAttributesSelected) {
                if (elementAttributesSelected.AValueId.toString() ==
                    elementAVAlueProperty.id) {
                  isSelect = true;
                }
              });
            } catch (exp) {
              print(exp.toString());
            }
            AnyListModel anyListModel =
                new AnyListModel.fromMap(AnyListModel.staticToJsonID());
            anyListModel.ImageInfo = elementAVAlueProperty.AValueLogo;
            anyListModel.id = elementAVAlueProperty.id.toString();
            anyListModel.Index = elementAVAlueProperty.Index;
            anyListModel.NameVal = elementAVAlueProperty.AValueDescpAr;
            anyListModel.DiscrptionVal =
                elementAVAlueProperty.AValueDescp.toString();
            anyListModel.FilterVal =
                elementAVAlueProperty.AValueDescpAr.toString() +
                    " " +
                    elementAVAlueProperty.AValueDescp.toString() +
                    " " +
                    elementAVAlueProperty.AVGroup.toString();
            anyListModel.isSelect = isSelect;
            listAnyListModel.add(anyListModel);
          });
          //
          displayBottemSheetFromANyWhere(
              context,
              aTitlePropertyForAllAppModel.ATitlePropertyValAr.toString(),
              MultiChoose(
                title:
                    aTitlePropertyForAllAppModel.ATitlePropertyValAr.toString(),
                haveImage: true,
                token: token,
                ListAnyListModel: listAnyListModel,
                onselectAnyList: (List<AnyListModel> anyListModelSelect) {
                  // ///begin remove chlidren
                  // if(itsHaveChildren==true){
                  //   listChildren.forEach((elementlistChildren) {
                  //     print('R6');
                  //     storeModelFromData.ListAttributes!.removeWhere((elementListAttributes) => elementListAttributes.AProperty.toString()==elementlistChildren.toString());
                  //     print('R7');
                  //   });
                  // }
                  // ///end remove chlidren

                  ///reset value
                  setState(() {
                    storeModelFromData.ListAttributes!.removeWhere((element) =>
                        element.AProperty.toString().trim() ==
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                                .toString()
                            .trim());
                    anyListModelSelect.forEach((elementAnyListModelSelect) {
                      // if(elementAnyListModelSelect.isSelect==false){
                      //   CoreDetailesModel coreDetailesModel = new CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID());
                      //   coreDetailesModel.Core_id =  storeModelFromData.id;
                      //   coreDetailesModel.AProperty = aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
                      //   coreDetailesModel.AValueId = elementAnyListModelSelect.id;
                      //   coreDetailesModel.AValueString = elementAnyListModelSelect.FilterVal;
                      //   //storeModelFromData.ListAttributes!.removeWhere((element) => element.AProperty.toString()==aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString() &&  element.AValueId == elementAnyListModelSelect.id);
                      //   storeModelFromData.ListAttributes!.removeWhere((element) => element.AProperty.toString()==coreDetailesModel.AProperty.toString() &&  element.AValueId == coreDetailesModel.AValueId);
                      //
                      // }else{
                      CoreDetailesModel coreDetailesModel =
                          new CoreDetailesModel.fromMap(
                              CoreDetailesModel.staticToJsonID());
                      coreDetailesModel.Core_id = storeModelFromData.id;
                      coreDetailesModel.AProperty = aTitlePropertyForAllAppModel
                          .ATitlePropertyDeclareName;
                      coreDetailesModel.AValueId = elementAnyListModelSelect.id;
                      coreDetailesModel.AValueString =
                          elementAnyListModelSelect.FilterVal;

                      storeModelFromData.ListAttributes!.add(coreDetailesModel);
                      // }
                    });

                    generalProvider.setStoresModel(storeModelFromData);
                    Navigator.pop(context);

                    // showTextField=true;
                  });
                  buildFormFun();

                  ///end reset
                },
              ),
              false);
        },
        child: MultiTitleCustomTextFiled(
            Requered: settingSchemaDetailsModel.RequiredOrOptional.toString() ==
                'Required',
            lAValuePropertyForAllAppModel: lAValuePropertyForAllAppModel,
            title: aTitlePropertyForAllAppModel.ATitlePropertyValAr,
            value:
                // lAValuePropertyForAllAppModel.length>0?

                (storeModelFromData.ListAttributes != null &&
                        storeModelFromData.ListAttributes!.length > 0 &&
                        storeModelFromData.ListAttributes!
                                .where((element) =>
                                    element.AProperty.toString() ==
                                    aTitlePropertyForAllAppModel
                                        .ATitlePropertyDeclareName)
                                .toList()
                                .length >
                            0)
                    ? storeModelFromData.ListAttributes!
                        .where((element) =>
                            element.AProperty.toString() ==
                            aTitlePropertyForAllAppModel
                                .ATitlePropertyDeclareName)
                        .toList()
                    : []
            // :
            // []
            ));

    return FD;
  }

  /*
  storeModelFromData




globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
   */
  Future<void> checkStatus() async {
    Future.delayed(Duration(milliseconds: 500), () {
      // globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      if (
          // _CategoriesSelected.text.isNotEmpty &&
          storeModelFromData.ListAttributes!.length > 0) {
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      } else {
        globalKeyStatusForm_Provider.setKeyFormStateGK(false);
      }
      // globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
    });
  }

  bool checkStatusElement() {
    /// Form Validation التحقق من القيم المختاره تتطابق مع المطلوب ، عدا ذلك لامكن الانتقال
    List<bool> ListCheckField = [];
    int CountCheckField = 0;
    bool checkField = false;
    settingSchemaModel.SchemaDetails!.forEach((elementSD) {
      SettingSchemaDetailsModel settingSchemaDetailsModel = elementSD;
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel =
          lATitlePropertyForAllAppModel.firstWhere((elementProperty) =>
              elementProperty.ATitlePropertyDeclareName.toString() ==
              settingSchemaDetailsModel.TitleProperty.toString());

      if (settingSchemaDetailsModel.RequiredOrOptional.toString() ==
          'Required') {
        CountCheckField++;
        if (storeModelFromData.ListAttributes != null &&
            storeModelFromData.ListAttributes!.length > 0 &&
            storeModelFromData.ListAttributes!
                    .where((element) =>
                        element.AProperty.toString() ==
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName)
                    .toList()
                    .length >
                0) {
          ListCheckField.add(true);
        }
      }
    });
    if (ListCheckField.length == CountCheckField) {
      print('its ok');
      checkField = true;
    }
    if (keyFS.currentState!.validate() && checkField) {
      statusButtonColor = 2;
    } else {
      statusButtonColor = 1;
    }

    return statusButtonColor == 2;
  }

  Future<void> setStatusElement(bool checkField) async {
    Future.delayed(Duration(milliseconds: 500), () {
      if (checkField == true) {
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      } else {
        globalKeyStatusForm_Provider.setKeyFormStateGK(false);
      }
    });
  }

  @override
  void dispose() {
    print('dispose');
    super.dispose();
//
  }

  List<Widget> get BuildDepartmentWid {
    List<Widget> LWb = [];
    ListDepartment.forEach((element) {
      // print(element.AssetsImg.toString());
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _DepartmentSelected.text = element.DepartmentAr.toString();

            settingSchemaModel =
                gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
                    (element) => (element.DepartmentId ==
                            storeModelFromData
                                .ListDepartmentActive![0].Department
                                .toString() &&
                        element.SchemaStatus == 'Ready'),
                    orElse: () => SettingSchemaModel.fromMap(
                        SettingSchemaModel.staticToJsonID()));
            buildFormFun(0);

            Navigator.pop(context);
          });
        },
        child: MyDepartmentContainer(
            text: element.DepartmentAr.toString(),
            itsSelect: element.DepartmentAr.toString() ==
                _DepartmentSelected.text.toString(),
            icon: './assets/' + element.AssetsImg.toString()),
      );
      LWb.add(Wb);
    });
    return LWb;
  }

  int statusButtonColor = 0;
  @override
  Widget build(BuildContext context) {
    return Form(
      onChanged: () {
        setState(() {
          print('from form ${keyFS.currentState!.validate()}');
          globalKeyStatusForm_Provider
              .setKeyFormStateGK(keyFS.currentState!.validate());

          if (AddEditMode == 1) {
            storeModelFromData.photoF = generalProvider.storesModel.photoF;
          }

          generalProvider.setViewStoresModelAddEdit(
              AddEditMode, storeModelFromData);
        });
      },
      // <-- Add this widget. (Don't forget to close it!)
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
      key: keyFS, //

      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 32,
            ),
            ...ListFieldWidget,
            SizedBox(
              height: 150,
            ),
          ],
        ),
      ),
    );
  }

  int loaderTest = 0;

  MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();

  bool beginSave = false;
}

class BigTextFiledQuestionContainer extends StatelessWidget {
  const BigTextFiledQuestionContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 140,
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
              border:
                  Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              maxLines: 4,
              decoration: InputDecoration(
                focusColor: Colors.white,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10.0),
                ),

                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                ),

                hintText: "اكتب سؤالك هنا ...",

                //make hint text
                hintStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
        Container(
          alignment: Alignment.topRight,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
              "اكتب سؤالك بوضوح تام لكي تتم الإجابة عنه بدقة من قبل المختصين",
              textDirection: TextDirection.rtl,
              style:
                  TextStyle(fontSize: 12, color: ColorsConstant.graniteGray2)),
        ),
      ],
    );
  }
}

class MyCustomTextFiled extends StatelessWidget {
  final String? title;
  final String? hint;
  final TextEditingController? controller;

  const MyCustomTextFiled({Key? key, this.title, this.hint, this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            (false)
                ? Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 10),
                        child: Text(" يرجى ملى هذا الحقل",
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                                fontSize: 14, color: ColorsConstant.appRed)),
                      ),
                      SvgPicture.asset(ImageLinksConstant.wrongIcon),
                    ],
                  )
                : const SizedBox(),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(title.toString(),
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black)),
            ),
          ],
        ),
        Container(
          height: 46,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
              border:
                  Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              maxLines: 1,
              decoration: InputDecoration(
                focusColor: Colors.white,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                suffixIcon: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.black,
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                ),

                hintText: hint.toString(),

                //make hint text
                hintStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  height: 1.2,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SingleTitleCustomTextFiled extends StatelessWidget {
  final bool Requered;
  final String? value;
  final String? title;

  const SingleTitleCustomTextFiled(
      {Key? key, this.title, this.value, required this.Requered})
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 10, top: 4),
                  alignment: Alignment.centerRight,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      (Requered)
                          ? Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(left: 10),
                                  child: Text(" هذا الحقل ضروري ",
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: ColorsConstant.appRed)),
                                ),
                                Icon(
                                  Icons.info,
                                  size: 16,
                                  color: Colors.redAccent,
                                )
                              ],
                            )
                          : const SizedBox(),
                      Text(
                        title!,
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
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
            )),
      ],
    );
  }
}

class MultiTitleCustomTextFiled extends StatelessWidget {
  final bool Requered;
  final List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel;
  final List<CoreDetailesModel>? value;
  final String? title;

  const MultiTitleCustomTextFiled(
      {Key? key,
      this.title,
      this.value,
      required this.Requered,
      required this.lAValuePropertyForAllAppModel})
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 10, top: 4),
                  alignment: Alignment.centerRight,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      (Requered)
                          ? Row(
                              children: [
                                if (this.value!.length == 0)
                                  Container(
                                    margin: const EdgeInsets.only(left: 10),
                                    child: Text(" هذا الحقل ضروري ",
                                        textDirection: TextDirection.rtl,
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: ColorsConstant.appRed)),
                                  ),
                                this.value!.length == 0
                                    ? Icon(
                                        Icons.info,
                                        size: 16,
                                        color: Colors.redAccent,
                                      )
                                    : Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: Icon(
                                          Icons.download_done_sharp,
                                          size: 16,
                                          color: Colors.green,
                                        ),
                                      )
                              ],
                            )
                          : const SizedBox(),
                      Text(
                        title!,
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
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
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: SizedBox(
                      height: 40,
                      child: ListView.builder(
                        shrinkWrap: false,
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(top: 15),
                        itemCount: value!.length,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            height: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8)),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  '${lAValuePropertyForAllAppModel.firstWhere((elementAV) => elementAV.id.toString() == value![index].AValueId.toString()).AValueDescpAr.toString()}',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                )
              ],
            )),
      ],
    );
  }
}
