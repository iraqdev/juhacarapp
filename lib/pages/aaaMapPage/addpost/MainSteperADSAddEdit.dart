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
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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
                        ? SmoothPageIndicator(
                            controller: _pageViewController,
                            count: _tabController.length - 1,
                            effect: const ExpandingDotsEffect(
                              activeDotColor: Colors.indigo,
                              dotColor: Colors.grey,
                              paintStyle: PaintingStyle.fill,
                              // dotHeight: 16,
                              // dotWidth: 16,
                              // type: WormType.thinUnderground,
                            ),
                          )
                        : Text('تراجع للتعديل'),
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
                        if (globalKeyStatusForm_Provider.FormStateValidator ==
                            true) {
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
                        }
                      } else if (_currentPageIndex == 1) {
                        generalProvider = Provider.of<GeneralProvider_provider>(
                            context,
                            listen: false);
                        if (generalProvider.coreMainModel.ListMedia!.length >
                            0) {
                          _updateCurrentPageIndex(_currentPageIndex + 1);
                        }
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
    try {
      if (AddEditMode == 1) {
        print('t 1');
        if (coreMainModelFromData.ListMedia!.length == 0) return;
        if (coreMainModelFromData.ListAttributes!.length == 0) return;
        if (coreMainModelFromData.ListMedia!.length == 0) return;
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
        Map<String, dynamic> objRet = await basicInfo.addAnyDocWithRetObjFun(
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
        }

        print('end save');
      }
    } catch (exp) {
      print(exp.toString());
      print('error');
    } finally {
      setState(() {
        beginSave = false;
      });

      // Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
      //Navigator.pop(context);
      // generalProvider.setViewCoreMainModelAddEdit(0,  CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID()));
      // Simulating an asynchronous operation
      await Future.delayed(Duration(seconds: 1));

      // Check if the widget is still mounted before popping
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
        generalProvider.setViewCoreMainModelAddEdit(
            0, CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID()));
      }
    }
  }
}
