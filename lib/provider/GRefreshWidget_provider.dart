//refreshWidget_provider
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/FunServices/CoreModerationNotificationService.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';

class GRefreshWidget_provider extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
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
      String token, String ActionBackOffice, String ActionBOMessage,
      [CoreMainModel? coreSnapshot]) async {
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

    if (coreSnapshot != null) {
      try {
        final admin = Provider.of<MyUsersApp_Provider>(context, listen: false);
        CoreModerationNotificationService.sendPublisherModerationNotice(
          context,
          core: coreSnapshot,
          adminProvider: admin,
          actionBackOffice: ActionBackOffice,
          actionBoMessage: ActionBOMessage,
        );
      } catch (_) {}
    }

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

    CoreMainModel? coreSnapshot;
    if (index >= 0 && index < _MyLReelsInCoreMainModel.length) {
      coreSnapshot = _MyLReelsInCoreMainModel[index];
    }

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

    if (coreSnapshot != null) {
      try {
        final admin = Provider.of<MyUsersApp_Provider>(context, listen: false);
        CoreModerationNotificationService.sendPublisherModerationNotice(
          context,
          core: coreSnapshot,
          adminProvider: admin,
          actionBackOffice: ActionBackOffice,
          actionBoMessage: ActionBOMessage,
        );
      } catch (_) {}
    }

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

  get_CartCatagurySellConainer(
      BuildContext context,
      List<SettingCategoriesModel> listSettingCategoriesModel,
      [String departmentIdFilter = '']) async {
    final depFilter = departmentIdFilter.trim();
    final categoriesSource = depFilter.isEmpty
        ? listSettingCategoriesModel
        : listSettingCategoriesModel.where((c) {
            final dep = c.DepartmentId.toString().trim();
            final depL = dep.toLowerCase();
            final wanted = depFilter.toLowerCase();
            return dep == depFilter ||
                depL == wanted ||
                depL.contains('sellingvehicle') ||
                depL.contains('sellingvehicles') ||
                depL.contains('car');
          }).toList();
    _maplistCoreMain = {};
    for (final elementCategories in categoriesSource) {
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
      // لا نضيف فلتر DepartmentId هنا: تطابق النص مع قاعدة البيانات قد يختلف (حالة الأحرف/المعرّف)
      // و CategoryId ضمن تصنيفات قسم السيارات يكفي لتضييق النتائج.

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
      notifyListeners();
      // }else{
      //
      // }
    }

    // ترحيل/إظهار الإعلانات القديمة في قسم السيارات حتى لو لم يكن لها CategoryId.
    if (depFilter.isNotEmpty) {
      final depCandidates = <String>{
        depFilter,
        depFilter.toLowerCase(),
        'SellingVehicles',
        'sellingvehicles',
        'SellingVehicle',
        'sellingvehicle',
        'cars',
        'Cars',
      }.map((e) => e.toLowerCase()).toSet();

      final snap = await _db.collection('core_items').limit(400).get();
      final mergedByDepartment = <String, CoreMainModel>{};
      for (final d in snap.docs) {
        final m = Map<String, dynamic>.from(d.data());
        m['id'] ??= d.id;
        final dep = (m['DepartmentId'] ?? '').toString().toLowerCase();
        final status = (m['Status_Show'] ?? '').toString().toLowerCase();
        final action = (m['ActionBackOffice'] ?? '').toString().toLowerCase();
        final coreOrAsk = (m['CoreOrAsk'] ?? 'core').toString().toLowerCase();
        if (coreOrAsk == 'ask') continue;
        if (action == 'reject') continue;
        if (status.isNotEmpty && status == 'offline') continue;
        final depLooksCars = dep.contains('sellingvehicle') || dep.contains('car');
        if (!depCandidates.contains(dep) && !depLooksCars) continue;
        final item = CoreMainModel.fromMap(m);
        if ((item.id ?? '').toString().trim().isEmpty) continue;
        mergedByDepartment[item.id.toString()] = item;
      }
      final listByDepartment = mergedByDepartment.values.toList()
        ..sort((a, b) => (b.DateCreated ?? DateTime.fromMillisecondsSinceEpoch(0))
            .compareTo(a.DateCreated ?? DateTime.fromMillisecondsSinceEpoch(0)));
      final uncategorized = listByDepartment.where((item) {
        return item.CategoryId == null || item.CategoryId.toString().trim().isEmpty;
      }).toList();
      if (uncategorized.isNotEmpty) {
        _maplistCoreMain['__legacy_uncategorized__'] = uncategorized;
        notifyListeners();
      }
      if (categoriesSource.isEmpty && listByDepartment.isNotEmpty) {
        _maplistCoreMain['__cars_all__'] = listByDepartment;
        notifyListeners();
      }

      // إعلانات جديدة قد تصل أولاً إلى Firestore (core_items) مع CategoryId، بينما استعلام API
      // لا يعيدها بعد؛ ندمجها في نفس مفاتيح التصنيف حتى تظهر في شاشة بيع/شراء السيارات.
      final allowedCategoryIds = categoriesSource
          .map((c) => c.Categories.toString().trim())
          .where((s) => s.isNotEmpty)
          .toSet();
      for (final item in listByDepartment) {
        final catId = item.CategoryId?.toString().trim() ?? '';
        if (catId.isEmpty) continue;
        if (allowedCategoryIds.isNotEmpty &&
            !allowedCategoryIds.contains(catId)) {
          continue;
        }
        _maplistCoreMain.putIfAbsent(catId, () => []);
        final bucket = _maplistCoreMain[catId]!;
        final id = item.id?.toString() ?? '';
        if (id.isEmpty) continue;
        if (!bucket.any((e) => e.id.toString() == id)) {
          bucket.add(item);
        }
      }
      for (final key in _maplistCoreMain.keys.toList()) {
        final bucket = _maplistCoreMain[key];
        if (bucket == null || bucket.isEmpty) continue;
        bucket.sort((a, b) =>
            (b.DateCreated ?? DateTime.fromMillisecondsSinceEpoch(0)).compareTo(
                a.DateCreated ?? DateTime.fromMillisecondsSinceEpoch(0)));
      }
      notifyListeners();
    }
  }
}
