import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/model/generateMOd/AnyListModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/CoreDetailesModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/textWidToAdsAdd.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

import 'dart:async';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/widgets/builderSchemaDetailesForm/MultiChoose.dart';
import 'package:juhacar/widgets/builderSchemaDetailesForm/SingleChoose.dart';
import 'package:juhacar/widgets/builderSchemaDetailesForm/bottomsheetFromAnyWhere.dart';
import 'package:juhacar/widgets/sourceImageGalaryOrCamera/SourceGalaryOrCamera.dart';
import 'package:provider/provider.dart';

import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/FunServices/ImageVideoSelectServices.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/ListViewMedia.dart';
import 'dart:ui';
import 'package:uuid/uuid.dart';

class AsjJuhaAddQuestionScreen extends StatefulWidget {
  const AsjJuhaAddQuestionScreen({Key? key}) : super(key: key);

  @override
  State<AsjJuhaAddQuestionScreen> createState() =>
      _AsjJuhaAddQuestionScreenState();
}

class _AsjJuhaAddQuestionScreenState extends State<AsjJuhaAddQuestionScreen> {
  late CoreMainModel coreMainModelFromData;
  final TextEditingController _DepartmentSelected = TextEditingController();
  final TextEditingController _CoreTitle = TextEditingController();
  String pageKey = 'AskStage';

  List<SettingDepartmentModel> ListDepartment = [];
  // List<SettingCategoriesModel> ListCategories =[];

  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel =
      StoresModel.fromMap(StoresModel.staticToJsonID());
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
    coreMainModelFromData =
        new CoreMainModel.fromMap(generalProvider.coreMainModel.toJsonID());
    AddEditMode = generalProvider.viewCoreMainModelAddEdit;
    coreMainModelFromData.AddEditMode = AddEditMode;
    try {
      coreMainModelFromData.ListMedia!.forEach((action) {
        action.AddEditMode = AddEditMode;
      });
    } catch (expM) {}

    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider =
        Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    ListDepartment =
        gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);

    // _CategoriesSelected.text =  ListCategories.firstWhere((element) => element.Categories.toString()==coreMainModelFromData.CategoryId.toString(),orElse: ()=>new SettingCategoriesModel.fromMap(SettingDepartmentModel.staticToJsonID())).CategoriesAr.toString();
    // print('_CategoriesSelected' + _CategoriesSelected.text);
    _CoreTitle.text = coreMainModelFromData.Title.toString();

    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider =
        Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    if (myUsersApp_Provider.userApp.role.toString() == 'store') {
      storeModel =
          StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
      ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel
          .where((test) =>
              test.Department.toString() !=
              storeModel.ListDepartmentActive![0].Department.toString())
          .toList();
    } else {
      ListDepartment =
          gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
    }

    SettingDepartmentModel settingDepartmentModel = ListDepartment.firstWhere(
        (test) =>
            test.Department.toString().trim() ==
            coreMainModelFromData.DepartmentId.toString(),
        orElse: () => new SettingDepartmentModel.fromMap(
            SettingDepartmentModel.staticToJsonID()));
    _DepartmentSelected.text = settingDepartmentModel.DepartmentAr.toString();

    settingSchemaModel =
        gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
            (element) => (element.DepartmentId ==
                    coreMainModelFromData.DepartmentId.toString() &&
                element.SchemaStatus == 'Ready'),
            orElse: () => SettingSchemaModel.fromMap(
                SettingSchemaModel.staticToJsonID()));
    lATitlePropertyForAllAppModel =
        gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
    mapListAValuePropertyForAll =
        gSpecialLocalDataProvider.mapListAValuePropertyForAll;

    if (AddEditMode > 1) {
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
      SettingSchemaDetailsModel settingSchemaDetailsModel = elementSD;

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
          print('in  YearModel');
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
          print(lAValuePropertyForAllAppModel.length);
        } else {
          mapListAValuePropertyForAll.keys.forEach((elementKey) {
            if (elementKey.toString().compareTo(aTitlePropertyForAllAppModel
                    .ATitlePropertyDeclareName.toString()) ==
                0) {
              print(aTitlePropertyForAllAppModel.ATitlePropertyDeclareName);
              lAValuePropertyForAllAppModel =
                  mapListAValuePropertyForAll[elementKey] != null
                      ? mapListAValuePropertyForAll[elementKey]!.toList()
                      : [];
              print(lAValuePropertyForAllAppModel.length);
            }
          });
        }

        /// second check if have parent التحقق اذا كان لديه صفة اب لاخذ قيم الابناء الصفة التي ترتبط بالاب مثل براند الشركة اب لطراز السيارة
        // التحقق من وجب كاستينك للقائمة اذا كان هناك اب
        // قائمة تتاثر بقائمة
        if (aTitlePropertyForAllAppModel.ATitlePropertyParent!.length > 0) {
          //التحقق من وجود اباء
          print('h1');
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
                print('h2');
                print(aTitlePropertyForAllAppModelParentProperty
                    .ATitlePropertyValAr);

                CoreDetailesModel CoreDetailesModelSelectFromParent =
                    new CoreDetailesModel.fromMap(coreMainModelFromData
                        .ListAttributes!
                        .firstWhere(
                            (elementListAttributes) =>
                                elementListAttributes.AProperty ==
                                aTitlePropertyForAllAppModelParentProperty
                                    .ATitlePropertyDeclareName.toString(),
                            orElse: () => CoreDetailesModel.fromMap(
                                CoreDetailesModel.staticToJsonID()))
                        .toJsonID());
                print('length h4 ' +
                    CoreDetailesModelSelectFromParent.AValueString.toString());
                List<SubLinkModel> lSubLinkModelForPreperty =
                    gSpecialLocalDataProvider.LSubLinkModel.where((elementSL) =>
                        elementSL.IdParentMasterProperty.toString() ==
                            aTitlePropertyForAllAppModelParentProperty.id &&
                        elementSL.IdParentSubProperty.toString() ==
                            aTitlePropertyForAllAppModel.id &&
                        elementSL.IdMainValue.toString() ==
                            CoreDetailesModelSelectFromParent.AValueId
                                .toString()).toList();
                print(
                    'length h3 ' + lSubLinkModelForPreperty.length.toString());

                // AValuePropertyForAllAppModel aValuePropertyForAllAppModelSelectedFromParent = new AValuePropertyForAllAppModel(co)
                if (lSubLinkModelForPreperty.length > 0) {
                  lAValuePropertyForAllAppModel = [];
                  List<AValuePropertyForAllAppModel>
                      lAValuePropertyForAllAppModeltmp =
                      mapListAValuePropertyForAll[aTitlePropertyForAllAppModel
                                  .ATitlePropertyDeclareName.toString()
                              .trim()]!
                          .toList();
                  print('h 5 ${lAValuePropertyForAllAppModeltmp.length}');
                  lSubLinkModelForPreperty.forEach((elementSLFromParent) {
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
      try {
        settingSchemaModel.SchemaDetails!.forEach((elementSDcheck) {
          SettingSchemaDetailsModel settingSchemaDetailsModelForCheckParent =
              elementSDcheck;

          ATitlePropertyForAllAppModel
              aTitlePropertyForAllAppModelchildrenForCheck =
              lATitlePropertyForAllAppModel.firstWhere(
                  (elementPropertyForCheckParent) =>
                      elementPropertyForCheckParent.ATitlePropertyDeclareName
                          .toString() ==
                      settingSchemaDetailsModelForCheckParent.TitleProperty
                          .toString());

          if (aTitlePropertyForAllAppModelchildrenForCheck
                  .ATitlePropertyParent!.length >
              0) {
            aTitlePropertyForAllAppModelchildrenForCheck.ATitlePropertyParent!
                .forEach((elementPropertyParent) {
              //الوصول الى الاباء

              ATitlePropertyForAllAppModel
                  aTitlePropertyForAllAppModelParentProperty =
                  ATitlePropertyForAllAppModel.fromMap(elementPropertyParent);

              if (aTitlePropertyForAllAppModelParentProperty
                      .ATitlePropertyDeclareName.toString() ==
                  aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                      .toString()) {
                //if()

                itsHaveChildren = true;
                listChildren.add(aTitlePropertyForAllAppModelchildrenForCheck
                    .ATitlePropertyDeclareName.toString());

                /// send name chlidren property سننقل اسماء الابناء لكي يحذف قيمتهن عند كل اختيار جديد وفق عملية خاصة
              }
            });
          }
        });
      } catch (exp) {
        print('error 2' + exp.toString());
      }
      print(elementSD);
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
          coreDetailesModel.Core_id = coreMainModelFromData.id;
          coreDetailesModel.AProperty =
              aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
          coreDetailesModel.AValueId =
              aValuePropertyForAllAppModelIfLock.id.toString();
          coreDetailesModel.AValueString =
              aValuePropertyForAllAppModelIfLock.AValueDescp.toString() +
                  aValuePropertyForAllAppModelIfLock.AValueDescpAr.toString() +
                  aValuePropertyForAllAppModelIfLock.AValueDescpKr.toString();
          coreMainModelFromData.ListAttributes!.removeWhere((element) =>
              element.AProperty.toString() ==
              aTitlePropertyForAllAppModel.ATitlePropertyDeclareName
                  .toString());
          coreMainModelFromData.ListAttributes!.add(coreDetailesModel);
          // generalProvider.setCoreMainModel(coreMainModelFromData);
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

    // /// Form Validation التحقق من القيم المختاره تتطابق مع المطلوب ، عدا ذلك لامكن الانتقال
    // List<bool> ListCheckField=[];
    // int CountCheckField=0;
    // bool checkField=false;
    // settingSchemaModel.SchemaDetails!.forEach((elementSD) {
    //   SettingSchemaDetailsModel settingSchemaDetailsModel =  elementSD;
    //   ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel = lATitlePropertyForAllAppModel.firstWhere((elementProperty) => elementProperty.ATitlePropertyDeclareName.toString()==settingSchemaDetailsModel.TitleProperty.toString());
    //
    //   if(settingSchemaDetailsModel.RequiredOrOptional.toString()=='Required'){
    //     CountCheckField++;
    //     if(coreMainModelFromData.ListAttributes !=null && coreMainModelFromData.ListAttributes!.length > 0 &&  coreMainModelFromData.ListAttributes!.where((element) => element.AProperty.toString() == aTitlePropertyForAllAppModel.ATitlePropertyDeclareName ).toList().length>0) {
    //       ListCheckField.add(true);
    //     }
    //   }
    //
    // });
    // if(ListCheckField.length==CountCheckField){
    //   print('its ok');
    //   checkField=true;
    // }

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
                coreMainModelFromData.ListAttributes!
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

                      if (coreMainModelFromData.ListAttributes!
                              .where((element) =>
                                  element.AValueId.toString() ==
                                  anyListModelSelect.id.toString())
                              .toList()
                              .length ==
                          0) {
                        coreMainModelFromData.ListAttributes!.removeWhere(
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
                    coreDetailesModel.Core_id = coreMainModelFromData.id;
                    coreDetailesModel.AProperty =
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName;
                    coreDetailesModel.AValueId = anyListModelSelect.id;
                    coreDetailesModel.AValueString =
                        anyListModelSelect.FilterVal;
                    coreMainModelFromData.ListAttributes!.removeWhere(
                        (element) =>
                            element.AProperty.toString() ==
                            aTitlePropertyForAllAppModel
                                .ATitlePropertyDeclareName.toString());
                    coreMainModelFromData.ListAttributes!
                        .add(coreDetailesModel);
                    generalProvider.setCoreMainModel(coreMainModelFromData);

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
          value: (coreMainModelFromData.ListAttributes != null &&
                  coreMainModelFromData.ListAttributes!.length > 0 &&
                  coreMainModelFromData.ListAttributes!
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
                      coreMainModelFromData.ListAttributes!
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
          //SelectListAnyWid
          List<AnyListModel> listAnyListModel = [];

          lAValuePropertyForAllAppModel.forEach((elementAVAlueProperty) {
            bool isSelect = false;
            try {
              coreMainModelFromData.ListAttributes!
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
                  //     coreMainModelFromData.ListAttributes!.removeWhere((elementListAttributes) => elementListAttributes.AProperty.toString()==elementlistChildren.toString());
                  //     print('R7');
                  //   });
                  // }
                  // ///end remove chlidren

                  ///reset value
                  setState(() {
                    coreMainModelFromData.ListAttributes!.removeWhere(
                        (element) =>
                            element.AProperty.toString().trim() ==
                            aTitlePropertyForAllAppModel
                                    .ATitlePropertyDeclareName.toString()
                                .trim());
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
                      CoreDetailesModel coreDetailesModel =
                          new CoreDetailesModel.fromMap(
                              CoreDetailesModel.staticToJsonID());
                      coreDetailesModel.Core_id = coreMainModelFromData.id;
                      coreDetailesModel.AProperty = aTitlePropertyForAllAppModel
                          .ATitlePropertyDeclareName;
                      coreDetailesModel.AValueId = elementAnyListModelSelect.id;
                      coreDetailesModel.AValueString =
                          elementAnyListModelSelect.FilterVal;

                      coreMainModelFromData.ListAttributes!
                          .add(coreDetailesModel);
                      // }
                    });

                    generalProvider.setCoreMainModel(coreMainModelFromData);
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
            value: (coreMainModelFromData.ListAttributes != null &&
                    coreMainModelFromData.ListAttributes!.length > 0 &&
                    coreMainModelFromData.ListAttributes!
                            .where((element) =>
                                element.AProperty.toString() ==
                                aTitlePropertyForAllAppModel
                                    .ATitlePropertyDeclareName)
                            .toList()
                            .length >
                        0)
                ? coreMainModelFromData.ListAttributes!
                    .where((element) =>
                        element.AProperty.toString() ==
                        aTitlePropertyForAllAppModel.ATitlePropertyDeclareName)
                    .toList()
                : [])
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

  /*
  coreMainModelFromData




globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
   */
  Future<void> checkStatus() async {
    Future.delayed(Duration(milliseconds: 500), () {
      // globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      if (
          // _CategoriesSelected.text.isNotEmpty &&
          coreMainModelFromData.CategoryId.toString().isNotEmpty &&
              coreMainModelFromData.Title.toString().isNotEmpty
          //&&   coreMainModelFromData.Description.toString().isNotEmpty

          ) {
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
        if (coreMainModelFromData.ListAttributes != null &&
            coreMainModelFromData.ListAttributes!.length > 0 &&
            coreMainModelFromData.ListAttributes!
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
            coreMainModelFromData.DepartmentId = element.Department;
            settingSchemaModel =
                gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
                    (element) => (element.DepartmentId ==
                            coreMainModelFromData.DepartmentId.toString() &&
                        element.SchemaStatus == 'Ready'),
                    orElse: () => SettingSchemaModel.fromMap(
                        SettingSchemaModel.staticToJsonID()));
            buildFormFun(0);
            print(coreMainModelFromData.DepartmentId);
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ColorsConstant.background,
        elevation: 0.5,
        actions: [
          const Text(
            "استشر جحا",
            style: TextStyle(
                color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_forward,
              size: 30,
            ),
            color: Colors.black,
          ),
        ],
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          if (checkStatusElement()) {
            _doRegister();
          } else {
            print('else _doRegister');
          }
        },
        child: Container(
          margin: const EdgeInsets.only(left: 10, right: 10),
          height: 56,
          alignment: Alignment.center,
          width: double.infinity,
          decoration: BoxDecoration(
            color: statusButtonColor == 2
                ? ColorsConstant.appGreen
                : statusButtonColor == 1
                    ? ColorsConstant.appRed
                    : Colors.grey.withOpacity(0.4),
            borderRadius: BorderRadius.circular(10),
          ),
          child: beginSave
              ? CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                )
              : const Text(
                  "ارسال",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      body: Form(
        onChanged: () {
          setState(() {
            print(
                'from form ${keyFS.currentState!.validate() && checkStatusElement()}');

            coreMainModelFromData.Title = _CoreTitle.text;
            if (AddEditMode == 1) {
              // storeModel.photoF = generalProvider.storesModel.photoF;
            }
            globalKeyStatusForm_Provider
                .setKeyFormStateGK(checkStatusElement());
            // generalProvider.setViewCoreMainModelAddEdit(AddEditMode, coreMainModelFromData);
          });
        },
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode:
            AutovalidateMode.onUserInteraction, // <-- Add this line
        key: keyFS, //

        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              //القسم
              TextFieldContainerGPT(
                inputType: 'String',
                maxLines: 1,
                maxLength: 80,
                isRequired: true,
                title: "القسم",
                isReadOnly: true,
                controller: _DepartmentSelected,
                label: "حدد القسم المعني",
                onTap: () {
                  showModalBottomSheet(
                    isDismissible: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    context: context,
                    builder: (context) {
                      return FractionallySizedBox(
                        heightFactor: 0.8,
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 5),
                              width: 30,
                              height: 5,
                              decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.10,
                                ),
                                const Text(
                                  "مالذي ترغب بالاستشارة عنه",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon:
                                        const Icon(Icons.arrow_forward_rounded))
                              ],
                            ),
                            const Divider(
                              thickness: 1,
                            ),
                            const SizedBox(
                              height: 32,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: BuildDepartmentWid,
                            ),
                            Container(
                              height: MediaQuery.of(context).size.height * 0.4,
                            ),
                          ],
                        ),
                      );
                    },
                    isScrollControlled: true,
                  );
                },
              ),

              //الوصف
              TextFieldContainerGPT(
                  inputType: 'String',
                  maxLines: 2,
                  maxLength: 255,
                  title: "ماهو السؤال",
                  isReadOnly: true,
                  controller: _CoreTitle,
                  label: 'وصف الموضوع (سؤال، استفسار، طلب)',
                  isRequired: true,
                  onTap: () {
                    showModalBottomSheet(
                      isDismissible: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      context: context,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.8,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                width: 30,
                                height: 5,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.10,
                                  ),
                                  const Text(
                                    'وصف السؤال',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon: const Icon(Icons.close))
                                ],
                              ),
                              const Divider(
                                thickness: 1,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextFieldContainerGPT(
                                      inputType: 'String',
                                      maxLines: 2,
                                      maxLength: 255,
                                      title: "وصف السؤال",
                                      isReadOnly: false,
                                      controller: _CoreTitle,
                                      label: 'وصف الموضوع (سؤال، استفسار، طلب)',
                                      isRequired: false,
                                      onTap: () {},
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.4,
                              ),
                            ],
                          ),
                        );
                      },
                      isScrollControlled: true,
                    );
                  }),

              ListViewMedia(
                  coreMainModelFormData: coreMainModelFromData,
                  onClear: (CoreMediaTable coreMediaTable) async {
                    await RemoveMediaFrom(coreMediaTable);
                  }),
              InkWell(
                  onTap: () async {
                    if (coreMainModelFromData.ListMedia!
                            .where((element) => element.ViewerType == 'Video')
                            .toList()
                            .length ==
                        0) {
                      String? source = await showImageSourceDialog(context);
                      if (source != null) {
                        bool granted = source == 'gallery'
                            ? await PermissionHelper.requestPhotosPermission(
                                context)
                            : await PermissionHelper.requestMediaPermissions(
                                context);
                        if (granted) {
                          // Call MypickImage with the user's source choice
                          await MypickImage(context, 'Video', 'Video', source);
                        } else {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => PermissionAndroidPage()));
                        }
                      }
                    }
                    // MypickImage(context,'Video','Video');
                  },
                  child: AddVideoButtons(
                    lengthType: coreMainModelFromData.ListMedia!
                        .where((element) => element.ViewerType == 'Video')
                        .toList()
                        .length,
                  )),
              InkWell(
                  onTap: () async {
                    if (coreMainModelFromData.ListMedia!
                            .where((element) => element.ViewerType == 'Image')
                            .toList()
                            .length <
                        5) {
                      String? source = await showImageSourceDialog(context);
                      if (source != null) {
                        bool granted = source == 'gallery'
                            ? await PermissionHelper.requestPhotosPermission(
                                context)
                            : await PermissionHelper.requestMediaPermissions(
                                context);
                        if (granted) {
                          // Call MypickImage with the user's source choice
                          await MypickImage(context, 'Image', 'Image', source);
                        } else {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => PermissionAndroidPage()));
                        }
                      }
                    }
                    // MypickImage(context,'Image','Image');
                  },
                  child: AddImageButtons(
                    lengthType: coreMainModelFromData.ListMedia!
                        .where((element) => element.ViewerType == 'Image')
                        .toList()
                        .length,
                  )),

              //coreMainModelFromData.ShowPrice != 'private'?

              ...ListFieldWidget,

              SizedBox(
                height: 150,
              ),
            ],
          ),
        ),
      ),
    );
  }

  final picker = ImagePicker();
  int loaderTest = 0;

  Future<void> MypickImage(BuildContext context, String MediaType,
      String ViewerType, String imageSource) async {
    final ImagePicker picker = ImagePicker();
    setState(() {
      loaderTest = 1;
    });

    // await checkPermissions(context);  // Ensure permissions are checked

    XFile? pickedFile;
    List<XFile>? pickedFiles;

    try {
      if (MediaType == 'Video') {
        // If the user selected "camera" or "gallery" for video
        if (imageSource == 'camera') {
          pickedFile = await picker.pickVideo(source: ImageSource.camera);
        } else {
          pickedFile = await picker.pickVideo(source: ImageSource.gallery);
        }
      } else {
        if (ViewerType == 'Panorama') {
          pickedFile = await picker.pickImage(source: ImageSource.gallery);
        } else {
          // If the user selected "camera" or "gallery" for image
          if (imageSource == 'camera') {
            print('camera');
            pickedFile = await picker.pickImage(source: ImageSource.camera);
          } else {
            pickedFiles = await picker.pickMultiImage(
              imageQuality: 100, // Set image quality
              maxHeight: 1280, // Max height
              maxWidth: 1280, // Max width
            );
          }
        }
      }

      // Handle pickedFile or pickedFiles like in your original method
      if (pickedFile != null || pickedFiles != null) {
        setState(() {
          loaderTest = 2;
        });
        _showOverlay();

        if (MediaType == 'Image' && ViewerType == 'Image') {
          List<XFile> xfilePick = pickedFiles ?? [pickedFile!];
          if (xfilePick.isNotEmpty) {
            bool itsAllImage = true;
            for (var i = 0; i < xfilePick.length; i++) {
              final MetaDataModel metaDataModel =
                  await getImageMetadata(context, xfilePick[i].path);
              if (metaDataModel.checkAspectRatio == 1) {
                await selectedMedia(context, MediaType, ViewerType,
                    xfilePick[i].path, metaDataModel);
              } else {
                itsAllImage = false;
              }
            }
            if (!itsAllImage) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Some images are not correct')),
              );
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No images selected')),
            );
          }
        } else if (ViewerType == 'Panorama') {
          final MetaDataModel metaDataModel =
              await getImageMetadata(context, pickedFile!.path);
          if (metaDataModel.checkAspectRatio == 2) {
            await selectedMedia(
                context, MediaType, ViewerType, pickedFile.path, metaDataModel);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('The image is not a panorama')),
            );
          }
        } else {
          final MetaDataModel metaDataModel =
              await getVideoMetadata(pickedFile!.path);
          if (ViewerType == 'Video' && metaDataModel.checkAspectRatio != 1) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('The selected file is not a video')),
            );
          } else if (ViewerType == 'Reels' &&
              metaDataModel.checkAspectRatio != 2) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('The selected file is not a reel')),
            );
          } else {
            await selectedMedia(
                context, MediaType, ViewerType, pickedFile.path, metaDataModel);
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nothing selected')),
        );
      }
    } catch (exp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(exp.toString())),
      );
    } finally {
      setState(() {
        loaderTest = 0;
      });
      _removeOverlay();
    }
  }

  /*
  Future MypickImage(BuildContext context, String MediaType, String ViewerType) async {
    final ImagePicker picker = ImagePicker();
    setState(() {
      loaderTest = 1;
    });

    await checkPermissions(context);  // Ensure permissions are checked

    XFile? pickedFile;
    List<XFile>? pickedFiles;

    try {
      if (MediaType == 'Video') {
        // Check if user wants camera or gallery for videos
        pickedFile = await showDialog<XFile>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Pick Video'),
            content: Text('Choose video from camera or gallery?'),
            actions: [
              TextButton(
                onPressed: () async {
                  pickedFile = await picker.pickVideo(source: ImageSource.camera);
                  Navigator.of(context).pop(pickedFile);
                },
                child: Text('Camera'),
              ),
              TextButton(
                onPressed: () async {
                  pickedFile = await picker.pickVideo(source: ImageSource.gallery);
                  Navigator.of(context).pop(pickedFile);
                },
                child: Text('Gallery'),
              ),
            ],
          ),
        );
      } else {
        if (ViewerType == 'Panorama') {
          // Panorama image from gallery
          pickedFile = await picker.pickImage(source: ImageSource.gallery);
        } else {
          // // Show dialog to pick multiple images from camera or gallery
          // pickedFiles = await picker.pickMultiImage(
          //   imageQuality: 100,  // Set image quality
          //   maxHeight: 1280,  // Max height
          //   maxWidth: 1280,   // Max width
          // );
          //convert multichose to single chose
            await showDialog<List<XFile>>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Pick Images'),
              content: Text('Choose images from camera or gallery?'),
              actions: [
                TextButton(
                  onPressed: () async {
                    pickedFile = await picker.pickImage(source: ImageSource.camera);
                    Navigator.of(context).pop();
                  },
                  child: Text('Camera'),
                ),
                TextButton(
                  onPressed: () async {
                    print('Gallery 2');
                    pickedFiles = await picker.pickMultiImage(
                      imageQuality: 100,  // Set image quality
                      maxHeight: 1280,  // Max height
                      maxWidth: 1280,   // Max width
                    );
                    Navigator.of(context).pop();
                  },
                  child: Text('Gallery'),
                ),
              ],
            ),
          );
        }
      }

      if (pickedFile != null || pickedFiles != null) {
        setState(() {
          loaderTest = 2;
        });
        _showOverlay();

        if (MediaType == 'Image' && ViewerType == 'Image') {
          List<XFile> xfilePick = pickedFiles ?? [pickedFile!];

          if (xfilePick.isNotEmpty) {
            bool itsAllImage = true;
            for (var i = 0; i < xfilePick.length; i++) {
              final MetaDataModel metaDataModel = await getImageMetadata(context, xfilePick[i].path);
              if (metaDataModel.checkAspectRatio == 1) {
                await selectedMedia(context, MediaType, ViewerType, xfilePick[i].path, metaDataModel);
              } else {
                itsAllImage = false;
              }
            }
            if (!itsAllImage) {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Some images are not correct')));
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No images selected')));
          }
        } else if (ViewerType == 'Panorama') {
          final MetaDataModel metaDataModel = await getImageMetadata(context, pickedFile!.path);
          if (metaDataModel.checkAspectRatio == 2) {
            await selectedMedia(context, MediaType, ViewerType, pickedFile!.path, metaDataModel);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('The image is not a panorama')));
          }
        } else {
          final MetaDataModel metaDataModel = await getVideoMetadata(pickedFile!.path);

          if (ViewerType == 'Video' && metaDataModel.checkAspectRatio != 1) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('The selected file is not a video')));
          } else if (ViewerType == 'Reels' && metaDataModel.checkAspectRatio != 2) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('The selected file is not a reel')));
          } else {
            await selectedMedia(context, MediaType, ViewerType, pickedFile!.path, metaDataModel);
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Nothing selected')));
      }
    } catch (exp) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(exp.toString())));
    } finally {
      setState(() {
        loaderTest = 0;
      });
      _removeOverlay();
    }
  }
   */
  // Future MypickImage(BuildContext context,String MediaType,String ViewerType) async {
  //   setState(() {
  //     loaderTest=1;
  //   });
  //   print('loaderTest 1');
  //   print(DateTime.now());
  //   print(loaderTest);
  //   late var  pickedFile;
  //
  //   try{
  //     if(MediaType=='Video'){
  //       pickedFile = await picker.pickVideo(source: ImageSource.gallery);//panorama
  //
  //     }else{
  //       if(ViewerType=='Panorama'){
  //         pickedFile = await picker.pickImage(source: ImageSource.gallery);//panorama
  //       }else{
  //         pickedFile = await picker.pickMultiImage(
  //             imageQuality: 100, // To set quality of images
  //             maxHeight: 1280, // To set maxheight of images that you want in your app//panorama
  //             maxWidth: 1280);
  //       }
  //     }
  //
  //
  //     if (pickedFile != null) {
  //       setState(() {
  //         loaderTest=2;
  //       });
  //       _showOverlay();
  //       if(MediaType=='Image'  && ViewerType=='Image'){
  //         List<XFile> xfilePick = pickedFile;
  //
  //         // if atleast 1 images is selected it will add
  //         // all images in selectedImages
  //         // variable so that we can easily show them in UI
  //         if (xfilePick.isNotEmpty) {
  //           if(xfilePick.length + coreMainModelFromData.ListMedia!.where((element) => element.ViewerType=='Image').toList().length>4) {
  //             ScaffoldMessenger.of(context).showSnackBar(
  //                 const SnackBar(content: Text('اكثر من المسموح')));
  //             return;
  //           }
  //           bool itsAllImage=true;
  //           for (var i = 0; i < xfilePick.length; i++) {
  //             final MetaDataModel metaDataModel = await getImageMetadata(context,xfilePick[i].path);
  //             if(metaDataModel.checkAspectRatio==1){
  //               await selectedMedia(context,MediaType,ViewerType, xfilePick[i].path,metaDataModel);
  //             }else{
  //               itsAllImage=false;
  //             }
  //           }
  //           if(itsAllImage==false){
  //             ScaffoldMessenger.of(context).showSnackBar(
  //                 const SnackBar(content: Text('بعض الصور غير صحيحة')));
  //           }
  //         }else{
  //           ScaffoldMessenger.of(context).showSnackBar(
  //               const SnackBar(content: Text('لم تقم باختيار اي شيء')));
  //         }
  //
  //
  //       }else if(ViewerType=='Panorama'){
  //
  //         ///add check
  //         final MetaDataModel metaDataModel = await getImageMetadata(context,pickedFile.path);
  //         if(metaDataModel.checkAspectRatio==2){
  //
  //
  //           await  selectedMedia(context,MediaType,ViewerType,pickedFile.path,metaDataModel);
  //         }else{
  //           ScaffoldMessenger.of(context).showSnackBar(
  //               const SnackBar(content: Text('الصورة ليست بانوراما')));
  //         }
  //
  //
  //       }else{
  //
  //         final MetaDataModel metaDataModel = await getVideoMetadata(pickedFile.path);
  //
  //         if(metaDataModel.checkAspectRatio==0) return;
  //
  //         if(ViewerType=='Video' && metaDataModel.checkAspectRatio!=1) {
  //           ScaffoldMessenger.of(context).showSnackBar(
  //               const SnackBar(content: Text('لم تقم باختيار فديو')));
  //           return;
  //         }
  //         if(ViewerType=='Reels' && metaDataModel.checkAspectRatio!=2) {
  //           ScaffoldMessenger.of(context).showSnackBar(
  //               const SnackBar(content: Text('لم تقم باختيار رييلز')));
  //           return;
  //         }
  //         await  selectedMedia(context,MediaType,ViewerType,pickedFile.path,metaDataModel);
  //       }
  //
  //
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(content: Text('Nothing is selected')));
  //     }
  //   }catch(exp){
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(exp.toString())));
  //   }finally{
  //     setState(() {
  //       loaderTest=0;
  //     });
  //     _removeOverlay();
  //   }
  //
  //
  //
  // }

  Future<void> selectedMedia(BuildContext context, String MediaType,
      String ViewerType, String pathFS, MetaDataModel metaDataModel) async {
    try {
      File? _photo = File(pathFS);

      var uuid = Uuid();

      ind++;
      CoreMediaTable coreMediaTable =
          new CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID());
      coreMediaTable.id = uuid.v4();
      coreMediaTable.UserId =
          coreMainModelFromData.UserId; //edit for current user
      coreMediaTable.StoreId = coreMainModelFromData.StoreId;
      coreMediaTable.CoreId = coreMainModelFromData.id;
      coreMediaTable.Index = ind;
      coreMediaTable.Title = coreMainModelFromData.Title.toString();
      coreMediaTable.Description = coreMainModelFromData.Description.toString();
      coreMediaTable.MediaPath = metaDataModel;

      coreMediaTable.Repeat = 0;
      coreMediaTable.MediaType = MediaType; //'Video';//Image,Video
      coreMediaTable.ViewerType =
          ViewerType; // 'Video';//Image,Video,Reels,panorama_viewer

      coreMediaTable.aspectRatio = metaDataModel.aspectRatio;
      coreMediaTable.heightMedia = metaDataModel.heightMedia;
      coreMediaTable.widthMedia = metaDataModel.widthMedia;
      coreMediaTable.durationMedia = metaDataModel.durationMedia;
      coreMediaTable.sizeMedia = metaDataModel.sizeMedia;

      coreMediaTable.DateUpload = DateTime.now();
      coreMediaTable.DateReleas = DateTime.now();
      coreMediaTable.DateExpired = DateTime.now();
      coreMediaTable.Status_Show = 'Offline'; //Online//
      coreMediaTable.Number_Views = 0;
      coreMediaTable.Number_Like = 0;
      if (AddEditMode == 1) {
        coreMediaTable.photoF = _photo;
        coreMediaTable.AddEditMode = 1;
        coreMainModelFromData.ListMedia!.add(coreMediaTable);
      } else {
        coreMediaTable.photoF = null;
        coreMediaTable.AddEditMode = 2;

        try {
          setState(() {
            loaderTest = 2;
          });

          List<Map<String, dynamic>> lImagePath = [];
          lImagePath.add({
            "blop": coreMediaTable.MediaPath!.mainBase64,
            "blopthumbnail": coreMediaTable.MediaPath!.thumbnailBase64,
            "filename": coreMediaTable.MediaPath!.filename,
            "mime": coreMediaTable.MediaPath!.mime,
            "filesize": coreMediaTable.MediaPath!.filesize,
            "ViewerType": coreMediaTable.ViewerType,
            'coreornot': true
          });
          bool IsAdded = await mDbBasicInfoFun.addElementsToDocFun(
              CoreMainModel.staticNameCollection(),
              coreMainModelFromData.id.toString(),
              CoreMainModel.ListMediaFN(),
              coreMediaTable.toJsonID(),
              token,
              lImagePath,
              context,
              2);
          if (IsAdded) {
            coreMediaTable.AddEditMode = 2;
            coreMainModelFromData.ListMedia!.add(coreMediaTable);
            gCoreMainProvider.updateItem(
                context, pageKey, coreMainModelFromData);
            generalProvider.setViewCoreMainModelEdit(
                AddEditMode,
                coreMainModelFromData,
                CoreMainModel.fromMap(coreMainModelFromData.toJsonID()));
            print('Is add to List');
          }
        } catch (exp) {
          print(exp.toString());
        } finally {
          setState(() {
            loaderTest = 0;
          });
        }
      }
    } catch (exp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(exp.toString())));
    } finally {
      setState(() {
        loaderTest = 0;
      });
    }
  }

  MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
  Future RemoveMediaFrom(CoreMediaTable coreMediaTable) async {
    try {
      setState(() {
        loaderTest = 2;
      });

      if (coreMediaTable.AddEditMode == 1) {
        bool itsRemove =
            coreMainModelFromData.ListMedia!.remove(coreMediaTable);
        print(itsRemove);
      } else {
        List<String> lImagePath = [];
        lImagePath.add(coreMediaTable.MediaPath!.filename.toString());
        bool IsRemove = await mDbBasicInfoFun.removeElementsToDocFun(
            CoreMainModel.staticNameCollection(),
            coreMainModelFromData.id.toString(),
            CoreMainModel.ListMediaFN(),
            coreMediaTable.toJsonID(),
            token,
            lImagePath,
            context,
            2);
        if (IsRemove) {
          bool IsRemoveList =
              coreMainModelFromData.ListMedia!.remove(coreMediaTable);
          gCoreMainProvider.updateItem(context, pageKey, coreMainModelFromData);
          generalProvider.setViewCoreMainModelEdit(
              AddEditMode,
              coreMainModelFromData,
              CoreMainModel.fromMap(coreMainModelFromData.toJsonID()));
          print('IsRemoveList');
          print(IsRemoveList);
        }
      }
    } catch (exp) {
      print(exp.toString());
    } finally {
      setState(() {
        loaderTest = 0;
      });
    }
  }

  OverlayEntry? _overlayEntry;

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onTap: () {
                _overlayEntry?.remove();
              },
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
    }
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  bool beginSave = false;
  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();
  Future _doRegister() async {
    if (beginSave) return; // Prevent multiple clicks
    print('beginSave $beginSave');
    //CREATE INDEX idx_list_attributes ON public."CoreMainModel" USING GIN ("ListAttributes");
    setState(() {
      beginSave = true;
    });
    try {
      if (AddEditMode == 1) {
        print('t 1');
        // if (coreMainModelFromData.ListMedia!.length==0) return;
        // if (coreMainModelFromData.ListAttributes!.length==0) return;
        setState(() {
          beginSave = true;
        });
        final myUsersApp_Provider =
            Provider.of<MyUsersApp_Provider>(context, listen: false);
        List<Map<String, dynamic>> listImage = [];
        coreMainModelFromData.ListMedia!.forEach((elementListMedia) {
          listImage.add({
            "blop": elementListMedia.MediaPath!.mainBase64,
            "blopthumbnail": elementListMedia.MediaPath!.thumbnailBase64,
            "filename": elementListMedia.MediaPath!.filename,
            "mime": elementListMedia.MediaPath!.mime,
            "filesize": elementListMedia.MediaPath!.filesize,
            "ViewerType": elementListMedia.ViewerType,
            'coreornot': true
          });
          print(elementListMedia.ViewerType);
        });
        print('t 2');

        coreMainModelFromData.FullText = CentralGetCOREWithTypeFilter()
            .getValueInfoForFullText(context, 'ask', coreMainModelFromData,
                gSpecialLocalDataProvider);
        print('FullText');
        print(coreMainModelFromData.FullText);
        Map<String, dynamic> objRet = await basicInfo.addAnyDocWithRetObjFun(
            CoreMainModel.staticNameCollection(),
            coreMainModelFromData.toJson(),
            myUsersApp_Provider.userApp.token.toString(),
            listImage,
            context,
            2);
        if (objRet['id'] != null && objRet['id'].toString().isNotEmpty) {
          coreMainModelFromData.id = objRet['id'].toString();
          CoreMainModel coreMainModelreturn = CoreMainModel.fromMap(objRet);
          coreMainModelreturn.AddEditMode = 2;
          for (int j = 0; j < coreMainModelreturn.ListMedia!.length; ++j) {
            coreMainModelreturn.ListMedia![j].AddEditMode = 2;
          }
          //String pageKey,
          gCoreMainProvider.addItem(context, pageKey, coreMainModelreturn);
        }

        print('end save');
      } else {
        setState(() {
          beginSave = true;
        });
        print('beginEdit coreMainModelFromData');

        coreMainModelFromData.FullText = CentralGetCOREWithTypeFilter()
            .getValueInfoForFullText(context, 'ask', coreMainModelFromData,
                gSpecialLocalDataProvider);

        await basicInfo.updateDocFun(
            CoreMainModel.staticNameCollection(),
            coreMainModelFromData.id.toString(),
            coreMainModelFromData.toJsonWithOutImage(),
            myUsersApp_Provider.userApp.token.toString(),
            context);

        setState(() {
          beginSave = false;
        });
      }

      //begin send noti
      List<Map<String, dynamic>> desiredPropertiesAndValues = [];
      coreMainModelFromData.ListAttributes!.forEach((actionProAE) {
        if (actionProAE.AProperty.toString().trim() == 'MakeBrand' ||
            actionProAE.AProperty.toString().trim() == 'VehicleModel') {
          desiredPropertiesAndValues.add({
            'property': actionProAE.AProperty.toString().trim(),
            'value': actionProAE.AValueId.toString().trim()
          });
        }
      });
      String idtmp = uuid.v4();
      NotificationModel notificationModel = NotificationModel.fromMapID(
          idtmp, NotificationModel.staticToJsonID());
      notificationModel.Index = 0;
      notificationModel.sender_id = myUsersApp_Provider.userApp.id;
      notificationModel.sender_name =
          myUsersApp_Provider.userApp.NameUser.toString();
      notificationModel.sender_image =
          myUsersApp_Provider.userApp.urlImageAvatar!['filename'];
      notificationModel.sender_type = myUsersApp_Provider.userApp.role;
      notificationModel.title = coreMainModelFromData.Title.toString();
      notificationModel.target_url = 'askjuha';
      notificationModel.status = 'new';
      notificationModel.created_at = DateTime.now().toUtc();
      notificationModel.seen_at = DateTime.now().toUtc();
      notificationModel.expire_at =
          DateTime.now().toUtc().add(Duration(days: 1));
      notificationModel.CoreOrAsk = coreMainModelFromData.CoreOrAsk.toString();
      notificationModel.idObject = coreMainModelFromData.id.toString();
      notificationModel.mediaObject = '';
      notificationModel.titleObject = '';
      notificationModel.ActionType = 'ask'; //like view message
      notificationModel.typeMedia = '';
      /*
       'NotiID':idtmp,
       'NotiForReceiver':notificationModel.toJsonID()
       */
      final data = {
        'coreMainModelId': coreMainModelFromData.id.toString(),
        'collection': CoreMainModel.staticNameCollection(),
        'DataOpj': coreMainModelFromData.toJsonID(),
        'listimage': [], // Doc Id
        'id': coreMainModelFromData.id.toString(),
        'typeAct': 'Add',
        'typeOpj': 'ask',
        'SenderId': myUsersApp_Provider.userApp.id.toString(),
        'SenderName': myUsersApp_Provider.userApp.NameUser.toString(),
        'SenderImageUrl':
            myUsersApp_Provider.userApp.urlImageAvatar!['filename'],
        'Department': coreMainModelFromData.DepartmentId,
        'desiredPropertiesAndValues':
            desiredPropertiesAndValues.toSet().toList(),
        'NotiID': idtmp,
        'NotiForReceiver': notificationModel.toJsonID()
      };
      SocketService socketService =
          Provider.of<SocketService>(context, listen: false);
      socketService.socket.emit('HowInterestedASKJuha', data);

      //end send
    } catch (exp) {
      print(exp.toString());
      print('error');
    } finally {
      await Future.delayed(Duration(seconds: 1));

      // Check if the widget is still mounted before popping
      // setState(() {
      beginSave = false;
      // });
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
        generalProvider.setViewCoreMainModelAddEdit(
            0, CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID()));
      }
    }
  }
}

class AddVideoButtons extends StatelessWidget {
  final int lengthType;
  const AddVideoButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: Alignment(0.00, -1.00),
              end: Alignment(0, 1),
              colors: [
                Color(0xFFCA60F1),
                Color(0xFF9930BE),
              ],
            ),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                ' ${lengthType}  فيديو ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                  height: 0.07,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 32,
                height: 32,
                // clipBehavior: Clip.antiAlias,
                // decoration: BoxDecoration(),
                child: SvgPicture.asset(
                  ImageLinksConstant.videoRecIcon,
                  fit: BoxFit.cover,
                ), //addVideo2Icon
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Text('الفيديو يزيد من فرص انتشار منشورك'),
            ),
          ],
        ),
      ],
    );
  }
}

class AddImageButtons extends StatelessWidget {
  final int lengthType;
  const AddImageButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: Color(0xFFB9BCBE)),
              borderRadius: BorderRadius.circular(8),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x07000000),
                blurRadius: 12,
                offset: Offset(-3, 4),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x07000000),
                blurRadius: 22,
                offset: Offset(-14, 17),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x05000000),
                blurRadius: 30,
                offset: Offset(-31, 38),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x00000000),
                blurRadius: 35,
                offset: Offset(-56, 68),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x00000000),
                blurRadius: 39,
                offset: Offset(-87, 107),
                spreadRadius: 0,
              )
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '${lengthType} صور ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 16,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                  height: 0.07,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 32,
                height: 32,
                // clipBehavior: Clip.antiAlias,
                // decoration: BoxDecoration(),
                child: SvgPicture.asset(
                  ImageLinksConstant.addImageslist,
                  color: Colors.green,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Text('قم باختيار صور تبين كل جوانب السيارة'),
            ),
          ],
        ),
      ],
    );
  }
}

class AddImageContainer extends StatelessWidget {
  const AddImageContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
          child: Text("الصور: 0/10",
              style: TextStyle(color: ColorsConstant.graniteGray)),
        )
      ],
    );
  }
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
                                if (this.value == null || this.value!.isEmpty)
                                  Container(
                                    margin: const EdgeInsets.only(left: 10),
                                    child: Text(" هذا الحقل ضروري ",
                                        textDirection: TextDirection.rtl,
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: ColorsConstant.appRed)),
                                  ),
                                (this.value == null || this.value!.isEmpty)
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
                                // Container(
                                //   margin: const EdgeInsets.only(left: 10),
                                //   child: Text(" هذا الحقل ضروري ",
                                //       textDirection: TextDirection.rtl,
                                //       style: TextStyle(
                                //           fontSize: 12, color: ColorsConstant.appRed)),
                                // )
                                //
                                // ,
                                // Icon(Icons.info,size: 16,color: Colors.redAccent,)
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
