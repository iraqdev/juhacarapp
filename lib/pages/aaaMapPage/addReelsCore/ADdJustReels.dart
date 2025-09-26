import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/CoreDetailesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/textWidToAdsAdd.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

import 'dart:async';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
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

class ADdJustReels extends StatefulWidget {
  const ADdJustReels({Key? key}) : super(key: key);

  @override
  State<ADdJustReels> createState() => _ADdJustReelsState();
}

class _ADdJustReelsState extends State<ADdJustReels> {
  late CoreMainModel coreMainModelFromData;
  final TextEditingController _DepartmentSelected = TextEditingController();
  final TextEditingController _CategoriesSelected = TextEditingController();
  final TextEditingController _CoreTitle = TextEditingController();
  final TextEditingController _CoreShowPrice = TextEditingController();
  final TextEditingController _CorePrice = TextEditingController();
  String pageKey = 'reelsStage';

  List<SettingDepartmentModel> ListDepartment = [];
  List<SettingCategoriesModel> ListCategories = [];

  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  // late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late SettingSchemaModel
      settingSchemaModel; // = SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());

  late GCoreMainProvider gCoreMainProvider;
  int ind = 0;
  int AddEditMode = 0;
  String token = '';
  late StoresModel storeModel =
      StoresModel.fromMap(StoresModel.staticToJsonID());
  late GRefreshWidget_provider gRefreshWidget_providerProv;
  @override
  void initState() {
    super.initState();
    print('.initState()');
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    gRefreshWidget_providerProv =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    coreMainModelFromData =
        new CoreMainModel.fromMap(generalProvider.coreMainModel.toJsonID());
    print('_CategoriesSelected' + _CategoriesSelected.text);
    if (myUsersApp_Provider.userApp.role.toString() == 'Store') {
      storeModel =
          StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    }
    AddEditMode = generalProvider.viewCoreMainModelAddEdit;
    coreMainModelFromData.AddEditMode = AddEditMode;
    coreMainModelFromData.ListMedia!.forEach((action) {
      action.AddEditMode = AddEditMode;
    });
    if (AddEditMode == 1) {
      coreMainModelFromData.Governorate =
          myUsersApp_Provider.userApp.role.toString() == 'store'
              ? storeModel.StoreGovernorate.toString()
              : myUsersApp_Provider.userApp.RegionCode.toString();
      coreMainModelFromData.Address_location = '';
      coreMainModelFromData.Phone_Contact =
          myUsersApp_Provider.userApp.role.toString() == 'store'
              ? storeModel.StoreMob1WhatsApp.toString()
              : myUsersApp_Provider.userApp.MobileUser.toString();
    }

    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider =
        Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    ListDepartment =
        gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);

    _CoreTitle.text = coreMainModelFromData.Title.toString();

    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider =
        Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    ListDepartment =
        gSpecialLocalDataProvider.listSettingDepartmentModel.toList();

    SettingDepartmentModel settingDepartmentModel = ListDepartment.firstWhere(
        (test) =>
            test.Department.toString().trim() ==
            coreMainModelFromData.DepartmentId.toString(),
        orElse: () => new SettingDepartmentModel.fromMap(
            SettingDepartmentModel.staticToJsonID()));
    _DepartmentSelected.text = settingDepartmentModel.DepartmentAr.toString();
    print('settingDepartmentModel.Department.toString()');
    print(settingDepartmentModel.Department.toString());

    ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where(
        (Categorie) =>
            Categorie.DepartmentId.toString().trim() ==
            settingDepartmentModel.Department.toString()).toList();
    print(ListCategories.length);

    //String Ct = ListCategories.firstWhere((element) => element.Categories.toString()==coreMainModelFromData.CategoryId.toString(),orElse: ()=>new SettingCategoriesModel.fromMap(SettingDepartmentModel.staticToJsonID())).CategoriesAr.toString();
    String selectedCategory = ListCategories.firstWhere(
          (element) => element.Categories == coreMainModelFromData.CategoryId,
          orElse: () => SettingCategoriesModel.fromMap(
              SettingDepartmentModel.staticToJsonID()),
        ).CategoriesAr ??
        '';

    _CategoriesSelected.text = selectedCategory.toString();

    checkStatus();
    // checkStatusElement();
  }

  List<Widget> ListFieldWidget = [];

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
    int lenghtImage = coreMainModelFromData.ListMedia?.where(
            (element) => element.ViewerType == 'Image').toList().length ??
        0;
    int lenghtReels = coreMainModelFromData.ListMedia?.where(
            (element) => element.ViewerType == 'Reels').toList().length ??
        0;
    if (keyFS.currentState!.validate() &&
        lenghtReels == 1 &&
        lenghtImage == 1) {
      // && checkField
      statusButtonColor = 2;
    } else {
      statusButtonColor = 1;
    }
    setState(() {});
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
    if (ListMediaForRemove.length > 0) {
      coreMainModelFromData.ListMedia!.addAll(ListMediaForRemove.toList());
    }
    print('dispose');
    super.dispose();
//
  }

  /*
    List<SearchDynModel>? textExpr = [];
    SearchDynModel sdm1 = addToTextExpr(
      nameF: CoreMainModel.JustReelFN(),
      typeF: 'boolean',
      haveRange: false,
      opr1: '=',
      valueF1: true,
      opr2: '',
      valueF2: '',
    );
    // bool showAction=false;
    String role = myUsersApp_Provider.userApp.role.toString();
    String idOwnerUser = role == 'store'
        ? myUsersApp_Provider.userApp.StoreID.toString()
        : myUsersApp_Provider.userApp.id.toString();
    String nameF =  role == 'store' ? CoreMainModel.StoreIdFN() : CoreMainModel.UserIdFN();
    // String idOwnerCore = role=='store'?coreMainModel.StoreID.toString():coreMainModel.UserId.toString();
    // if(idOwnerCore==idOwnerUser){
    //   showAction=true;
    // }
    SearchDynModel sdm2 = addToTextExpr(
      nameF: nameF,
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: idOwnerUser,
      opr2: '',
      valueF2: '',
    );

    textExpr.removeWhere((element) => element.nameF == CoreMainModel.JustReelFN());
    textExpr.removeWhere((element) => element.nameF == nameF);
    print(sdm1);
    print(sdm2);

    textExpr.add(sdm1);
    textExpr.add(sdm2);

    // gRefreshWidget_providerProv.get_MylReelsInCoreMainModel(token, 0, 30,textExpr);
    List<CoreMainModel> _MyLReelsInCoreMainModel=[];
    List<CoreMainModel> lReelsInCoreMainModelTmp =  await CentralGetCOREWithTypeFilter().getMyShortsData(token, 0, 30,textExpr);
    print('CentralGetCOREWithTypeFilter');
    print('${lReelsInCoreMainModelTmp.length}');
    if(lReelsInCoreMainModelTmp.length>0){
      _MyLReelsInCoreMainModel =   lReelsInCoreMainModelTmp.toList();
      _MyLReelsInCoreMainModel.forEach((elementReels){
        print('idStringOFCore');
        print(idStringOFCore);
        print(elementReels.id.toString());
        elementReels.AddEditMode=2;
        elementReels.ListMedia!.forEach((elementReelsMiedia){
          print(elementReelsMiedia.MediaPath!.filename);
          elementReelsMiedia.AddEditMode=2;
        });
      });
    }else{
      _MyLReelsInCoreMainModel = [];
    }
   */
  Future<void> getDataMyShort(
      String token, String AddEditStr, String idStringOFCore) async {
    if (AddEditStr == 'Edit') {
      print('InEdit');

      final _gStoreListManagement =
          Provider.of<GStoreListManagement_provider>(context, listen: false);
      if ((myUsersApp_Provider.userApp.StoreID.toString() ==
              _gStoreListManagement.storesModelOfJuhaProfile.id.toString()) ||
          (myUsersApp_Provider.userApp.id.toString() ==
              _gStoreListManagement.userOfJuhaProfile.id.toString())) {
        print('updateItem Edit');
        gCoreMainProvider.updateItem(
            context, 'reelsProfile', coreMainModelFromData);
      }
      gRefreshWidget_providerProv.updateItemFromProfile(
          context, idStringOFCore, coreMainModelFromData);
    } else if (AddEditStr == 'Add') {
      CoreMainModel coreMainModelForUpdateProfileAdd =
          generalProvider.coreMainModel;

      final _gStoreListManagement =
          Provider.of<GStoreListManagement_provider>(context, listen: false);
      if (myUsersApp_Provider.userApp.StoreID.toString() ==
              _gStoreListManagement.storesModelOfJuhaProfile.id.toString() ||
          myUsersApp_Provider.userApp.id.toString() ==
              _gStoreListManagement.userOfJuhaProfile.id.toString()) {
        gCoreMainProvider.addItem(
            context, 'reelsProfile', coreMainModelForUpdateProfileAdd);
        gRefreshWidget_providerProv
            .set_ItemToReelsInCoreMainModel(coreMainModelForUpdateProfileAdd);
      }
    }
  }

  List<Widget> get BuildDepartmentWid {
    List<Widget> LWb = [];
    // ListDepartment.length>0?
    ListDepartment.forEach((element) {
      // print(element.AssetsImg.toString());
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _DepartmentSelected.text = element.DepartmentAr.toString();
            coreMainModelFromData.DepartmentId = element.Department;
            ListCategories =
                gSpecialLocalDataProvider.ListSettingCategoriesModel.where(
                    (Categorie) =>
                        Categorie.DepartmentId.toString().trim() ==
                        coreMainModelFromData.DepartmentId).toList();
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
    // :
    //
    // ;
    return LWb;
  }

  List<Widget> get BuildCategoriesWid {
    print('BuildCategoriesWid');
    print(ListCategories.length.toString());
    List<Widget> LWb = [];
    ListCategories.forEach((element) {
      // print(element.AssetsImg.toString());
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _CategoriesSelected.text = element.CategoriesAr.toString();
            coreMainModelFromData.CategoryId = element.Categories;
            print(coreMainModelFromData.ShowPrice);
            Navigator.pop(context);
          });
        },
        child: MyCategoryContainer(
            text: element.CategoriesAr.toString(),
            itsSelect: element.CategoriesAr.toString() ==
                _CategoriesSelected.text.toString(),
            icon: element.CategoriesLogoMain!.filename.toString(),
            token: myUsersApp_Provider.userApp.token.toString()),
      );
      LWb.add(Wb);
    });
    return LWb;
  }

  int statusButtonColor = 0;
  String statusofBackOffice(String stringOfStatus) {
    String strRet = '';
    switch (stringOfStatus) {
      case 'accept':
        strRet = 'موافقة ';
        break;
      case 'reject':
        strRet = 'رفض : ';
        break;
      case 'pending':
        strRet = 'انتظار : ';
        break;
      default:
        strRet = 'غير محدد';
    }
    return strRet;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "قالب رييلز",
          style: TextStyle(
              color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
        ),
        actions: [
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
            print('from form ${keyFS.currentState!.validate()}');

            coreMainModelFromData.Title = _CoreTitle.text;
            if (AddEditMode == 1) {
              // storeModel.photoF = generalProvider.storesModel.photoF;
            }
            globalKeyStatusForm_Provider
                .setKeyFormStateGK(checkStatusElement());
            generalProvider.setViewCoreMainModelAddEdit(
                AddEditMode, coreMainModelFromData);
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
                label: "",
                onTap: () {
                  // showModalBottomSheet(
                  //   isDismissible: true,
                  //   shape: RoundedRectangleBorder(
                  //     borderRadius: BorderRadius.circular(20.0),
                  //   ),
                  //   context: context,
                  //   builder: (context) {
                  //     return FractionallySizedBox(
                  //       heightFactor: 0.8,
                  //       child: Wrap(
                  //         alignment: WrapAlignment.center,
                  //         children: [
                  //           Container(
                  //             margin: const EdgeInsets.symmetric(vertical: 5),
                  //             width: 30,
                  //             height: 5,
                  //             decoration: BoxDecoration(
                  //                 color: Colors.grey,
                  //                 borderRadius: BorderRadius.circular(10)),
                  //           ),
                  //           Row(
                  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //             children: [
                  //               SizedBox(
                  //                 width:
                  //                 MediaQuery.of(context).size.width * 0.10,
                  //               ),
                  //               const Text(
                  //                 "مالذي ترغب بعرضه",
                  //                 style: TextStyle(
                  //                     fontWeight: FontWeight.bold,
                  //                     fontSize: 16),
                  //               ),
                  //               IconButton(
                  //                   onPressed: () {
                  //                     Navigator.pop(context);
                  //                   },
                  //                   icon:
                  //                   const Icon(Icons.arrow_forward_rounded))
                  //             ],
                  //           ),
                  //           const Divider(
                  //             thickness: 1,
                  //           ),
                  //           const SizedBox(
                  //             height: 32,
                  //           ),
                  //           Column(
                  //             crossAxisAlignment: CrossAxisAlignment.center,
                  //             mainAxisAlignment: MainAxisAlignment.center,
                  //             children:BuildDepartmentWid,
                  //           ),
                  //           Container(
                  //             height: MediaQuery.of(context).size.height * 0.4,
                  //           ),
                  //
                  //
                  //         ],
                  //       ),
                  //     );
                  //   },
                  //   isScrollControlled: true,
                  // );
                },
              ),

              //الفرعي Categories
              TextFieldContainerGPT(
                  inputType: 'String',
                  maxLines: 1,
                  maxLength: 80,
                  title: "القسم الفرعي",
                  isReadOnly: true,
                  controller: _CategoriesSelected,
                  label: "القسم الفرعي",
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
                                    "مالذي ترغب بعرضه",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon: const Icon(
                                          Icons.arrow_forward_rounded))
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
                                children: BuildCategoriesWid,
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

              //الوصف
              TextFieldContainerGPT(
                  inputType: 'String',
                  maxLines: 1,
                  title: "العنوان",
                  isReadOnly: true,
                  controller: _CoreTitle,
                  label: 'عنوان المقطع',
                  isRequired: true,
                  maxLength: 100, // Add this line here as well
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
                                    "وصف المقطع",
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
                                      maxLines: 1,
                                      maxLength: 100,
                                      title: "وصف المقطع",
                                      isReadOnly: false,
                                      controller: _CoreTitle,
                                      label: 'وصف مقطع الريليز',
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
                  length_media: 2,
                  coreMainModelFormData: coreMainModelFromData,
                  onClear: (CoreMediaTable coreMediaTable) async {
                    await RemoveMediaFromWidget(coreMediaTable);
                  }),
              Row(
                children: [
                  InkWell(
                      onTap: () async {
                        bool granted =
                            await PermissionHelper.requestPhotosPermission(
                                context);
                        if (granted) {
                          int lenghtImg = coreMainModelFromData.ListMedia!
                              .where((element) => element.ViewerType == 'Image')
                              .toList()
                              .length;
                          if (lenghtImg == 0)
                            MypickImage(context, 'Image', 'Image');
                          checkStatusElement();
                        } else {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => PermissionAndroidPage()));
                        }
                      },
                      child: AddImageButtons(
                        lengthType: coreMainModelFromData.ListMedia!
                            .where((element) => element.ViewerType == 'Image')
                            .toList()
                            .length,
                      )),
                  InkWell(
                      onTap: () async {
                        bool granted =
                            await PermissionHelper.requestPhotosPermission(
                                context);
                        if (granted) {
                          if (coreMainModelFromData.ListMedia!
                                  .where((element) =>
                                      element.ViewerType == 'Reels')
                                  .toList()
                                  .length ==
                              0) MypickImage(context, 'Video', 'Reels');
                          checkStatusElement();
                        } else {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => PermissionAndroidPage()));
                        }
                      },
                      child: AddReelsButtons(
                        lengthType: coreMainModelFromData.ListMedia!
                            .where((element) => element.ViewerType == 'Reels')
                            .toList()
                            .length,
                      )),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Text('قم باختيار صور تكون واجهة للريليز '),
                  ),
                ],
              ),

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: Colors.blue, width: 1.2), // Adds a border
                      borderRadius:
                          BorderRadius.circular(12), // Rounded corners
                      color: coreMainModelFromData.ActionBackOffice
                                  .toString() ==
                              'accept'
                          ? Colors.green
                          : coreMainModelFromData.ActionBackOffice.toString() ==
                                  'pending'
                              ? Colors.amber
                              : Colors.redAccent,
                    ),
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            statusofBackOffice(coreMainModelFromData
                                    .ActionBackOffice.toString()
                                .toLowerCase()),
                            maxLines: 1,
                            overflow: TextOverflow
                                .ellipsis, // Use ellipsis for better truncation
                            softWrap: false,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            coreMainModelFromData.ActionBackOffice.toString() ==
                                    'pending'
                                ? coreMainModelFromData.AddEditMode == 1
                                    ? 'سيتم نشره ومراجعته من قبل مشرف النظام'
                                    : 'بانتظار موافقة ادارة التطبيق'
                                : coreMainModelFromData.ActionBOMessage
                                    .toString(),
                            maxLines:
                                1, // Ensures the text does not exceed one line
                            overflow: TextOverflow
                                .ellipsis, // Use ellipsis for better truncation
                            softWrap: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Row(
              //   mainAxisAlignment: MainAxisAlignment.end,
              //   children: [
              //     Padding(
              //       padding: const EdgeInsets.symmetric(horizontal: 18.0),
              //       child: Text('قم باختيار صور تكون وتجهة للريليز Cover'),
              //     ),
              //   ],
              // ),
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
  Future MypickImage(
      BuildContext context, String MediaType, String ViewerType) async {
    setState(() {
      loaderTest = 1;
    });
    print('loaderTest 1');
    print(DateTime.now());
    print(loaderTest);
    late var pickedFile;

    try {
      if (MediaType == 'Video') {
        pickedFile =
            await picker.pickVideo(source: ImageSource.gallery); //panorama
      } else {
        if (ViewerType == 'Panorama') {
          pickedFile =
              await picker.pickImage(source: ImageSource.gallery); //panorama
        } else {
          pickedFile = await picker.pickImage(
              source: ImageSource.gallery,
              imageQuality: 100, // To set quality of images
              maxHeight:
                  1280, // To set maxheight of images that you want in your app
              maxWidth: 1280); //panorama
        }
      }

      if (pickedFile != null) {
        setState(() {
          loaderTest = 2;
        });
        _showOverlay();
        if (MediaType == 'Image' && ViewerType == 'Image') {
          final MetaDataModel metaDataModel =
              await getImageMetadata(context, pickedFile.path);
          if (metaDataModel.checkAspectRatio == 1) {
            await selectedMedia(
                context, MediaType, ViewerType, pickedFile.path, metaDataModel);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('بعض الصور غير صحيحة')));
          }
        } else if (ViewerType == 'Panorama') {
          ///add check
          final MetaDataModel metaDataModel =
              await getImageMetadata(context, pickedFile.path);
          if (metaDataModel.checkAspectRatio == 2) {
            await selectedMedia(
                context, MediaType, ViewerType, pickedFile.path, metaDataModel);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('الصورة ليست بانوراما')));
          }
        } else {
          final MetaDataModel metaDataModel =
              await getVideoMetadata(pickedFile.path);

          if (metaDataModel.checkAspectRatio == 0) return;

          if (ViewerType == 'Video' && metaDataModel.checkAspectRatio != 1) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('لم تقم باختيار فديو')));
            return;
          }
          if (ViewerType == 'Reels' && metaDataModel.checkAspectRatio != 2) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('لم تقم باختيار رييلز')));
            return;
          }
          await selectedMedia(
              context, MediaType, ViewerType, pickedFile.path, metaDataModel);
        }
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('لم تقم باختيار شئ')));
      }
    } catch (exp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(exp.toString())));
    } finally {
      setState(() {
        loaderTest = 0;
      });
      _removeOverlay();
      checkStatusElement();
    }
  }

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
      // if(AddEditMode==1) {
      coreMediaTable.photoF = _photo;
      coreMediaTable.AddEditMode = 1;
      coreMainModelFromData.ListMedia!.add(coreMediaTable);

      // }else{
      if (AddEditMode == 2) {
        // coreMediaTable.photoF = null;
        // coreMediaTable.AddEditMode = 1;

        lImageDataToSendToServer.add({
          "blop": coreMediaTable.MediaPath!.mainBase64,
          "blopthumbnail": coreMediaTable.MediaPath!.thumbnailBase64,
          "filename": coreMediaTable.MediaPath!.filename,
          "mime": coreMediaTable.MediaPath!.mime,
          "filesize": coreMediaTable.MediaPath!.filesize,
          "ViewerType": coreMediaTable.ViewerType,
          'coreornot': true
        });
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

  List<CoreMediaTable> ListMediaForRemove = [];
  List<Map<String, dynamic>> lImageDataToSendToServer = [];
  RemoveMediaFromWidget(CoreMediaTable coreMediaTable) {
    try {
      setState(() {
        loaderTest = 2;
      });

      lImageDataToSendToServer.removeWhere((ImgData) =>
          coreMediaTable.MediaPath!.filename.toString() ==
          ImgData['filename'].toString());
      //     .forEach((ImgData) async {
      //   CoreMediaTable coreMediaTable = coreMainModelFromData.ListMedia!.firstWhere((test)=>test.MediaPath!.filename.toString() == ImgData['filename'].toString(),orElse: ()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID()));
      // });
      if (coreMediaTable.AddEditMode == 2) {
        ListMediaForRemove.add(coreMediaTable);
      }
      // bool itsRemove = coreMainModelFromData.ListMedia!.remove(coreMediaTable);
      coreMainModelFromData.ListMedia!.removeWhere((ImgDataC) =>
          coreMediaTable.MediaPath!.filename.toString() ==
          ImgDataC.MediaPath!.filename.toString());
    } catch (exp) {
      print(exp.toString());
    } finally {
      checkStatusElement();
      setState(() {
        loaderTest = 0;
      });
    }
  } //end remove media from widget

  Future<void> RemoveMediaFromServer() async {
    print('remove from serve');
    bool IsRemove = false;
    ListMediaForRemove.forEach((coreMediaTableElement) async {
      List<String> lImagePath = [];
      lImagePath.add(coreMediaTableElement.MediaPath!.filename.toString());
      IsRemove = await mDbBasicInfoFun.removeElementsToDocFun(
          CoreMainModel.staticNameCollection(),
          coreMainModelFromData.id.toString(),
          CoreMainModel.ListMediaFN(),
          coreMediaTableElement.toJsonID(),
          token,
          lImagePath,
          context,
          2);
    });
// bool IsRemoveList = coreMainModelFromData.ListMedia!.remove(coreMediaTable);

    if (IsRemove) {
      ListMediaForRemove.forEach((action) {
        print(action.MediaPath!.filename);
        coreMainModelFromData.ListMedia!.removeWhere((ImgDataC) =>
            action.MediaPath!.filename.toString() ==
            ImgDataC.MediaPath!.filename.toString());
      });
      ListMediaForRemove.clear();
      // checkStatusElement();
    }

    // coreMainModelFromData.ListMedia.removeWhere(test)
    // generalProvider.setViewCoreMainModelEdit(AddEditMode, coreMainModelFromData,CoreMainModel.fromMap(coreMainModelFromData.toJsonID()));
    // ListMediaForRemove.clear();
  }

  Future<void> SendNewImageToServer(String msg) async {
    print(msg);
    try {
      setState(() {
        loaderTest = 2;
      });

      lImageDataToSendToServer.forEach((ImgData) async {
        //filename
        CoreMediaTable coreMediaTable = coreMainModelFromData.ListMedia!
            .firstWhere(
                (test) =>
                    test.MediaPath!.filename.toString() ==
                    ImgData['filename'].toString(),
                orElse: () =>
                    CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID()));
        bool IsAdded = false;
        if (coreMediaTable.id.toString().isNotEmpty)
          IsAdded = await mDbBasicInfoFun.addElementsToDocFun(
              CoreMainModel.staticNameCollection(),
              coreMainModelFromData.id.toString(),
              CoreMainModel.ListMediaFN(),
              coreMediaTable.toJsonID(),
              token,
              [ImgData],
              context,
              2);
        if (IsAdded) {
          coreMediaTable.AddEditMode = 2;
          lImageDataToSendToServer.forEach((action) {
            print(action['filename']);
          });
          coreMainModelFromData.ListMedia!.add(coreMediaTable);
          // gCoreMainProvider.updateItem(context,pageKey, coreMainModelFromData);
        }
      });

      lImageDataToSendToServer.clear();
      // generalProvider.setViewCoreMainModelEdit(AddEditMode, coreMainModelFromData,CoreMainModel.fromMap(coreMainModelFromData.toJsonID()));
    } catch (exp) {
      print(exp.toString());
    } finally {
      setState(() {
        loaderTest = 0;
      });
      lImageDataToSendToServer.clear();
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

  MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  bool beginSave = false;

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
            .getValueInfoForFullText(context, 'core', coreMainModelFromData,
                gSpecialLocalDataProvider);
        print('FullText');
        print(coreMainModelFromData.FullText);
        Map<String, dynamic> objRet =
            await mDbBasicInfoFun.addAnyDocWithRetObjFun(
                CoreMainModel.staticNameCollection(),
                coreMainModelFromData.toJson(),
                myUsersApp_Provider.userApp.token.toString(),
                listImage,
                context,
                2);
        if (objRet['id'] != null && objRet['id'].toString().isNotEmpty) {
          CoreMainModel coreMainModelreturn = CoreMainModel.fromMap(objRet);
          coreMainModelreturn.AddEditMode = 2;
          for (int j = 0; j < coreMainModelreturn.ListMedia!.length; ++j) {
            coreMainModelreturn.ListMedia![j].AddEditMode = 2;
          }
          //gCoreMainProvider.addItem(context,  coreMainModelreturn);
        }
        Provider.of<CountAllTypeProvider>(context, listen: false)
            .addRemoveReels(context, 1);

        print('end save');
        await getDataMyShort(token, 'Add', objRet['id']);
      } else {
        setState(() {
          beginSave = true;
        });
        print('beginEdit coreMainModelFromData');

        coreMainModelFromData.FullText = CentralGetCOREWithTypeFilter()
            .getValueInfoForFullText(context, 'core', coreMainModelFromData,
                gSpecialLocalDataProvider);

        await mDbBasicInfoFun.updateDocFun(
            CoreMainModel.staticNameCollection(),
            coreMainModelFromData.id.toString(),
            coreMainModelFromData.toJsonWithoutElements(),
            myUsersApp_Provider.userApp.token.toString(),
            context);

        if (ListMediaForRemove.length > 0 &&
            lImageDataToSendToServer.length > 0) {
          //ListMediaForRemove
          // lImageDataToSendToServer
          await RemoveMediaFromServer();
          await SendNewImageToServer('Send to server after delete');
          await getDataMyShort(
              token, 'Edit', coreMainModelFromData.id.toString());
        }

        setState(() {
          beginSave = false;
        });
      }
    } catch (exp) {
      print(exp.toString());
      print('error');
    } finally {
      await Future.delayed(Duration(microseconds: 500));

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

class AddReelsButtons extends StatelessWidget {
  final int lengthType;
  const AddReelsButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: (MediaQuery.of(context).size.width / 2) - 24,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              end: Alignment(-0.99, -0.11),
              begin: Alignment(0.99, 0.11),
              colors: [
                Color(0xFFFE6267),
                Color(0xFFDF0C7A),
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
                '${lengthType} ريلز ',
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
                  ImageLinksConstant.recordIcon,
                  color: Colors.white,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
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
          width: (MediaQuery.of(context).size.width / 2) - 24,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: ShapeDecoration(
            color: Colors.black,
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
                  ImageLinksConstant.addImageslist,
                  color: Colors.green,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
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
