import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/FunServices/CompareTwoJson.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

// import 'create_market_add_info_screen.dart';
// import 'create_market_description_screen.dart';
// import 'create_market_image_cover_screen.dart';
// import 'create_market_map_screen.dart';
// import 'create_market_screen.dart';
// import 'create_market_show_your_store_screen.dart';

import 'ADsToView/ReviewPostDetailsScreen.dart';
import 'AddEdit_CoreDetails_SecondScreen.dart';
import 'AddMediaForCoreADSAT.dart';
import 'AddEdit_CoreADS_FirstScreen.dart';

class MainSteperADSAddEdit extends StatefulWidget {
  const MainSteperADSAddEdit({Key? key}) : super(key: key);

  @override
  State<MainSteperADSAddEdit> createState() => _MainSteperADSAddEditState();
}

class _MainSteperADSAddEditState extends State<MainSteperADSAddEdit> {
  late MyUsersApp_Provider myUsersApp_Provider;

  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "إضافة منشور",
          style: TextStyle(
              color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_forward,
              size: 30,
            ),
            color: Colors.black,
          ),
        ],
      ),

      // floatingActionButton:
      // floatingActionButtonLocation:
      // FloatingActionButtonLocation.miniCenterDocked,
      body: const PageViewExample(),
    );
  }
}

class PageViewExample extends StatefulWidget {
  const PageViewExample({super.key});

  @override
  State<PageViewExample> createState() => _PageViewExampleState();
}

class _PageViewExampleState extends State<PageViewExample>
    with TickerProviderStateMixin {
  late GCoreMainProvider gCoreMainProvider;
  late GeneralProvider_provider
      generalProvider; // = Provider.of<GeneralProvider_provider>(context, listen: false);
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  int AddEditMI = 1;
  late PageController _pageViewController;
  late TabController _tabController;
  int _currentPageIndex = 0;
  String pageKey = 'coreStage';

  bool _isStepOneReady() {
    final core = generalProvider.coreMainModel;
    final titleOk = core.Title.toString().trim().isNotEmpty;
    final governorateOk = core.Governorate.toString().trim().isNotEmpty;
    final currencyOk = core.currencyType.toString().trim().isNotEmpty &&
        core.currencyType.toString() != 'select';
    final priceOk = (core.PriceVal ?? 0) > 0;
    final isCars = _isCarsDepartment(core.DepartmentId.toString());
    if (isCars) {
      final modelOk = core.Description.toString().trim().isNotEmpty;
      final kmVal = int.tryParse(
            (core.NumberForContant ?? '')
                .toString()
                .replaceAll(RegExp(r'[^0-9]'), '')) ??
          0;
      final kmOk = kmVal > 0;
      return titleOk && governorateOk && modelOk && kmOk && priceOk;
    }
    return titleOk && governorateOk && currencyOk && priceOk;
  }

  bool _isWorkshopDepartment(String depId) {
    final id = depId.toLowerCase();
    if (id.contains('workshop') ||
        id.contains('service') ||
        id.contains('ورش') ||
        id.contains('ورشة') ||
        id.contains('صيانة') ||
        id.contains('خدمات')) {
      return true;
    }
    try {
      final dep = gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere(
        (d) => d.Department.toString().trim() == depId.trim(),
      );
      final ar = dep.DepartmentAr.toString().toLowerCase();
      return ar.contains('ورش') ||
          ar.contains('ورشة') ||
          ar.contains('صيانة') ||
          ar.contains('خدمات') ||
          ar.contains('workshop') ||
          ar.contains('service');
    } catch (_) {
      return false;
    }
  }

  bool _isCarsDepartment(String depId) {
    final id = depId.toLowerCase();
    if (id.contains('sellingvehicle') || id.contains('cars') || id.contains('car')) {
      return true;
    }
    try {
      final dep = gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere(
        (d) => d.Department.toString().trim() == depId.trim(),
      );
      final ar = dep.DepartmentAr.toString().toLowerCase();
      return ar.contains('سيار') || ar.contains('بيع');
    } catch (_) {
      return false;
    }
  }

  bool _isWorkshopFlow(CoreMainModel core) {
    final op = core.Operation.toString().trim().toLowerCase();
    if (op == 'workshop_flow') return true;
    final dep = core.DepartmentId.toString().trim();
    if (dep == 'workshop_general') return true;
    return _isWorkshopDepartment(dep);
  }

  //GlobalKeyStatusForm_Provider
  // late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  @override
  void initState() {
    super.initState();
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    AddEditMI = generalProvider.viewCoreMainModelAddEdit;
    _pageViewController = PageController();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _pageViewController.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Stack(
      alignment: Alignment.topCenter,
      children: <Widget>[
        PageView(
          pageSnapping: false,
          allowImplicitScrolling: false,
          physics: NeverScrollableScrollPhysics(),

          /// [PageView.scrollDirection] defaults to [Axis.h
          /// orizontal].
          /// Use [Axis.vertical] to scroll vertically.
          controller: _pageViewController,
          onPageChanged: _handlePageViewChanged,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: AddEdit_CoreADS_FirstScreen(key: UniqueKey()),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: AddMediaForCoreADSAllType(key: UniqueKey()),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: AddEdit_CoreDetails_SecondScreen(key: UniqueKey()),
            ),

            ReviewPostDetailsScreen(key: UniqueKey()),
            // Center(
            //   child: SuccessfulAddPostScreen(),
            // ),
          ],
        ),
        _currentPageIndex < _tabController.length - 1
            ? Positioned(
                bottom: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: Center(
                        child: _currentPageIndex > 0
                            ? IconButton(
                                onPressed: () {
                                  final globalKeyStatusForm_Provider =
                                      Provider.of<GlobalKeyStatusForm_Provider>(
                                          context,
                                          listen: false);
                                  globalKeyStatusForm_Provider
                                      .setKeyFormStateGK(true);
                                  _updateCurrentPageIndex(
                                      _currentPageIndex - 1);
                                },
                                icon: Icon(Icons.arrow_back_ios_sharp))
                            : SizedBox.shrink(),
                      ),
                    ),
                    _currentPageIndex < _tabController.length - 1
                        ? Text(
                            'الخطوة ${_currentPageIndex + 1} من ${_tabController.length - 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.indigo,
                            ),
                          )
                        : const Text('تراجع للتعديل'),
                  ],
                ),
              )
            : SizedBox.shrink(),
        _currentPageIndex < _tabController.length - 1
            ? Positioned(
                bottom: _currentPageIndex < _tabController.length - 1 ? 50 : 20,
                left: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () async {
                    if (_currentPageIndex < _tabController.length - 1) {
                      final globalKeyStatusForm_Provider =
                          Provider.of<GlobalKeyStatusForm_Provider>(context,
                              listen: false);

                      if (_currentPageIndex == 0) {
                        if (_isStepOneReady()) {
                          CoreMainModel coreMainModelFromData =
                              generalProvider.coreMainModel;
                          CoreMainModel coreMainModelFromDataFix =
                              generalProvider.coreMainModelFix;
                          int AddEditMode =
                              generalProvider.viewCoreMainModelAddEdit;

                          if (AddEditMode == 2) {
                            bool haveChange = false;
                            coreMainModelFromData
                                .toJsonWithoutElements()
                                .forEach((key, value) {
                              coreMainModelFromDataFix
                                  .toJsonWithoutElements()
                                  .forEach((keyFix, valueFix) {
                                if ((key == keyFix) && (value != valueFix)) {
                                  print('$key != $key');
                                  print('$value != $valueFix');
                                  haveChange = true;
                                }
                              });
                            });
                            //فقط في حالة اكو تغيير يتم الحفظ
                            if (haveChange == true) {
                              setState(() {
                                beginSave = true;
                              });
                              print('beginEdit coreMainModelFromData');
                              final myUsersApp_Provider =
                                  Provider.of<MyUsersApp_Provider>(context,
                                      listen: false);
                              coreMainModelFromData.FullText =
                                  CentralGetCOREWithTypeFilter()
                                      .getValueInfoForFullText(
                                          context,
                                          'core',
                                          coreMainModelFromData,
                                          gSpecialLocalDataProvider);
                              print('FullText');
                              print(coreMainModelFromData.FullText);
                              await basicInfo.updateDocFun(
                                  CoreMainModel.staticNameCollection(),
                                  coreMainModelFromData.id.toString(),
                                  coreMainModelFromData.toJsonWithoutElements(),
                                  myUsersApp_Provider.userApp.token.toString(),
                                  context);
                              generalProvider.setViewCoreMainModelEdit(
                                  AddEditMode,
                                  coreMainModelFromData,
                                  CoreMainModel.fromMap(
                                      coreMainModelFromData.toJsonID()));
                              gCoreMainProvider.updateItem(
                                  context, pageKey, coreMainModelFromData);
                              setState(() {
                                beginSave = false;
                              });
                              await Future.delayed(Duration(milliseconds: 300));
                            }

                            _updateCurrentPageIndex(_currentPageIndex + 1);
                          } else {
                            _updateCurrentPageIndex(_currentPageIndex + 1);
                          }
                        } else {
                          if (context.mounted) {
                            final core = generalProvider.coreMainModel;
                            final isCars = _isCarsDepartment(
                                core.DepartmentId.toString());
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  isCars
                                      ? 'اكمل: عنوان الإعلان، موديل السيارة، الكيلومترات، المحافظة، والسعر'
                                      : 'اكمل: اسم الورشة، المحافظة، العملة، والسعر',
                                  textDirection: TextDirection.rtl,
                                ),
                              ),
                            );
                          }
                        }
                      } else if (_currentPageIndex == 1) {
                        // خطوة الوسائط اختيارية الآن (صور فقط)، فيمكن المتابعة بدون مرفقات.
                        _updateCurrentPageIndex(_currentPageIndex + 1);
                      } else if (_currentPageIndex == 2) {
                        if (globalKeyStatusForm_Provider.FormStateValidator ==
                            true) {
                          CoreMainModel coreMainModelFromData =
                              generalProvider.coreMainModel;
                          CoreMainModel coreMainModelFromDataFix =
                              generalProvider.coreMainModelFix;
                          int AddEditMode =
                              generalProvider.viewCoreMainModelAddEdit;

                          if (AddEditMode == 2) {
                            bool haveChange2 = false;
                            final listAtrNew =
                                coreMainModelFromData.ListAttributes;
                            final listAtrFix =
                                coreMainModelFromDataFix.ListAttributes;

                            int LANLenght = listAtrNew!.length;
                            int LAFLenght = listAtrFix!.length;

                            if (LANLenght != LAFLenght) {
                              haveChange2 = true;
                            } else {
                              for (int i = 0; i < LANLenght; ++i) {
                                // listAtrNew[i].Core_id = coreMainModelFromData.id;
                                // listAtrFix[i].Core_id = coreMainModelFromData.id;

                                final jsonItemNew =
                                    listAtrNew[i].toJsonToCompare();
                                final jsonItemFix =
                                    listAtrFix[i].toJsonToCompare();
                                bool areJsonObjectsEqual = compareJsonObjects(
                                    jsonItemNew, jsonItemFix);
                                if (areJsonObjectsEqual == false) {
                                  print('haveChange2 = $haveChange2');
                                  print(jsonItemNew);
                                  print(jsonItemFix);

                                  haveChange2 = true;
                                }
                                // jsonItemNew.forEach((key, value) {
                                //   jsonItemFix.forEach((keyFix, valueFix) {
                                //     if((key == keyFix) && (value != valueFix)){
                                //       print('$key != $key');
                                //       print('$value != $valueFix');
                                //       haveChange=true;
                                //     }
                                //   });
                                // });
                              }
                            }

                            //فقط في حالة اكو تغيير يتم الحفظ
                            if (haveChange2 == true) {
                              setState(() {
                                beginSave = true;
                              });
                              print('beginEdit coreMainModelFromData');
                              final myUsersApp_Provider =
                                  Provider.of<MyUsersApp_Provider>(context,
                                      listen: false);
                              coreMainModelFromData.FullText =
                                  CentralGetCOREWithTypeFilter()
                                      .getValueInfoForFullText(
                                          context,
                                          'core',
                                          coreMainModelFromData,
                                          gSpecialLocalDataProvider);
                              print('FullText');
                              print(coreMainModelFromData.FullText);
                              await basicInfo.updateDocFun(
                                  CoreMainModel.staticNameCollection(),
                                  coreMainModelFromData.id.toString(),
                                  coreMainModelFromData
                                      .toJsonSpecifiedElement(),
                                  myUsersApp_Provider.userApp.token.toString(),
                                  context);
                              gCoreMainProvider.updateItem(
                                  context, pageKey, coreMainModelFromData);
                              generalProvider.setViewCoreMainModelEdit(
                                  AddEditMode,
                                  coreMainModelFromData,
                                  CoreMainModel.fromMap(
                                      coreMainModelFromData.toJsonID()));
                              setState(() {
                                beginSave = false;
                              });
                              await Future.delayed(Duration(milliseconds: 300));
                            }

                            _updateCurrentPageIndex(_currentPageIndex + 1);
                          } else {
                            _updateCurrentPageIndex(_currentPageIndex + 1);
                          }
                        } else {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'اكمل الحقول المطلوبة قبل المتابعة',
                                  textDirection: TextDirection.rtl,
                                ),
                              ),
                            );
                          }
                        }
                      }
                    } else {
                      // _doRegister();

                      // _updateCurrentPageIndex(_currentPageIndex + 1);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    height:
                        _currentPageIndex < _tabController.length - 1 ? 40 : 80,
                    alignment: Alignment.center,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: _currentPageIndex < _tabController.length - 1
                          ? Colors.indigo.withOpacity(0.8)
                          : ColorsConstant.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: beginSave == false
                        ? Text(
                            _currentPageIndex == 0
                                ? "اكمال المعلومات"
                                : _currentPageIndex < _tabController.length - 1
                                    ? 'التالي'
                                    : 'حفظ',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          )
                        : SizedBox(
                            width: 50,
                            child: Center(child: CircularProgressIndicator()),
                          ),
                  ),
                ))
            : Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Container(
                    color: Colors.white38,
                    height: 80,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //تراجع للتعديل
                        GestureDetector(
                          onTap: () {
                            final globalKeyStatusForm_Provider =
                                Provider.of<GlobalKeyStatusForm_Provider>(
                                    context,
                                    listen: false);
                            globalKeyStatusForm_Provider
                                .setKeyFormStateGK(true);
                            _updateCurrentPageIndex(_currentPageIndex - 1);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 10, right: 1),
                            height: 60,
                            alignment: Alignment.center,
                            width: (MediaQuery.of(context).size.width / 2) - 20,
                            decoration: BoxDecoration(
                              color: Colors.redAccent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: beginSave == false
                                ? Text(
                                    'تراجع للتعديل',
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 20),
                                  )
                                : SizedBox(
                                    width: 50,
                                    child: Center(
                                        child: CircularProgressIndicator())),
                          ),
                        ),
                        //حفظ ونشر الاعلان
                        GestureDetector(
                          onTap: () {
                            // int AddEditMode = generalProvider.viewCoreMainModelAddEdit;
                            //
                            // if(AddEditMode==1){
                            _doRegister();
                            // }
                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 1, right: 10),
                            height: 60,
                            alignment: Alignment.center,
                            width: (MediaQuery.of(context).size.width / 2) - 20,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: beginSave == false
                                ? Text(
                                    generalProvider.viewCoreMainModelAddEdit ==
                                            1
                                        ? 'حفظ الاعلان'
                                        : 'نشر',
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 20),
                                  )
                                : SizedBox(
                                    width: 50,
                                    child: Center(
                                        child: CircularProgressIndicator())),
                          ),
                        ),
                      ],
                    ))),
      ],
    );
  }

  void _handlePageViewChanged(int currentPageIndex) {
    if (!_isOnDesktopAndWeb) {
      return;
    }
    _tabController.index = currentPageIndex;
    setState(() {
      _currentPageIndex = currentPageIndex;
    });
  }

  Future<void> _updateCurrentPageIndex(int index) async {
    print(index);
    if (index >= _tabController.length) {
      index = 0;
    }
    if (index < 0) {
      index = 0;
      return;
    }
    _tabController.index = index;
    await _pageViewController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
    _handlePageViewChanged(index);
  }

  bool get _isOnDesktopAndWeb {
    if (kIsWeb) {
      return true;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.macOS:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return true;
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.fuchsia:
        return true;
    }
  }

  bool beginSave = false;
  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();
  Future _doRegister() async {
    //CREATE INDEX idx_list_attributes ON public."CoreMainModel" USING GIN ("ListAttributes");
    setState(() {
      beginSave = true;
    });
    CoreMainModel coreMainModelFromData = generalProvider.coreMainModel;
    int AddEditMode = generalProvider.viewCoreMainModelAddEdit;
    /// لا نغلق شاشة الإضافة إلا بعد نجاح الحفظ (كان finally يعمل pop حتى عند return مبكر فيتحقق المستخدم أن الإعلان نُشر وهو لم يُحفظ).
    var shouldPopRoute = false;
    try {
      if (AddEditMode == 1) {
        print('t 1');
        final isWorkshopFlow = coreMainModelFromData.CoreOrAsk.toString().toLowerCase() != 'ask' &&
            _isWorkshopFlow(coreMainModelFromData);
        final isCarsFlow = coreMainModelFromData.CoreOrAsk.toString().toLowerCase() != 'ask' &&
            _isCarsDepartment(coreMainModelFromData.DepartmentId.toString());
        if (isCarsFlow) {
          final imageCount = coreMainModelFromData.ListMedia
                  ?.where((m) => m.ViewerType.toString() == 'Image')
                  .length ??
              0;
          final titleOk = coreMainModelFromData.Title.toString().trim().isNotEmpty;
          final modelOk = coreMainModelFromData.Description.toString().trim().isNotEmpty;
          final govOk = coreMainModelFromData.Governorate.toString().trim().isNotEmpty;
          final priceOk = (coreMainModelFromData.PriceVal ?? 0) > 0;
          final kmText = coreMainModelFromData.NumberForContant.toString();
          final kmVal = int.tryParse(kmText.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
          final kmOk = kmVal > 0;
          if (!titleOk || !modelOk || !govOk || !priceOk || !kmOk || imageCount < 1 || imageCount > 6) {
            if (context.mounted) {
              final parts = <String>[];
              if (!titleOk) parts.add('العنوان');
              if (!modelOk) parts.add('الموديل');
              if (!govOk) parts.add('المحافظة');
              if (!priceOk) parts.add('السعر');
              if (!kmOk) parts.add('الكيلومترات');
              if (imageCount < 1 || imageCount > 6) {
                parts.add('الصور (من 1 إلى 6)');
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'لم يُحفظ الإعلان. أكمل: ${parts.join('، ')}',
                    textDirection: TextDirection.rtl,
                  ),
                ),
              );
            }
            return;
          }
          coreMainModelFromData.currencyType = 'دولار';
          coreMainModelFromData.ShowPrice = 'public';
        }
        if (!isWorkshopFlow && !isCarsFlow && coreMainModelFromData.ListAttributes!.length == 0) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'لم يُحفظ الإعلان. أكمل الحقول المطلوبة',
                  textDirection: TextDirection.rtl,
                ),
              ),
            );
          }
          return;
        }
        setState(() {
          beginSave = true;
        });
        if (coreMainModelFromData.CoreOrAsk.toString().trim().isEmpty) {
          coreMainModelFromData.CoreOrAsk = 'core';
        }
        if (coreMainModelFromData.ActionBackOffice.toString().trim().isEmpty) {
          coreMainModelFromData.ActionBackOffice = 'pending';
        }
        // isWorkshopFlow محسوب أعلاه ويستخدم هنا لضمان وسم الورشة قبل الحفظ.
        if (isWorkshopFlow) {
          coreMainModelFromData.Operation = 'workshop_flow';
          coreMainModelFromData.ActionBackOffice = 'pending';
          coreMainModelFromData.Status_Show = 'offline';
        }
        if (isCarsFlow) {
          if (coreMainModelFromData.CategoryId.toString().trim().isEmpty) {
            try {
              final firstCarsCategory = gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere(
                (c) =>
                    c.DepartmentId.toString().trim() ==
                    coreMainModelFromData.DepartmentId.toString().trim(),
              );
              coreMainModelFromData.CategoryId = firstCarsCategory.Categories.toString();
            } catch (_) {}
          }
          coreMainModelFromData.ActionBackOffice = 'pending';
          coreMainModelFromData.Status_Show = 'online';
        }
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
        final payload = coreMainModelFromData.toJson();
        if (isWorkshopFlow) {
          payload['IsWorkshop'] = true;
          payload['Operation'] = 'workshop_flow';
          payload['ActionBackOffice'] = 'pending';
          payload['Status_Show'] = 'offline';
          payload['DateUpdate'] = DateTime.now().toIso8601String();
        }
        Map<String, dynamic> objRet = await basicInfo.addAnyDocWithRetObjFun(
            CoreMainModel.staticNameCollection(),
            payload,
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
          gCoreMainProvider.addItem(context, pageKey, coreMainModelreturn);

          if (myUsersApp_Provider.userApp.role.toString() == 'store') {
            final _gStoreListManagement =
                Provider.of<GStoreListManagement_provider>(context,
                    listen: false);
            if (myUsersApp_Provider.userApp.StoreID.toString() ==
                _gStoreListManagement.storesModelOfJuhaProfile.id.toString()) {
              gCoreMainProvider.addItem(
                  context, 'coreProfile', coreMainModelFromData);
            }
          } else {
            final _gStoreListManagement =
                Provider.of<GStoreListManagement_provider>(context,
                    listen: false);
            if (myUsersApp_Provider.userApp.id.toString() ==
                _gStoreListManagement.userOfJuhaProfile.id.toString()) {
              gCoreMainProvider.addItem(
                  context, 'coreProfile', coreMainModelFromData);
            }
          }
          Provider.of<CountAllTypeProvider>(context, listen: false)
              .addRemoveCore(context, 1);
          shouldPopRoute = true;
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'تعذر حفظ الإعلان. تحقق من الاتصال وحاول مرة أخرى',
                  textDirection: TextDirection.rtl,
                ),
              ),
            );
          }
        }

        print('end save');
      } else {
        // تعديل إعلان: السلوك السابق كان إغلاق الشاشة بعد _doRegister دون منطق حفظ هنا
        shouldPopRoute = true;
      }
    } catch (exp) {
      print(exp.toString());
      print('error');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'خطأ أثناء الحفظ: ${exp.toString()}',
              textDirection: TextDirection.rtl,
            ),
          ),
        );
      }
    } finally {
      setState(() {
        beginSave = false;
      });
    }
    if (shouldPopRoute && context.mounted && Navigator.of(context).canPop()) {
      await Future.delayed(const Duration(seconds: 1));
      if (!context.mounted) return;
      Navigator.of(context).pop();
      generalProvider.setViewCoreMainModelAddEdit(
          0, CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID()));
    }
  }
}
