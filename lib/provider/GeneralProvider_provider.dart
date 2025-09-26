import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';

import 'package:flutter/material.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/model/OrganizationModel.dart';
import 'package:juhacar/model/generateMOd/MainTableModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/ATypePropertyModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/BannerItemModel.dart';
import 'package:juhacar/model/juhacarModels/BubbleItemModel.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/juhacarModels/HierarchyPropertyModel.dart';
import 'package:juhacar/model/juhacarModels/MainTableFeedback.dart';
import 'package:juhacar/model/juhacarModels/MyVehicleModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:flutter/widgets.dart';
import 'package:juhacar/model/juhacarModels/UserFeedbackOnCore.dart';

class GeneralProvider_provider extends ChangeNotifier {
  String _searchToken = "";

  String get SearchToken => _searchToken;

  setSerchToken(String st) {
    this._searchToken = st;
    notifyListeners();
  }

  int _Max_OrganizationModel = 1;

  int get Max_OrganizationModel => _Max_OrganizationModel;

  setMax_OrganizationModel(int max) {
    this._Max_OrganizationModel = max;
    notifyListeners();
  }

  int _viewOrganizationModelAddEdit = 0;

  int get viewOrganizationModelAddEdit => _viewOrganizationModelAddEdit;

  int _gridListViewOrganizationModel = 1;

  int get gridListViewOrganizationModel => _gridListViewOrganizationModel;

  OrganizationModel _OrganizationModel =
      new OrganizationModel.fromMapID('', OrganizationModel.staticToJsonID());

  OrganizationModel get organizationModel => _OrganizationModel;

  setViewOrganizationModelAddEdit(int v, OrganizationModel organizationModel) {
    this._viewOrganizationModelAddEdit = v;
    this._OrganizationModel = organizationModel;
    notifyListeners();
  }

  setOrganizationModel(OrganizationModel organizationModel) {
    this._OrganizationModel = organizationModel;
    notifyListeners();
  }

  setgridListViewOrganizationModel(int gridListViewOrganizationModel) {
    this._gridListViewOrganizationModel = gridListViewOrganizationModel;
    notifyListeners();
  }

  deleteOrganizationModel(OrganizationModel organizationModel, String token,
      BuildContext context) async {
    this._OrganizationModel = organizationModel;
    this._OrganizationModel.isBusyForDelete = true;
    notifyListeners();

    // await FirebaseStorage.instance.refFromURL(organizationModel.logoOrganization.toString()).delete();
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(OrganizationModel.staticNameCollection())
    //     .doc(organizationModel.id)
    //     .delete();
    MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();

    List<String> listimage = [];
    await basicInfoFun.deleteDocFun(OrganizationModel.staticNameCollection(),
        organizationModel.id.toString(), token, listimage, context);

    this._OrganizationModel =
        new OrganizationModel.fromMapID('', OrganizationModel.staticToJsonID());
    notifyListeners();
  }

  getNodeOrganizationModel(
      OrganizationModel organizationModel, bool isBusyForDelete) async {
    this._OrganizationModel = organizationModel;
    this._OrganizationModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

  //  import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';

// begin AValuePropertyForAllAppModel

  int _Max_AValuePropertyForAllAppModel = 1;

  int get Max_AValuePropertyForAllAppModel => _Max_AValuePropertyForAllAppModel;

  setMax_AValuePropertyForAllAppModel(int max) {
    this._Max_AValuePropertyForAllAppModel = max;
    notifyListeners();
  }

  int _viewAValuePropertyForAllAppModelAddEdit = 0;

  int get viewAValuePropertyForAllAppModelAddEdit =>
      _viewAValuePropertyForAllAppModelAddEdit;

  int _gridListViewAValuePropertyForAllAppModel = 1;

  int get gridListViewAValuePropertyForAllAppModel =>
      _gridListViewAValuePropertyForAllAppModel;

  AValuePropertyForAllAppModel _AValuePropertyForAllAppModel =
      new AValuePropertyForAllAppModel.fromMapID(
          '', AValuePropertyForAllAppModel.staticToJsonID());

  AValuePropertyForAllAppModel get aValuePropertyForAllAppModel =>
      _AValuePropertyForAllAppModel;

  setViewAValuePropertyForAllAppModelAddEdit(
      int v, AValuePropertyForAllAppModel aValuePropertyForAllAppModel) {
    this._viewAValuePropertyForAllAppModelAddEdit = v;
    this._AValuePropertyForAllAppModel = aValuePropertyForAllAppModel;
    notifyListeners();
  }

  setAValuePropertyForAllAppModel(
      AValuePropertyForAllAppModel aValuePropertyForAllAppModel) {
    this._AValuePropertyForAllAppModel = aValuePropertyForAllAppModel;
    notifyListeners();
  }

  setgridListViewAValuePropertyForAllAppModel(
      int gridListViewAValuePropertyForAllAppModel) {
    this._gridListViewAValuePropertyForAllAppModel =
        gridListViewAValuePropertyForAllAppModel;
    notifyListeners();
  }

  deleteAValuePropertyForAllAppModel(
      AValuePropertyForAllAppModel aValuePropertyForAllAppModel) async {
    this._AValuePropertyForAllAppModel = aValuePropertyForAllAppModel;
    this._AValuePropertyForAllAppModel.isBusyForDelete = true;
    notifyListeners();

    // this._AValuePropertyForAllAppModel.AValueLogo!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    //
    //
    // await FirebaseStorage.instance.refFromURL(aValuePropertyForAllAppModel.AValueLogo.toString()).delete();
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(AValuePropertyForAllAppModel.staticNameCollection())
    //     .doc(aValuePropertyForAllAppModel.id)
    //     .delete();

    this._AValuePropertyForAllAppModel =
        new AValuePropertyForAllAppModel.fromMapID(
            '', AValuePropertyForAllAppModel.staticToJsonID());
    notifyListeners();
  }

  putAValueLogoFromList(String elementUrl) async {
    // this._AValuePropertyForAllAppModel.AValueLogo!.add(elementUrl);
    //
    // if (_viewAValuePropertyForAllAppModelAddEdit != 1) {
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       AValuePropertyForAllAppModel.staticNameCollection(),
    //       this._AValuePropertyForAllAppModel.id,
    //       {'AValueLogo': this._AValuePropertyForAllAppModel.AValueLogo!});
    // }

    notifyListeners();
  }

  deleteAValueLogoFromList(String elementUrl) async {
    // this._AValuePropertyForAllAppModel.AValueLogo!.removeAt(this
    //     ._AValuePropertyForAllAppModel
    //     .AValueLogo!
    //     .indexWhere((element) => element == elementUrl));

    // if (_viewAValuePropertyForAllAppModelAddEdit != 1) {
    //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       AValuePropertyForAllAppModel.staticNameCollection(),
    //       this._AValuePropertyForAllAppModel.id,
    //       {'AValueLogo': this._AValuePropertyForAllAppModel.AValueLogo!});
    // }

    notifyListeners();
  }

  getNodeAValuePropertyForAllAppModel(
      AValuePropertyForAllAppModel aValuePropertyForAllAppModel,
      bool isBusyForDelete) async {
    this._AValuePropertyForAllAppModel = aValuePropertyForAllAppModel;
    this._AValuePropertyForAllAppModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end AValuePropertyForAllAppModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';

// begin ATitlePropertyForAllAppModel

  int _Max_ATitlePropertyForAllAppModel = 1;

  int get Max_ATitlePropertyForAllAppModel => _Max_ATitlePropertyForAllAppModel;

  setMax_ATitlePropertyForAllAppModel(int max) {
    this._Max_ATitlePropertyForAllAppModel = max;
    notifyListeners();
  }

  int _viewATitlePropertyForAllAppModelAddEdit = 0;

  int get viewATitlePropertyForAllAppModelAddEdit =>
      _viewATitlePropertyForAllAppModelAddEdit;

  int _gridListViewATitlePropertyForAllAppModel = 1;

  int get gridListViewATitlePropertyForAllAppModel =>
      _gridListViewATitlePropertyForAllAppModel;

  ATitlePropertyForAllAppModel _ATitlePropertyForAllAppModel =
      new ATitlePropertyForAllAppModel.fromMapID(
          '', ATitlePropertyForAllAppModel.staticToJsonID());

  ATitlePropertyForAllAppModel get aTitlePropertyForAllAppModel =>
      _ATitlePropertyForAllAppModel;

  setViewATitlePropertyForAllAppModelAddEdit(
      int v, ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel) {
    this._viewATitlePropertyForAllAppModelAddEdit = v;
    this._ATitlePropertyForAllAppModel = aTitlePropertyForAllAppModel;
    notifyListeners();
  }

  setViewATitleWithValuePropertyForAllAppModelAddEdit(
      int v,
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel,
      AValuePropertyForAllAppModel aValuePropertyForAllAppModel) {
    this._viewATitlePropertyForAllAppModelAddEdit = v;
    this._ATitlePropertyForAllAppModel = aTitlePropertyForAllAppModel;
    this._AValuePropertyForAllAppModel = aValuePropertyForAllAppModel;
    notifyListeners();
  }

  setATitlePropertyForAllAppModel(
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel) {
    this._ATitlePropertyForAllAppModel = aTitlePropertyForAllAppModel;
    notifyListeners();
  }

  setgridListViewATitlePropertyForAllAppModel(
      int gridListViewATitlePropertyForAllAppModel) {
    this._gridListViewATitlePropertyForAllAppModel =
        gridListViewATitlePropertyForAllAppModel;
    notifyListeners();
  }

  deleteATitlePropertyForAllAppModel(
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel) async {
    this._ATitlePropertyForAllAppModel = aTitlePropertyForAllAppModel;
    this._ATitlePropertyForAllAppModel.isBusyForDelete = true;
    notifyListeners();

    // this._ATitlePropertyForAllAppModel.ATitlePropertyLogo!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    //
    //
    // await FirebaseStorage.instance.refFromURL(aTitlePropertyForAllAppModel.ATitlePropertyLogo.toString()).delete();
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(ATitlePropertyForAllAppModel.staticNameCollection())
    //     .doc(aTitlePropertyForAllAppModel.id)
    //     .delete();

    this._ATitlePropertyForAllAppModel =
        new ATitlePropertyForAllAppModel.fromMapID(
            '', ATitlePropertyForAllAppModel.staticToJsonID());
    notifyListeners();
  }

  putATitlePropertyLogoFromList(String elementUrl) async {
    // this._ATitlePropertyForAllAppModel.ATitlePropertyLogo!.add(elementUrl);
    //
    // if (_viewATitlePropertyForAllAppModelAddEdit != 1) {
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       ATitlePropertyForAllAppModel.staticNameCollection(),
    //       this._ATitlePropertyForAllAppModel.id,
    //       {'ATitlePropertyLogo': this._ATitlePropertyForAllAppModel.ATitlePropertyLogo!});
    // }

    notifyListeners();
  }

  deleteATitlePropertyLogoFromList(String elementUrl) async {
    // this._ATitlePropertyForAllAppModel.ATitlePropertyLogo!.removeAt(this
    //     ._ATitlePropertyForAllAppModel
    //     .ATitlePropertyLogo!
    //     .indexWhere((element) => element == elementUrl));
    //
    // if (_viewATitlePropertyForAllAppModelAddEdit != 1) {
    //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       ATitlePropertyForAllAppModel.staticNameCollection(),
    //       this._ATitlePropertyForAllAppModel.id,
    //       {'ATitlePropertyLogo': this._ATitlePropertyForAllAppModel.ATitlePropertyLogo!});
    // }

    notifyListeners();
  }

  getNodeATitlePropertyForAllAppModel(
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel,
      bool isBusyForDelete) async {
    this._ATitlePropertyForAllAppModel = aTitlePropertyForAllAppModel;
    this._ATitlePropertyForAllAppModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end ATitlePropertyForAllAppModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

// begin MyVehicleModel

  int _Max_MyVehicleModel = 1;

  int get Max_MyVehicleModel => _Max_MyVehicleModel;

  setMax_MyVehicleModel(int max) {
    this._Max_MyVehicleModel = max;
    notifyListeners();
  }

  int _viewMyVehicleModelAddEdit = 0;

  int get viewMyVehicleModelAddEdit => _viewMyVehicleModelAddEdit;

  int _gridListViewMyVehicleModel = 1;

  int get gridListViewMyVehicleModel => _gridListViewMyVehicleModel;

  MyVehicleModel _MyVehicleModel =
      new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID());

  MyVehicleModel get myVehicleModel => _MyVehicleModel;

  setViewMyVehicleModelAddEdit(int v, MyVehicleModel myVehicleModel) {
    this._viewMyVehicleModelAddEdit = v;
    this._MyVehicleModel = myVehicleModel;
    notifyListeners();
  }

  setMyVehicleModel(MyVehicleModel myVehicleModel) {
    this._MyVehicleModel = myVehicleModel;
    notifyListeners();
  }

  setgridListViewMyVehicleModel(int gridListViewMyVehicleModel) {
    this._gridListViewMyVehicleModel = gridListViewMyVehicleModel;
    notifyListeners();
  }

  deleteMyVehicleModel(MyVehicleModel myVehicleModel) async {
    this._MyVehicleModel = myVehicleModel;
    this._MyVehicleModel.isBusyForDelete = true;
    notifyListeners();

    // this._MyVehicleModel.GalleryOfImages!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    //
    //
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(MyVehicleModel.staticNameCollection())
    //     .doc(myVehicleModel.id)
    //     .delete();

    this._MyVehicleModel =
        new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID());
    notifyListeners();
  }

  putGalleryOfImagesFromList(String elementUrl) async {
    // this._MyVehicleModel.GalleryOfImages!.add(elementUrl);

    // if (_viewMyVehicleModelAddEdit != 1) {
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       MyVehicleModel.staticNameCollection(),
    //       this._MyVehicleModel.id,
    //       {'GalleryOfImages': this._MyVehicleModel.GalleryOfImages!});
    // }

    notifyListeners();
  }

  deleteGalleryOfImagesFromList(String elementUrl) async {
    this._MyVehicleModel.GalleryOfImages!.removeAt(this
        ._MyVehicleModel
        .GalleryOfImages!
        .indexWhere((element) => element == elementUrl));

    // if (_viewMyVehicleModelAddEdit != 1) {
    //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       MyVehicleModel.staticNameCollection(),
    //       this._MyVehicleModel.id,
    //       {'GalleryOfImages': this._MyVehicleModel.GalleryOfImages!});
    // }

    notifyListeners();
  }

  getNodeMyVehicleModel(
      MyVehicleModel myVehicleModel, bool isBusyForDelete) async {
    this._MyVehicleModel = myVehicleModel;
    this._MyVehicleModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end MyVehicleModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */
// begin HierarchyPropertyModel

  int _Max_HierarchyPropertyModel = 1;

  int get Max_HierarchyPropertyModel => _Max_HierarchyPropertyModel;

  setMax_HierarchyPropertyModel(int max) {
    this._Max_HierarchyPropertyModel = max;
    notifyListeners();
  }

  int _viewHierarchyPropertyModelAddEdit = 0;

  int get viewHierarchyPropertyModelAddEdit =>
      _viewHierarchyPropertyModelAddEdit;

  int _gridListViewHierarchyPropertyModel = 1;

  int get gridListViewHierarchyPropertyModel =>
      _gridListViewHierarchyPropertyModel;

  HierarchyPropertyModel _HierarchyPropertyModel =
      new HierarchyPropertyModel.fromMapID(
          '', HierarchyPropertyModel.staticToJsonID());

  HierarchyPropertyModel get hierarchyPropertyModel => _HierarchyPropertyModel;

  List<HierarchyPropertyModel> _listHierarchyPropertyModel = [];

  List<HierarchyPropertyModel> get ListHierarchyPropertyModel =>
      _listHierarchyPropertyModel;

  setListHierarchyPropertyModel(
      List<HierarchyPropertyModel> _lHierarchyPropertyModel) {
    this._listHierarchyPropertyModel = _lHierarchyPropertyModel;
    notifyListeners();
  }

  setViewHierarchyPropertyModelAddEdit(
      int v, HierarchyPropertyModel hierarchyPropertyModel) {
    this._viewHierarchyPropertyModelAddEdit = v;
    this._HierarchyPropertyModel = hierarchyPropertyModel;
    notifyListeners();
  }

  setHierarchyPropertyModel(HierarchyPropertyModel hierarchyPropertyModel) {
    this._HierarchyPropertyModel = hierarchyPropertyModel;
    notifyListeners();
  }

  setgridListViewHierarchyPropertyModel(
      int gridListViewHierarchyPropertyModel) {
    this._gridListViewHierarchyPropertyModel =
        gridListViewHierarchyPropertyModel;
    notifyListeners();
  }

  deleteHierarchyPropertyModel(
      HierarchyPropertyModel hierarchyPropertyModel) async {
    this._HierarchyPropertyModel = hierarchyPropertyModel;
    this._HierarchyPropertyModel.isBusyForDelete = true;
    notifyListeners();

    // this._HierarchyPropertyModel.ImagePath!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    //
    //
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(HierarchyPropertyModel.staticNameCollection())
    //     .doc(hierarchyPropertyModel.id)
    //     .delete();

    this._HierarchyPropertyModel = new HierarchyPropertyModel.fromMapID(
        '', HierarchyPropertyModel.staticToJsonID());
    notifyListeners();
  }

  // putImagePathFromList(String elementUrl) async {
  //   this._HierarchyPropertyModel.ImagePath!.add(elementUrl);
  //   //
  //   // if (_viewHierarchyPropertyModelAddEdit != 1) {
  //   //   BasicInfoFun _basicInfo = new BasicInfoFun();
  //   //   await _basicInfo.UpdateDBColDocDat(
  //   //       HierarchyPropertyModel.staticNameCollection(),
  //   //       this._HierarchyPropertyModel.id,
  //   //       {'ImagePath': this._HierarchyPropertyModel.ImagePath!});
  //   // }
  //
  //   notifyListeners();
  //
  // }

  // deleteImagePathFromList(String elementUrl) async {
  //   this._HierarchyPropertyModel.ImagePath!.removeWhere((element) => element == this._HierarchyPropertyModel.ImagePath! ));
  //       // this._HierarchyPropertyModel
  //       // .ImagePath!
  //       // .indexWhere((element) => element == elementUrl));
  //
  //   // if (_viewHierarchyPropertyModelAddEdit != 1) {
  //   //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
  //   //   BasicInfoFun _basicInfo = new BasicInfoFun();
  //   //   await _basicInfo.UpdateDBColDocDat(
  //   //       HierarchyPropertyModel.staticNameCollection(),
  //   //       this._HierarchyPropertyModel.id,
  //   //       {'ImagePath': this._HierarchyPropertyModel.ImagePath!});
  //   // }
  //
  //   notifyListeners();
  // }

  getNodeHierarchyPropertyModel(HierarchyPropertyModel hierarchyPropertyModel,
      bool isBusyForDelete) async {
    this._HierarchyPropertyModel = hierarchyPropertyModel;
    this._HierarchyPropertyModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end HierarchyPropertyModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
//between link and AValue table

  List<ATitlePropertyForAllAppModel> _listAllATitlePropertyForAllAppModel = [];

  List<ATitlePropertyForAllAppModel> get ListAllATitlePropertyForAllAppModel =>
      _listAllATitlePropertyForAllAppModel;

  setListATitlePropertyForAllAppModelAddEdit(
      List<ATitlePropertyForAllAppModel> listATitlePropertyForAllAppModel) {
    this._listAllATitlePropertyForAllAppModel =
        listATitlePropertyForAllAppModel;
    notifyListeners();
  }

  List<AValuePropertyForAllAppModel> _listAllAValuePropertyForAllAppModel = [];

  List<AValuePropertyForAllAppModel> get ListAllAValuePropertyForAllAppModel =>
      _listAllAValuePropertyForAllAppModel;

  setListAValuePropertyForAllAppModelAddEdit(
      List<AValuePropertyForAllAppModel> listAValuePropertyForAllAppModel) {
    this._listAllAValuePropertyForAllAppModel =
        listAValuePropertyForAllAppModel;
    notifyListeners();
  }

  List<SubLinkModel> _listAllSubLinkModel = [];

  List<SubLinkModel> get ListAllSubLinkModel => _listAllSubLinkModel;

  setListSubLinkModelAddEdit(List<SubLinkModel> listSubLinkModel) {
    this._listAllSubLinkModel = listSubLinkModel;
    notifyListeners();
  }

// begin SubLinkModel

  int _Max_SubLinkModel = 1;

  int get Max_SubLinkModel => _Max_SubLinkModel;

  setMax_SubLinkModel(int max) {
    this._Max_SubLinkModel = max;
    notifyListeners();
  }

  int _viewSubLinkModelAddEdit = 0;

  int get viewSubLinkModelAddEdit => _viewSubLinkModelAddEdit;

  int _gridListViewSubLinkModel = 1;

  int get gridListViewSubLinkModel => _gridListViewSubLinkModel;

  SubLinkModel _SubLinkModel =
      new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());

  SubLinkModel get subLinkModel => _SubLinkModel;

  setViewSubLinkModelAddEdit(int v, SubLinkModel subLinkModel) {
    this._viewSubLinkModelAddEdit = v;
    this._SubLinkModel = subLinkModel;
    notifyListeners();
  }

  setSubLinkModel(SubLinkModel subLinkModel) {
    this._SubLinkModel = subLinkModel;
    notifyListeners();
  }

  setgridListViewSubLinkModel(int gridListViewSubLinkModel) {
    this._gridListViewSubLinkModel = gridListViewSubLinkModel;
    notifyListeners();
  }

  deleteSubLinkModel(SubLinkModel subLinkModel) async {
    this._SubLinkModel = subLinkModel;
    this._SubLinkModel.isBusyForDelete = true;
    notifyListeners();

    //
    //
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(SubLinkModel.staticNameCollection())
    //     .doc(subLinkModel.id)
    //     .delete();

    this._SubLinkModel =
        new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
    notifyListeners();
  }

  getNodeSubLinkModel(SubLinkModel subLinkModel, bool isBusyForDelete) async {
    this._SubLinkModel = subLinkModel;
    this._SubLinkModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end SubLinkModel

//  import 'package:juhacar/model/juhacarModels/ATypePropertyModel.dart';

// begin ATypePropertyModel

  int _Max_ATypePropertyModel = 1;

  int get Max_ATypePropertyModel => _Max_ATypePropertyModel;

  setMax_ATypePropertyModel(int max) {
    this._Max_ATypePropertyModel = max;
    notifyListeners();
  }

  int _viewATypePropertyModelAddEdit = 0;

  int get viewATypePropertyModelAddEdit => _viewATypePropertyModelAddEdit;

  int _gridListViewATypePropertyModel = 1;

  int get gridListViewATypePropertyModel => _gridListViewATypePropertyModel;

  ATypePropertyModel _ATypePropertyModel =
      new ATypePropertyModel.fromMapID('', ATypePropertyModel.staticToJsonID());

  ATypePropertyModel get aTypePropertyModel => _ATypePropertyModel;

  setViewATypePropertyModelAddEdit(
      int v, ATypePropertyModel aTypePropertyModel) {
    this._viewATypePropertyModelAddEdit = v;
    this._ATypePropertyModel = aTypePropertyModel;
    notifyListeners();
  }

  setATypePropertyModel(ATypePropertyModel aTypePropertyModel) {
    this._ATypePropertyModel = aTypePropertyModel;
    notifyListeners();
  }

  setgridListViewATypePropertyModel(int gridListViewATypePropertyModel) {
    this._gridListViewATypePropertyModel = gridListViewATypePropertyModel;
    notifyListeners();
  }

  deleteATypePropertyModel(ATypePropertyModel aTypePropertyModel) async {
    this._ATypePropertyModel = aTypePropertyModel;
    this._ATypePropertyModel.isBusyForDelete = true;
    notifyListeners();

    this._ATypePropertyModel = new ATypePropertyModel.fromMapID(
        '', ATypePropertyModel.staticToJsonID());
    notifyListeners();
  }

  getNodeATypePropertyModel(
      ATypePropertyModel aTypePropertyModel, bool isBusyForDelete) async {
    this._ATypePropertyModel = aTypePropertyModel;
    this._ATypePropertyModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end ATypePropertyModel

//  import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';

// begin SettingOperationModel

  int _Max_SettingOperationModel = 1;

  int get Max_SettingOperationModel => _Max_SettingOperationModel;

  setMax_SettingOperationModel(int max) {
    this._Max_SettingOperationModel = max;
    notifyListeners();
  }

  int _viewSettingOperationModelAddEdit = 0;

  int get viewSettingOperationModelAddEdit => _viewSettingOperationModelAddEdit;

  int _gridListViewSettingOperationModel = 1;

  int get gridListViewSettingOperationModel =>
      _gridListViewSettingOperationModel;

  SettingOperationModel _SettingOperationModel =
      new SettingOperationModel.fromMapID(
          '', SettingOperationModel.staticToJsonID());

  SettingOperationModel get settingOperationModel => _SettingOperationModel;

  setViewSettingOperationModelAddEdit(
      int v, SettingOperationModel settingOperationModel) {
    this._viewSettingOperationModelAddEdit = v;
    this._SettingOperationModel = settingOperationModel;
    notifyListeners();
  }

  setSettingOperationModel(SettingOperationModel settingOperationModel) {
    this._SettingOperationModel = settingOperationModel;
    notifyListeners();
  }

  setgridListViewSettingOperationModel(int gridListViewSettingOperationModel) {
    this._gridListViewSettingOperationModel = gridListViewSettingOperationModel;
    notifyListeners();
  }

  deleteSettingOperationModel(
      SettingOperationModel settingOperationModel) async {
    this._SettingOperationModel = settingOperationModel;
    this._SettingOperationModel.isBusyForDelete = true;
    notifyListeners();

    // await FirebaseFirestore.instance
    //     .collection(SettingOperationModel.staticNameCollection())
    //     .doc(settingOperationModel.id)
    //     .delete();

    this._SettingOperationModel = new SettingOperationModel.fromMapID(
        '', SettingOperationModel.staticToJsonID());
    notifyListeners();
  }

  getNodeSettingOperationModel(
      SettingOperationModel settingOperationModel, bool isBusyForDelete) async {
    this._SettingOperationModel = settingOperationModel;
    this._SettingOperationModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end SettingOperationModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';

// begin SettingDepartmentModel

  int _Max_SettingDepartmentModel = 1;

  int get Max_SettingDepartmentModel => _Max_SettingDepartmentModel;

  setMax_SettingDepartmentModel(int max) {
    this._Max_SettingDepartmentModel = max;
    notifyListeners();
  }

  int _viewSettingDepartmentModelAddEdit = 0;

  int get viewSettingDepartmentModelAddEdit =>
      _viewSettingDepartmentModelAddEdit;

  int _gridListViewSettingDepartmentModel = 1;

  int get gridListViewSettingDepartmentModel =>
      _gridListViewSettingDepartmentModel;

  SettingDepartmentModel _SettingDepartmentModel =
      new SettingDepartmentModel.fromMapID(
          '', SettingDepartmentModel.staticToJsonID());

  SettingDepartmentModel get settingDepartmentModel => _SettingDepartmentModel;

  setViewSettingDepartmentModelAddEdit(
      int v, SettingDepartmentModel settingDepartmentModel) {
    this._viewSettingDepartmentModelAddEdit = v;
    this._SettingDepartmentModel = settingDepartmentModel;
    notifyListeners();
  }

  setSettingDepartmentModel(SettingDepartmentModel settingDepartmentModel) {
    this._SettingDepartmentModel = settingDepartmentModel;
    notifyListeners();
  }

  setgridListViewSettingDepartmentModel(
      int gridListViewSettingDepartmentModel) {
    this._gridListViewSettingDepartmentModel =
        gridListViewSettingDepartmentModel;
    notifyListeners();
  }

  deleteSettingDepartmentModel(
      SettingDepartmentModel settingDepartmentModel) async {
    this._SettingDepartmentModel = settingDepartmentModel;
    this._SettingDepartmentModel.isBusyForDelete = true;
    notifyListeners();

    // await FirebaseFirestore.instance
    //     .collection(SettingDepartmentModel.staticNameCollection())
    //     .doc(settingDepartmentModel.id)
    //     .delete();

    this._SettingDepartmentModel = new SettingDepartmentModel.fromMapID(
        '', SettingDepartmentModel.staticToJsonID());
    notifyListeners();
  }

  getNodeSettingDepartmentModel(SettingDepartmentModel settingDepartmentModel,
      bool isBusyForDelete) async {
    this._SettingDepartmentModel = settingDepartmentModel;
    this._SettingDepartmentModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end SettingDepartmentModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';

// begin SettingActivitiesModel

  int _Max_SettingActivitiesModel = 1;

  int get Max_SettingActivitiesModel => _Max_SettingActivitiesModel;

  setMax_SettingActivitiesModel(int max) {
    this._Max_SettingActivitiesModel = max;
    notifyListeners();
  }

  int _viewSettingActivitiesModelAddEdit = 0;

  int get viewSettingActivitiesModelAddEdit =>
      _viewSettingActivitiesModelAddEdit;

  int _gridListViewSettingActivitiesModel = 1;

  int get gridListViewSettingActivitiesModel =>
      _gridListViewSettingActivitiesModel;

  SettingActivitiesModel _SettingActivitiesModel =
      new SettingActivitiesModel.fromMapID(
          '', SettingActivitiesModel.staticToJsonID());

  SettingActivitiesModel get settingActivitiesModel => _SettingActivitiesModel;

  setViewSettingActivitiesModelAddEdit(
      int v, SettingActivitiesModel settingActivitiesModel) {
    this._viewSettingActivitiesModelAddEdit = v;
    this._SettingActivitiesModel = settingActivitiesModel;
    notifyListeners();
  }

  setSettingActivitiesModel(SettingActivitiesModel settingActivitiesModel) {
    this._SettingActivitiesModel = settingActivitiesModel;
    notifyListeners();
  }

  setgridListViewSettingActivitiesModel(
      int gridListViewSettingActivitiesModel) {
    this._gridListViewSettingActivitiesModel =
        gridListViewSettingActivitiesModel;
    notifyListeners();
  }

  deleteSettingActivitiesModel(
      SettingActivitiesModel settingActivitiesModel) async {
    this._SettingActivitiesModel = settingActivitiesModel;
    this._SettingActivitiesModel.isBusyForDelete = true;
    notifyListeners();

    // await FirebaseFirestore.instance
    //     .collection(SettingActivitiesModel.staticNameCollection())
    //     .doc(settingActivitiesModel.id)
    //     .delete();

    this._SettingActivitiesModel = new SettingActivitiesModel.fromMapID(
        '', SettingActivitiesModel.staticToJsonID());
    notifyListeners();
  }

  getNodeSettingActivitiesModel(SettingActivitiesModel settingActivitiesModel,
      bool isBusyForDelete) async {
    this._SettingActivitiesModel = settingActivitiesModel;
    this._SettingActivitiesModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end SettingActivitiesModel

//  import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';

// begin SettingCategoriesModel

  int _Max_SettingCategoriesModel = 1;

  int get Max_SettingCategoriesModel => _Max_SettingCategoriesModel;

  setMax_SettingCategoriesModel(int max) {
    this._Max_SettingCategoriesModel = max;
    notifyListeners();
  }

  int _viewSettingCategoriesModelAddEdit = 0;

  int get viewSettingCategoriesModelAddEdit =>
      _viewSettingCategoriesModelAddEdit;

  int _gridListViewSettingCategoriesModel = 1;

  int get gridListViewSettingCategoriesModel =>
      _gridListViewSettingCategoriesModel;

  SettingCategoriesModel _SettingCategoriesModel =
      new SettingCategoriesModel.fromMapID(
          '', SettingCategoriesModel.staticToJsonID());

  SettingCategoriesModel get settingCategoriesModel => _SettingCategoriesModel;

  setViewSettingCategoriesModelAddEdit(
      int v, SettingCategoriesModel settingCategoriesModel) {
    this._viewSettingCategoriesModelAddEdit = v;
    this._SettingCategoriesModel = settingCategoriesModel;
    notifyListeners();
  }

  setSettingCategoriesModel(SettingCategoriesModel settingCategoriesModel) {
    this._SettingCategoriesModel = settingCategoriesModel;
    notifyListeners();
  }

  setgridListViewSettingCategoriesModel(
      int gridListViewSettingCategoriesModel) {
    this._gridListViewSettingCategoriesModel =
        gridListViewSettingCategoriesModel;
    notifyListeners();
  }

  deleteSettingCategoriesModel(
      SettingCategoriesModel settingCategoriesModel) async {
    this._SettingCategoriesModel = settingCategoriesModel;
    this._SettingCategoriesModel.isBusyForDelete = true;
    notifyListeners();

    // this._SettingCategoriesModel.CategoriesLogoMain!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    // this._SettingCategoriesModel.CategoriesLogSecondry!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });

    // await FirebaseFirestore.instance
    //     .collection(SettingCategoriesModel.staticNameCollection())
    //     .doc(settingCategoriesModel.id)
    //     .delete();

    this._SettingCategoriesModel = new SettingCategoriesModel.fromMapID(
        '', SettingCategoriesModel.staticToJsonID());
    notifyListeners();
  }

  putCategoriesLogSecondryFromList(String elementUrl) async {
    // this._SettingCategoriesModel.CategoriesLogSecondry!.add(elementUrl);

    // if (_viewSettingCategoriesModelAddEdit != 1) {
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       SettingCategoriesModel.staticNameCollection(),
    //       this._SettingCategoriesModel.id,
    //       {'CategoriesLogSecondry': this._SettingCategoriesModel.CategoriesLogSecondry!});
    // }

    notifyListeners();
  }

  deleteCategoriesLogSecondryFromList(String elementUrl) async {
    // this._SettingCategoriesModel.CategoriesLogSecondry!.removeAt(this
    //     ._SettingCategoriesModel
    //     .CategoriesLogSecondry!
    //     .indexWhere((element) => element == elementUrl));
    //
    // if (_viewSettingCategoriesModelAddEdit != 1) {
    //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       SettingCategoriesModel.staticNameCollection(),
    //       this._SettingCategoriesModel.id,
    //       {'CategoriesLogSecondry': this._SettingCategoriesModel.CategoriesLogSecondry!});
    // }

    notifyListeners();
  }

  getNodeSettingCategoriesModel(SettingCategoriesModel settingCategoriesModel,
      bool isBusyForDelete) async {
    this._SettingCategoriesModel = settingCategoriesModel;
    this._SettingCategoriesModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end SettingCategoriesModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';

// begin SettingSchemaModel

  int _Max_SettingSchemaModel = 1;

  int get Max_SettingSchemaModel => _Max_SettingSchemaModel;

  setMax_SettingSchemaModel(int max) {
    this._Max_SettingSchemaModel = max;
    notifyListeners();
  }

  int _viewSettingSchemaModelAddEdit = 0;

  int get viewSettingSchemaModelAddEdit => _viewSettingSchemaModelAddEdit;

  int _gridListViewSettingSchemaModel = 1;

  int get gridListViewSettingSchemaModel => _gridListViewSettingSchemaModel;

  SettingSchemaModel _SettingSchemaModel =
      new SettingSchemaModel.fromMapID('', SettingSchemaModel.staticToJsonID());

  SettingSchemaModel get settingSchemaModel => _SettingSchemaModel;

  setViewSettingSchemaModelAddEdit(
      int v, SettingSchemaModel settingSchemaModel) {
    this._viewSettingSchemaModelAddEdit = v;
    this._SettingSchemaModel = settingSchemaModel;
    notifyListeners();
  }

  setViewSettingSchemaModelWithCategoriesAddEdit(
      int v,
      SettingSchemaModel settingSchemaModel,
      SettingCategoriesModel settingCategoriesModeltmp) {
    this._SettingCategoriesModel = settingCategoriesModeltmp;
    this._viewSettingSchemaModelAddEdit = v;
    this._SettingSchemaModel = settingSchemaModel;
    notifyListeners();
  }

  setSettingSchemaModel(SettingSchemaModel settingSchemaModel) {
    this._SettingSchemaModel = settingSchemaModel;
    notifyListeners();
  }

  setgridListViewSettingSchemaModel(int gridListViewSettingSchemaModel) {
    this._gridListViewSettingSchemaModel = gridListViewSettingSchemaModel;
    notifyListeners();
  }

  deleteSettingSchemaModel(SettingSchemaModel settingSchemaModel) async {
    this._SettingSchemaModel = settingSchemaModel;
    this._SettingSchemaModel.isBusyForDelete = true;
    notifyListeners();

    //
    // await FirebaseFirestore.instance
    //     .collection(SettingSchemaModel.staticNameCollection())
    //     .doc(settingSchemaModel.id)
    //     .delete();

    this._SettingSchemaModel = new SettingSchemaModel.fromMapID(
        '', SettingSchemaModel.staticToJsonID());
    notifyListeners();
  }

  getNodeSettingSchemaModel(
      SettingSchemaModel settingSchemaModel, bool isBusyForDelete) async {
    this._SettingSchemaModel = settingSchemaModel;
    this._SettingSchemaModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end SettingSchemaModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/StoresModel.dart';

// begin StoresModel

  int _Max_StoresModel = 1;

  int get Max_StoresModel => _Max_StoresModel;

  setMax_StoresModel(int max) {
    this._Max_StoresModel = max;
    notifyListeners();
  }

  int _viewStoresModelAddEdit = 0;

  int get viewStoresModelAddEdit => _viewStoresModelAddEdit;

  int _gridListViewStoresModel = 1;

  int get gridListViewStoresModel => _gridListViewStoresModel;

  StoresModel _StoresModel =
      new StoresModel.fromMapID('', StoresModel.staticToJsonID());

  StoresModel get storesModel => _StoresModel;

  setViewStoresModelAddEdit(int v, StoresModel storesModel) {
    this._viewStoresModelAddEdit = v;
    this._StoresModel = storesModel;
    notifyListeners();
  }

  setStoresModel(StoresModel storesModel) {
    this._StoresModel = storesModel;
    notifyListeners();
  }

  setgridListViewStoresModel(int gridListViewStoresModel) {
    this._gridListViewStoresModel = gridListViewStoresModel;
    notifyListeners();
  }

  deleteStoresModel(StoresModel storesModel) async {
    // this._StoresModel=storesModel;
    // this._StoresModel.isBusyForDelete=true;
    // notifyListeners();
    //
    //
    // this._StoresModel.StroeLogoImg!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    // this._StoresModel.StroesLongitudinalImg!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    // this._StoresModel.StoreslatitudesImg!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    //
    //
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(StoresModel.staticNameCollection())
    //     .doc(storesModel.id)
    //     .delete();

    this._StoresModel =
        new StoresModel.fromMapID('', StoresModel.staticToJsonID());
    notifyListeners();
  }

  putStoreslatitudesImgFromList(String elementUrl) async {
    // this._StoresModel.StoreslatitudesImg!.add(elementUrl);
    //
    // if (_viewStoresModelAddEdit != 1) {
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       StoresModel.staticNameCollection(),
    //       this._StoresModel.id,
    //       {'StoreslatitudesImg': this._StoresModel.StoreslatitudesImg!});
    // }

    notifyListeners();
  }

  deleteStoreslatitudesImgFromList(String elementUrl) async {
    // this._StoresModel.StoreslatitudesImg!.removeAt(this
    //     ._StoresModel
    //     .StoreslatitudesImg!
    //     .indexWhere((element) => element == elementUrl));
    //
    // if (_viewStoresModelAddEdit != 1) {
    //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       StoresModel.staticNameCollection(),
    //       this._StoresModel.id,
    //       {'StoreslatitudesImg': this._StoresModel.StoreslatitudesImg!});
    // }

    notifyListeners();
  }

  getNodeStoresModel(StoresModel storesModel, bool isBusyForDelete) async {
    this._StoresModel = storesModel;
    this._StoresModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end StoresModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */
//  import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';

//  import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';

// begin CoreMainModel

  int _Max_CoreMainModel = 1;

  int get Max_CoreMainModel => _Max_CoreMainModel;

  setMax_CoreMainModel(int max) {
    this._Max_CoreMainModel = max;
    notifyListeners();
  }

  int _viewCoreMainModelAddEdit = 0;

  int get viewCoreMainModelAddEdit => _viewCoreMainModelAddEdit;

  int _gridListViewCoreMainModel = 1;

  int get gridListViewCoreMainModel => _gridListViewCoreMainModel;

  CoreMainModel _CoreMainModel =
      new CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID());

  CoreMainModel get coreMainModel => _CoreMainModel;

  SocketService? _socketService;

  GeneralProvider_provider(this._socketService) {
    if (_socketService != null) {
      _socketService!.updateCoreStream.listen((data) {
        updateCoreMainModelPartial(data);
      });
    }
  }

  void updateSocketService(SocketService socketService) {
    if (_socketService == null) {
      _socketService = socketService;
      _socketService!.updateCoreStream.listen((data) {
        updateCoreMainModelPartial(data);
      });
    }
  }

  void updateCoreMainModelPartial(Map<String, dynamic> updatedFields) {
    print('in last node');
    print(updatedFields);
// Assuming updatedFields['doc'] is a Map<String, dynamic> containing the updated fields
    String? updatedId = updatedFields['id']; // Get the id from updatedFields

    if (updatedId == null) {
      // Handle error: id is null
      print('Error: Updated fields do not contain an id.');
      return;
    }

    if (_CoreMainModel.id.toString() == updatedId) {
      _CoreMainModel.mergeWithMap(updatedFields['doc']);
    }

    // // Assuming updatedFields['doc'] is a Map<String, dynamic> containing the updated fields
    // String? updatedId = updatedFields['doc']['id']; // Get the id from updatedFields
    //
    // if (updatedId == null) {
    //   // Handle error: id is null
    //   print('Error: Updated fields do not contain an id.');
    //   return;
    // }
    //
    // // Find the index of the CoreMainModel in the list
    // int index = _localDataCoreMainModel.indexWhere((element) => element.id == updatedId);
    //
    // if (index != -1) {
    //   // If found, merge the updated fields into the existing CoreMainModel
    //   _localDataCoreMainModel[index] = _coreMainModel;//.mergeWithMap(updatedFields['doc']);
    // } else {
    //   // If not found, you might want to add it to the list or handle the error
    //   print('CoreMainModel with id $updatedId not found in the list.');
    // }
    notifyListeners();
  }

  CoreMainModel _CoreMainModelFix =
      new CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID());

  CoreMainModel get coreMainModelFix => _CoreMainModelFix;

  setViewCoreMainModelAddEdit(int v, CoreMainModel coreMainModel) {
    this._viewCoreMainModelAddEdit = v;
    this._CoreMainModel = coreMainModel;
    notifyListeners();
  }

  setViewCoreMainModelEdit(
      int v, CoreMainModel coreMainModel, CoreMainModel coreMainModelfix) {
    this._viewCoreMainModelAddEdit = v;

    this._CoreMainModel = coreMainModel;
    this._CoreMainModelFix = coreMainModelfix;
    notifyListeners();
  }

  setCoreMainModel(CoreMainModel coreMainModel) {
    this._CoreMainModel = coreMainModel;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

  setgridListViewCoreMainModel(int gridListViewCoreMainModel) {
    this._gridListViewCoreMainModel = gridListViewCoreMainModel;
    notifyListeners();
  }

  deleteCoreMainModel(CoreMainModel coreMainModel) async {
    this._CoreMainModel = coreMainModel;
    this._CoreMainModel.isBusyForDelete = true;
    notifyListeners();

    //
    // this._CoreMainModel.ListMedia!.forEach((elementUrl) async {
    //   try {
    //     await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   } catch (exp) {}
    // });
    //
    //
    //
    //
    // await FirebaseFirestore.instance
    //     .collection(CoreMainModel.staticNameCollection())
    //     .doc(coreMainModel.id)
    //     .delete();

    this._CoreMainModel =
        new CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID());
    notifyListeners();
  }

  putListMediaFromList(String elementUrl) async {
    // this._CoreMainModel.ListMedia!.add(elementUrl);

    // if (_viewCoreMainModelAddEdit != 1) {
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       CoreMainModel.staticNameCollection(),
    //       this._CoreMainModel.id,
    //       {'ListMedia': this._CoreMainModel.ListMedia!});
    // }

    notifyListeners();
  }

  deleteListMediaFromList(String elementUrl) async {
    this._CoreMainModel.ListMedia!.removeAt(this
        ._CoreMainModel
        .ListMedia!
        .indexWhere((element) => element == elementUrl));

    // if (_viewCoreMainModelAddEdit != 1) {
    //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       CoreMainModel.staticNameCollection(),
    //       this._CoreMainModel.id,
    //       {'ListMedia': this._CoreMainModel.ListMedia!});
    // }

    notifyListeners();
  }

  getNodeCoreMainModel(
      CoreMainModel coreMainModel, bool isBusyForDelete) async {
    this._CoreMainModel = coreMainModel;
    this._CoreMainModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end CoreMainModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

  List<MainTableModel> _lMainTableModel = [];

  List<MainTableModel> get LMainTableModel => _lMainTableModel;

  setLMainTableModel(List<MainTableModel> lMainTableModel) async {
    this._lMainTableModel = lMainTableModel;
    notifyListeners();
  }

//  import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';

// begin CoreReactUserModel

  int _Max_CoreReactUserModel = 1;

  int get Max_CoreReactUserModel => _Max_CoreReactUserModel;

  setMax_CoreReactUserModel(int max) {
    this._Max_CoreReactUserModel = max;
    notifyListeners();
  }

  int _viewCoreReactUserModelAddEdit = 0;

  int get viewCoreReactUserModelAddEdit => _viewCoreReactUserModelAddEdit;

  int _gridListViewCoreReactUserModel = 1;

  int get gridListViewCoreReactUserModel => _gridListViewCoreReactUserModel;

  CoreReactUserModel _CoreReactUserModel =
      new CoreReactUserModel.fromMapID('', CoreReactUserModel.staticToJsonID());

  CoreReactUserModel get coreReactUserModel => _CoreReactUserModel;

  setViewCoreReactUserModelAddEdit(
      int v, CoreReactUserModel coreReactUserModel) {
    this._viewCoreReactUserModelAddEdit = v;
    this._CoreReactUserModel = coreReactUserModel;
    notifyListeners();
  }

  setCoreReactUserModel(CoreReactUserModel coreReactUserModel) {
    this._CoreReactUserModel = coreReactUserModel;
    notifyListeners();
  }

  setgridListViewCoreReactUserModel(int gridListViewCoreReactUserModel) {
    this._gridListViewCoreReactUserModel = gridListViewCoreReactUserModel;
    notifyListeners();
  }

  deleteCoreReactUserModel(CoreReactUserModel coreReactUserModel) async {
    this._CoreReactUserModel = coreReactUserModel;
    this._CoreReactUserModel.isBusyForDelete = true;
    notifyListeners();

    // await FirebaseFirestore.instance
    //     .collection(CoreReactUserModel.staticNameCollection())
    //     .doc(coreReactUserModel.id)
    //     .delete();

    this._CoreReactUserModel = new CoreReactUserModel.fromMapID(
        '', CoreReactUserModel.staticToJsonID());
    notifyListeners();
  }

  getNodeCoreReactUserModel(
      CoreReactUserModel coreReactUserModel, bool isBusyForDelete) async {
    this._CoreReactUserModel = coreReactUserModel;
    this._CoreReactUserModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

//  import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';

// begin ConversationsModel

  int _Max_ConversationsModel = 1;

  int get Max_ConversationsModel => _Max_ConversationsModel;

  setMax_ConversationsModel(int max) {
    this._Max_ConversationsModel = max;
    notifyListeners();
  }

  int _viewConversationsModelAddEdit = 0;

  int get viewConversationsModelAddEdit => _viewConversationsModelAddEdit;

  int _gridListViewConversationsModel = 1;

  int get gridListViewConversationsModel => _gridListViewConversationsModel;

  ConversationsModel _ConversationsModel =
      new ConversationsModel.fromMapID('', ConversationsModel.staticToJsonID());

  ConversationsModel get conversationsModel => _ConversationsModel;

  setViewConversationsModelAddEdit(
      int v, ConversationsModel conversationsModel) {
    this._viewConversationsModelAddEdit = v;
    this._ConversationsModel = conversationsModel;
    notifyListeners();
  }

  setConversationsModel(ConversationsModel conversationsModel) {
    this._ConversationsModel = conversationsModel;
    notifyListeners();
  }

  setgridListViewConversationsModel(int gridListViewConversationsModel) {
    this._gridListViewConversationsModel = gridListViewConversationsModel;
    notifyListeners();
  }

  deleteConversationsModel(ConversationsModel conversationsModel) async {
    this._ConversationsModel = conversationsModel;
    this._ConversationsModel.isBusyForDelete = true;
    notifyListeners();

    //
    // await FirebaseFirestore.instance
    //     .collection(ConversationsModel.staticNameCollection())
    //     .doc(conversationsModel.id)
    //     .delete();

    this._ConversationsModel = new ConversationsModel.fromMapID(
        '', ConversationsModel.staticToJsonID());
    notifyListeners();
  }

  getNodeConversationsModel(
      ConversationsModel conversationsModel, bool isBusyForDelete) async {
    this._ConversationsModel = conversationsModel;
    this._ConversationsModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end ConversationsModel

//  import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';

// begin ConvMessageModel

  int _Max_ConvMessageModel = 1;

  int get Max_ConvMessageModel => _Max_ConvMessageModel;

  setMax_ConvMessageModel(int max) {
    this._Max_ConvMessageModel = max;
    notifyListeners();
  }

  int _viewConvMessageModelAddEdit = 0;

  int get viewConvMessageModelAddEdit => _viewConvMessageModelAddEdit;

  int _gridListViewConvMessageModel = 1;

  int get gridListViewConvMessageModel => _gridListViewConvMessageModel;

  ConvMessageModel _ConvMessageModel =
      new ConvMessageModel.fromMapID('', ConvMessageModel.staticToJsonID());

  ConvMessageModel get convMessageModel => _ConvMessageModel;

  setViewConvMessageModelAddEdit(int v, ConvMessageModel convMessageModel) {
    this._viewConvMessageModelAddEdit = v;
    this._ConvMessageModel = convMessageModel;
    notifyListeners();
  }

  setConvMessageModel(ConvMessageModel convMessageModel) {
    this._ConvMessageModel = convMessageModel;
    notifyListeners();
  }

  setgridListViewConvMessageModel(int gridListViewConvMessageModel) {
    this._gridListViewConvMessageModel = gridListViewConvMessageModel;
    notifyListeners();
  }

  deleteConvMessageModel(ConvMessageModel convMessageModel) async {
    this._ConvMessageModel = convMessageModel;
    this._ConvMessageModel.isBusyForDelete = true;
    notifyListeners();

    this._ConvMessageModel =
        new ConvMessageModel.fromMapID('', ConvMessageModel.staticToJsonID());
    notifyListeners();
  }

  getNodeConvMessageModel(
      ConvMessageModel convMessageModel, bool isBusyForDelete) async {
    this._ConvMessageModel = convMessageModel;
    this._ConvMessageModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end ConvMessageModel

//  import 'package:juhacar/model/juhacarModels/BannerItemModel.dart';

// begin BannerItemModel

  int _Max_BannerItemModel = 1;

  int get Max_BannerItemModel => _Max_BannerItemModel;

  setMax_BannerItemModel(int max) {
    this._Max_BannerItemModel = max;
    notifyListeners();
  }

  int _viewBannerItemModelAddEdit = 0;

  int get viewBannerItemModelAddEdit => _viewBannerItemModelAddEdit;

  int _gridListViewBannerItemModel = 1;

  int get gridListViewBannerItemModel => _gridListViewBannerItemModel;

  BannerItemModel _BannerItemModel =
      new BannerItemModel.fromMapID('', BannerItemModel.staticToJsonID());

  BannerItemModel get bannerItemModel => _BannerItemModel;

  setViewBannerItemModelAddEdit(int v, BannerItemModel bannerItemModel) {
    this._viewBannerItemModelAddEdit = v;
    this._BannerItemModel = bannerItemModel;
    notifyListeners();
  }

  setBannerItemModel(BannerItemModel bannerItemModel) {
    this._BannerItemModel = bannerItemModel;
    notifyListeners();
  }

  setgridListViewBannerItemModel(int gridListViewBannerItemModel) {
    this._gridListViewBannerItemModel = gridListViewBannerItemModel;
    notifyListeners();
  }

  deleteBannerItemModel(BannerItemModel bannerItemModel) async {
    this._BannerItemModel = bannerItemModel;
    this._BannerItemModel.isBusyForDelete = true;
    notifyListeners();

    this._BannerItemModel =
        new BannerItemModel.fromMapID('', BannerItemModel.staticToJsonID());
    notifyListeners();
  }

  getNodeBannerItemModel(
      BannerItemModel bannerItemModel, bool isBusyForDelete) async {
    this._BannerItemModel = bannerItemModel;
    this._BannerItemModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end BannerItemModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

// begin BubbleItemModel

  int _Max_BubbleItemModel = 1;

  int get Max_BubbleItemModel => _Max_BubbleItemModel;

  setMax_BubbleItemModel(int max) {
    this._Max_BubbleItemModel = max;
    notifyListeners();
  }

  int _viewBubbleItemModelAddEdit = 0;

  int get viewBubbleItemModelAddEdit => _viewBubbleItemModelAddEdit;

  int _gridListViewBubbleItemModel = 1;

  int get gridListViewBubbleItemModel => _gridListViewBubbleItemModel;

  BubbleItemModel _BubbleItemModel =
      new BubbleItemModel.fromMapID('', BubbleItemModel.staticToJsonID());

  BubbleItemModel get bubbleItemModel => _BubbleItemModel;

  setViewBubbleItemModelAddEdit(int v, BubbleItemModel bubbleItemModel) {
    this._viewBubbleItemModelAddEdit = v;
    this._BubbleItemModel = bubbleItemModel;
    notifyListeners();
  }

  setBubbleItemModel(BubbleItemModel bubbleItemModel) {
    this._BubbleItemModel = bubbleItemModel;
    notifyListeners();
  }

  setgridListViewBubbleItemModel(int gridListViewBubbleItemModel) {
    this._gridListViewBubbleItemModel = gridListViewBubbleItemModel;
    notifyListeners();
  }

  deleteBubbleItemModel(BubbleItemModel bubbleItemModel) async {
    this._BubbleItemModel = bubbleItemModel;
    this._BubbleItemModel.isBusyForDelete = true;
    notifyListeners();

    this._BubbleItemModel =
        new BubbleItemModel.fromMapID('', BubbleItemModel.staticToJsonID());
    notifyListeners();
  }

  putFullMediaFromList(String elementUrl) async {
    // this._BubbleItemModel.FullMedia!.add(elementUrl);
    //
    // if (_viewBubbleItemModelAddEdit != 1) {
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       BubbleItemModel.staticNameCollection(),
    //       this._BubbleItemModel.id,
    //       {'FullMedia': this._BubbleItemModel.FullMedia!});
    // }

    notifyListeners();
  }

  deleteFullMediaFromList(String elementUrl) async {
    // this._BubbleItemModel.FullMedia!.removeAt(this
    //     ._BubbleItemModel
    //     .FullMedia!
    //     .indexWhere((element) => element == elementUrl));
    //
    // if (_viewBubbleItemModelAddEdit != 1) {
    //   await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
    //   BasicInfoFun _basicInfo = new BasicInfoFun();
    //   await _basicInfo.UpdateDBColDocDat(
    //       BubbleItemModel.staticNameCollection(),
    //       this._BubbleItemModel.id,
    //       {'FullMedia': this._BubbleItemModel.FullMedia!});
    // }

    notifyListeners();
  }

  getNodeBubbleItemModel(
      BubbleItemModel bubbleItemModel, bool isBusyForDelete) async {
    this._BubbleItemModel = bubbleItemModel;
    this._BubbleItemModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end BubbleItemModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

// begin Updatelogtable

  int _Max_Updatelogtable = 1;

  int get Max_Updatelogtable => _Max_Updatelogtable;

  setMax_Updatelogtable(int max) {
    this._Max_Updatelogtable = max;
    notifyListeners();
  }

  int _viewUpdatelogtableAddEdit = 0;

  int get viewUpdatelogtableAddEdit => _viewUpdatelogtableAddEdit;

  int _gridListViewUpdatelogtable = 1;

  int get gridListViewUpdatelogtable => _gridListViewUpdatelogtable;

  // Updatelogtable _Updatelogtable = new Updatelogtable.fromMapID('', Updatelogtable.staticToJsonID());
  //
  // Updatelogtable get updatelogtable => _Updatelogtable;
  //
  // setViewUpdatelogtableAddEdit(int v, Updatelogtable updatelogtable) {
  //   this._viewUpdatelogtableAddEdit = v;
  //   this._Updatelogtable = updatelogtable;
  //   notifyListeners();
  // }
  //
  // setUpdatelogtable(Updatelogtable updatelogtable) {
  //   this._Updatelogtable = updatelogtable;
  //   notifyListeners();
  // }
  //
  // setgridListViewUpdatelogtable(int gridListViewUpdatelogtable) {
  //   this._gridListViewUpdatelogtable = gridListViewUpdatelogtable;
  //   notifyListeners();
  // }
  //
  //
  // deleteUpdatelogtable(Updatelogtable updatelogtable) async {
  //   this._Updatelogtable = updatelogtable;
  //   this._Updatelogtable.isBusyForDelete = true;
  //   notifyListeners();
  //
  //
  //   this._Updatelogtable =
  //   new Updatelogtable.fromMapID('', Updatelogtable.staticToJsonID());
  //   notifyListeners();
  // }
  //
  //
  // getNodeUpdatelogtable(Updatelogtable updatelogtable,
  //     bool isBusyForDelete) async {
  //   this._Updatelogtable = updatelogtable;
  //   this._Updatelogtable.isBusyForDelete = isBusyForDelete;
  //   notifyListeners();
  // }

// end Updatelogtable

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/UserFeedbackOnCore.dart';

// begin UserFeedbackOnCore

  int _Max_UserFeedbackOnCore = 1;

  int get Max_UserFeedbackOnCore => _Max_UserFeedbackOnCore;

  setMax_UserFeedbackOnCore(int max) {
    this._Max_UserFeedbackOnCore = max;
    notifyListeners();
  }

  int _viewUserFeedbackOnCoreAddEdit = 0;

  int get viewUserFeedbackOnCoreAddEdit => _viewUserFeedbackOnCoreAddEdit;

  int _gridListViewUserFeedbackOnCore = 1;

  int get gridListViewUserFeedbackOnCore => _gridListViewUserFeedbackOnCore;

  UserFeedbackOnCore _UserFeedbackOnCore =
      new UserFeedbackOnCore.fromMapID('', UserFeedbackOnCore.staticToJsonID());

  UserFeedbackOnCore get userFeedbackOnCore => _UserFeedbackOnCore;

  setViewUserFeedbackOnCoreAddEdit(
      int v, UserFeedbackOnCore userFeedbackOnCore) {
    this._viewUserFeedbackOnCoreAddEdit = v;
    this._UserFeedbackOnCore = userFeedbackOnCore;
    notifyListeners();
  }

  setUserFeedbackOnCore(UserFeedbackOnCore userFeedbackOnCore) {
    this._UserFeedbackOnCore = userFeedbackOnCore;
    notifyListeners();
  }

  setgridListViewUserFeedbackOnCore(int gridListViewUserFeedbackOnCore) {
    this._gridListViewUserFeedbackOnCore = gridListViewUserFeedbackOnCore;
    notifyListeners();
  }

  deleteUserFeedbackOnCore(UserFeedbackOnCore userFeedbackOnCore) async {
    this._UserFeedbackOnCore = userFeedbackOnCore;
    this._UserFeedbackOnCore.isBusyForDelete = true;
    notifyListeners();

    this._UserFeedbackOnCore = new UserFeedbackOnCore.fromMapID(
        '', UserFeedbackOnCore.staticToJsonID());
    notifyListeners();
  }

  getNodeUserFeedbackOnCore(
      UserFeedbackOnCore userFeedbackOnCore, bool isBusyForDelete) async {
    this._UserFeedbackOnCore = userFeedbackOnCore;
    this._UserFeedbackOnCore.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end UserFeedbackOnCore

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/MainTableFeedback.dart';

// begin MainTableFeedback

  int _Max_MainTableFeedback = 1;

  int get Max_MainTableFeedback => _Max_MainTableFeedback;

  setMax_MainTableFeedback(int max) {
    this._Max_MainTableFeedback = max;
    notifyListeners();
  }

  int _viewMainTableFeedbackAddEdit = 0;

  int get viewMainTableFeedbackAddEdit => _viewMainTableFeedbackAddEdit;

  int _gridListViewMainTableFeedback = 1;

  int get gridListViewMainTableFeedback => _gridListViewMainTableFeedback;

  MainTableFeedback _MainTableFeedback =
      new MainTableFeedback.fromMapID('', MainTableFeedback.staticToJsonID());

  MainTableFeedback get mainTableFeedback => _MainTableFeedback;

  setViewMainTableFeedbackAddEdit(int v, MainTableFeedback mainTableFeedback) {
    this._viewMainTableFeedbackAddEdit = v;
    this._MainTableFeedback = mainTableFeedback;
    notifyListeners();
  }

  setMainTableFeedback(MainTableFeedback mainTableFeedback) {
    this._MainTableFeedback = mainTableFeedback;
    notifyListeners();
  }

  setgridListViewMainTableFeedback(int gridListViewMainTableFeedback) {
    this._gridListViewMainTableFeedback = gridListViewMainTableFeedback;
    notifyListeners();
  }

  deleteMainTableFeedback(MainTableFeedback mainTableFeedback) async {
    this._MainTableFeedback = mainTableFeedback;
    this._MainTableFeedback.isBusyForDelete = true;
    notifyListeners();

    this._MainTableFeedback =
        new MainTableFeedback.fromMapID('', MainTableFeedback.staticToJsonID());
    notifyListeners();
  }

  getNodeMainTableFeedback(
      MainTableFeedback mainTableFeedback, bool isBusyForDelete) async {
    this._MainTableFeedback = mainTableFeedback;
    this._MainTableFeedback.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end MainTableFeedback

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */

//  import 'package:juhacar/model/juhacarModels/NotificationModel.dart';

// begin NotificationModel

  int _Max_NotificationModel = 1;
  int get Max_NotificationModel => _Max_NotificationModel;

  setMax_NotificationModel(int max) {
    this._Max_NotificationModel = max;
    notifyListeners();
  }

  int _viewNotificationModelAddEdit = 0;
  int get viewNotificationModelAddEdit => _viewNotificationModelAddEdit;

  int _gridListViewNotificationModel = 1;
  int get gridListViewNotificationModel => _gridListViewNotificationModel;

  NotificationModel _NotificationModel =
      new NotificationModel.fromMapID('', NotificationModel.staticToJsonID());
  NotificationModel get notificationModel => _NotificationModel;

  setViewNotificationModelAddEdit(int v, NotificationModel notificationModel) {
    this._viewNotificationModelAddEdit = v;
    this._NotificationModel = notificationModel;
    notifyListeners();
  }

  setNotificationModel(NotificationModel notificationModel) {
    this._NotificationModel = notificationModel;
    notifyListeners();
  }

  setgridListViewNotificationModel(int gridListViewNotificationModel) {
    this._gridListViewNotificationModel = gridListViewNotificationModel;
    notifyListeners();
  }

  deleteNotificationModel(NotificationModel notificationModel) async {
    this._NotificationModel = notificationModel;
    this._NotificationModel.isBusyForDelete = true;
    notifyListeners();

    this._NotificationModel =
        new NotificationModel.fromMapID('', NotificationModel.staticToJsonID());
    notifyListeners();
  }

  getNodeNotificationModel(
      NotificationModel notificationModel, bool isBusyForDelete) async {
    this._NotificationModel = notificationModel;
    this._NotificationModel.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }

// end NotificationModel

/*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */
}
