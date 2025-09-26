//refreshWidget_provider
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';

class GRefreshWidget_provider extends ChangeNotifier {
  int _refreshShortVideo = 0;
  int get refreshShortVideo => _refreshShortVideo;

  void setRefreshShortVideo(int index_Menu) {
    _refreshShortVideo = index_Menu;
    notifyListeners();
  }

  void clearRefreshShortVideo() {
    _refreshShortVideo = 0;
    notifyListeners();
  }

  void clearRefreshShortVideoValue() {
    _refreshShortVideo = 0;
  }

  //CentralGetCOREWithTypeFilter().getShortsData(userProvider.userApp.token.toString())
  List<CoreMainModel> _lReelsInCoreMainModel = [];
  List<CoreMainModel> get lReelsInCoreMainModel => _lReelsInCoreMainModel;
  get_lReelsInCoreMainModel(String token, int page, int limit,
      [String DepartmentId = '', String CategoryId = '']) async {
    List<SearchDynModel>? textExpr = [];
    SearchDynModel sdm1 = addToTextExpr(
      nameF: CoreMainModel.Status_ShowFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: 'online',
      opr2: '',
      valueF2: '',
    );
    SearchDynModel sdm2 = addToTextExpr(
      nameF: CoreMainModel.ActionBackOfficeFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '!=',
      valueF1: 'reject',
      opr2: '',
      valueF2: '',
    );
    textExpr.add(sdm1);
    textExpr.add(sdm2);
    if (DepartmentId.isNotEmpty) {
      SearchDynModel sdm3 = addToTextExpr(
        nameF: CoreMainModel.DepartmentIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: DepartmentId,
        opr2: '',
        valueF2: '',
      );
      textExpr.add(sdm3);
    }
    if (CategoryId.isNotEmpty) {
      SearchDynModel sdm4 = addToTextExpr(
        nameF: CoreMainModel.CategoryIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: CategoryId,
        opr2: '',
        valueF2: '',
      );
      textExpr.add(sdm4);
    }
    if (_isLoading == true) return;
    _isLoading = true;
    if (page == 0) {
      _MyLReelsInCoreMainModel = [];
    }
    // Use SchedulerBinding to notify after the frame is built
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      // Directly notify if the scheduler is idle (safe to call)
      notifyListeners();
    } else {
      // Add a callback to notify once the frame is done building
      SchedulerBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
    List<CoreMainModel> lReelsInCoreMainModelTmp =
        await CentralGetCOREWithTypeFilter()
            .getShortsData(token, page, limit, textExpr);
    if (page > 0) {
      lReelsInCoreMainModelTmp.length > 0
          ? _lReelsInCoreMainModel.addAll(lReelsInCoreMainModelTmp.toList())
          : [];
    } else {
      _lReelsInCoreMainModel = lReelsInCoreMainModelTmp.length > 0
          ? lReelsInCoreMainModelTmp.toList()
          : [];
    }

    _isLoading = false;
    // Use SchedulerBinding to notify after the frame is built
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      // Directly notify if the scheduler is idle (safe to call)
      notifyListeners();
    } else {
      // Add a callback to notify once the frame is done building
      SchedulerBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
  }

  List<CoreMainModel> _MyLReelsInCoreMainModel = [];
  List<CoreMainModel> get myLReelsInCoreMainModel => _MyLReelsInCoreMainModel;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  get_MylReelsInCoreMainModel(
      String token, int page, int limit, List<SearchDynModel>? textExpr) async {
    _isLoading = true;
    // Clear existing reels if loading a fresh page
    if (page == 0) {
      _MyLReelsInCoreMainModel = [];
    }
    // Use SchedulerBinding to notify after the frame is built
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      // Directly notify if the scheduler is idle (safe to call)
      notifyListeners();
    } else {
      // Add a callback to notify once the frame is done building
      SchedulerBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
    List<CoreMainModel> lReelsInCoreMainModelTmp =
        await CentralGetCOREWithTypeFilter()
            .getMyShortsData(token, page, limit, textExpr);
    if (lReelsInCoreMainModelTmp.length > 0) {
      _MyLReelsInCoreMainModel = lReelsInCoreMainModelTmp.toList();
      _MyLReelsInCoreMainModel.forEach((elementReels) {
        elementReels.AddEditMode = 2;
        elementReels.ListMedia!.forEach((elementReelsMiedia) {
          elementReelsMiedia.AddEditMode = 2;
        });
      });
    } else {
      _MyLReelsInCoreMainModel = [];
    }
    _isLoading = false;
    // Use SchedulerBinding to notify after the frame is built
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      // Directly notify if the scheduler is idle (safe to call)
      notifyListeners();
    } else {
      // Add a callback to notify once the frame is done building
      SchedulerBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
    // // Notify after the build phase is complete
    // // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   notifyListeners();
    // // });
  }

  set_ItemToReelsInCoreMainModel(CoreMainModel lReelsInCoreMainModelTmp) {
    _MyLReelsInCoreMainModel.insert(0, lReelsInCoreMainModelTmp);
    _lReelsInCoreMainModel.insert(0, lReelsInCoreMainModelTmp);
    notifyListeners();
  }

  updateItemFromProfile(BuildContext context, String idCore,
      coreMainModelForUpdateProfileEdit) async {
    try {
      _lReelsInCoreMainModel[_lReelsInCoreMainModel
              .indexWhere((test) => test.id.toString() == idCore.toString())] =
          coreMainModelForUpdateProfileEdit;
      _MyLReelsInCoreMainModel[_lReelsInCoreMainModel
              .indexWhere((test) => test.id.toString() == idCore.toString())] =
          coreMainModelForUpdateProfileEdit;
    } catch (exp) {
      print(exp.toString());
    }

    notifyListeners();
  }

  Future<void> AcceptRejectPending(BuildContext context, String id,
      String token, String ActionBackOffice, String ActionBOMessage) async {
    _isLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

    MDbBasicInfoFun basicInfo = MDbBasicInfoFun();
    await basicInfo.updateDocFun(
        CoreMainModel.staticNameCollection(),
        id.toString(),
        {
          'ActionBackOffice': ActionBackOffice,
          'ActionBOMessage': ActionBOMessage
        },
        token.toString(),
        context);

    _isLoading = false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

  Future<void> AcceptRejectAndRemoveItem(
      BuildContext context,
      bool haveNoti,
      int index,
      String id,
      String token,
      String ActionBackOffice,
      String ActionBOMessage) async {
    _isLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

    MDbBasicInfoFun basicInfo = MDbBasicInfoFun();
    await basicInfo.updateDocFun(
        CoreMainModel.staticNameCollection(),
        id.toString(),
        {
          'ActionBackOffice': ActionBackOffice,
          'ActionBOMessage': ActionBOMessage
        },
        token.toString(),
        context);

    // Remove item from the list
    String IdRmObj = _MyLReelsInCoreMainModel[index].id.toString();
    _lReelsInCoreMainModel
        .removeWhere((test) => test.id.toString() == IdRmObj.toString());
    _MyLReelsInCoreMainModel.removeAt(index);

    // // Update Provider before any context operation
    // final selectedIndexCoreToReviweProvider = Provider.of<SelectedIndexCoreToReviweProvider>(context, listen: false);
    // selectedIndexCoreToReviweProvider.setSelectedIndexPVWithDelay(index - 1, _MyLReelsInCoreMainModel.length);

    _isLoading = false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

    // if (haveNoti) {
    //   Navigator.of(context).pop();
    // }
  }

  Future<void> removeItem(
      BuildContext context, bool haveNoti, int index) async {
    if (_MyLReelsInCoreMainModel.isEmpty) {
      print('Error: Attempted to remove item from an empty list');
      return; // Exit the function if the list is empty
    }
    try {
      CentralGetCOREWithTypeFilter centralGetCOREWithTypeFilter =
          CentralGetCOREWithTypeFilter();
      await centralGetCOREWithTypeFilter.deleteCoreMainModel(
          _MyLReelsInCoreMainModel[index], context);
      if (haveNoti == true) {
        Navigator.of(context).pop();
      }
      // String IdRmObj = _MyLReelsInCoreMainModel[index].id.toString();
      // _lReelsInCoreMainModel.removeWhere((test)=>test.id.toString()==IdRmObj.toString());
      // _MyLReelsInCoreMainModel.removeAt(index);
      String IdRmObj = _MyLReelsInCoreMainModel[index].id.toString();
      _lReelsInCoreMainModel
          .removeWhere((test) => test.id.toString() == IdRmObj.toString());
      _MyLReelsInCoreMainModel.removeAt(index);
    } catch (exp) {
      print(exp.toString());
    }

    notifyListeners();
  }

  Future<void> removeItemFromProfile(
      BuildContext context, String idCore) async {
    try {
      _lReelsInCoreMainModel
          .removeWhere((test) => test.id.toString() == idCore.toString());
      _MyLReelsInCoreMainModel
        ..removeWhere((test) => test.id.toString() == idCore.toString());
    } catch (exp) {
      print(exp.toString());
    }

    notifyListeners();
  }

  Map<String, List<CoreMainModel>> _maplistCoreMain = {};
  Map<String, List<CoreMainModel>> get maplistCoreMain => _maplistCoreMain;

  get_CartCatagurySellConainer(BuildContext context,
      List<SettingCategoriesModel> listSettingCategoriesModel) async {
    listSettingCategoriesModel.forEach((elementCategories) async {
      // elementCategories.Categories.toString();
      List<SearchDynModel>? textExpr = [];
      SearchDynModel sdm = addToTextExpr(
        nameF: CoreMainModel.CategoryIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: elementCategories.Categories.toString(),
        opr2: '',
        valueF2: '',
      );
      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.CategoryIdFN());
      textExpr.add(sdm);

      SearchDynModel sdm2 = addToTextExpr(
        nameF: CoreMainModel.Status_ShowFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: 'online',
        opr2: '',
        valueF2: '',
      );
      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.Status_ShowFN());
      textExpr.add(sdm2);

      SearchDynModel sdm3 = addToTextExpr(
        nameF: CoreMainModel.ActionBackOfficeFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '!=',
        valueF1: 'reject',
        opr2: '',
        valueF2: '',
      );
      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.ActionBackOfficeFN());
      textExpr.add(sdm3);

      List<CoreMainModel> listCoreMain =
          await CentralGetCOREWithTypeFilter().getCoreMainTable(
        context,
        'core',
        false,
        '',
        0,
        9,
        textExpr,
        [],
        [],
      );

      // if(listCoreMain.length>0){
      //print('send from container ${elementCategories.DepartmentId.toString()}');
      _maplistCoreMain[elementCategories.Categories.toString()] =
          listCoreMain.toList();
      Future.delayed(new Duration(microseconds: 300));
      notifyListeners();
      // }else{
      //
      // }
    });
  }
}
