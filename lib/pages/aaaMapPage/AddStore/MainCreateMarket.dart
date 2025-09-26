import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:nanoid/nanoid.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'create_Attributes_screen.dart';
import 'create_market_add_info_screen.dart';
import 'create_market_description_screen.dart';
import 'create_market_image_cover_screen.dart';
import 'create_market_screen.dart';
import 'create_market_show_your_store_screen.dart';

import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathL;
import 'package:image/image.dart' as myimage;

class MainCreateMarket extends StatefulWidget {
  const MainCreateMarket({Key? key}) : super(key: key);

  @override
  State<MainCreateMarket> createState() => _MainCreateMarketState();
}

class _MainCreateMarketState extends State<MainCreateMarket> {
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
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ColorsConstant.background,
        elevation: 0,
        actions: [
          const Text(
            "معلومات المتجر",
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
  late GeneralProvider_provider
      generalProvider; // = Provider.of<GeneralProvider_provider>(context, listen: false);
  int AddEditMI = 1;
  late PageController _pageViewController;
  late TabController _tabController;
  int _currentPageIndex = 0;

  //GlobalKeyStatusForm_Provider
  // late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  @override
  void initState() {
    super.initState();
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    AddEditMI = generalProvider.viewStoresModelAddEdit;
    _pageViewController = PageController();
    _tabController = TabController(
        length: AddEditMI == 1 ? 6 : 5,
        vsync:
            this); // _tabController = TabController(length:AddEditMI==1? 7:6, vsync: this);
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
      alignment: Alignment.bottomCenter,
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
            Center(
              child: CreateMarketScreen(), //1
            ),

            if (AddEditMI == 1)
              Center(
                child: CreateMarketImageCoverScreen(), //2
              ),
            Center(
              child: create_Attributes_screen(), //3
            ),
            Center(
              child: CreateMarketDescriptionScreen(), //4
            ),
            Center(
              child: CreateMarketAddInfoScreen(), //5
            ),
            // Center(
            //   child: CreateMarketMapScreen(),//6
            // ),
            Center(
              child: CreateMarketShowYourStoreScreen(), //7
            ),
          ],
        ),
        Positioned(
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
                            _updateCurrentPageIndex(_currentPageIndex - 1);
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
        ),
        Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: () {
                if (_currentPageIndex < _tabController.length - 1) {
                  final globalKeyStatusForm_Provider =
                      Provider.of<GlobalKeyStatusForm_Provider>(context,
                          listen: false);

                  final generalProvider_provider =
                      Provider.of<GeneralProvider_provider>(context,
                          listen: false);
                  print(generalProvider_provider.storesModel.TitleStore);
                  if (globalKeyStatusForm_Provider.FormStateValidator == true) {
                    // globalKeyStatusForm_Provider.GkeyFormState.currentState!.save();
                    _updateCurrentPageIndex(_currentPageIndex + 1);
                  }
                } else {
                  _doRegister();

                  // _updateCurrentPageIndex(_currentPageIndex + 1);
                }
              },
              child:
                  Consumer<GlobalKeyStatusForm_Provider>(// Wrap with Consumer
                      builder: (context, cglobalKeyStatusForm_Provider, child) {
                return Container(
                  margin: const EdgeInsets.only(left: 10, right: 10),
                  height: 40,
                  alignment: Alignment.center,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: (cglobalKeyStatusForm_Provider.FormStateValidator ==
                            false)
                        ? ColorsConstant.appRed.withOpacity(0.8)
                        : Colors.indigo.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: beginSave == false
                      ? Text(
                          _currentPageIndex == 0
                              ? "معلومات متجر"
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
                );
              }),
            )),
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
    print('enter do it');
    final provider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    StoresModel storesModelFromData = provider.storesModel;
    int AddEditMode = provider.viewStoresModelAddEdit;
    // setState(() {
    //   // AddEditMode==2?
    //   isNotHaveImage =  false;
    //   //: isNotHaveImage =  aTitlePropertyForAllAppModelToAddFromUpload.datatoUpload != null ? false : true;
    // });

    try {
      if (AddEditMode == 1) {
        if (storesModelFromData.photoF == null) return;
        setState(() {
          beginSave = true;
        });

        String Filename = pathL.basename(storesModelFromData.photoF!.path);

        var FileMIME = lookupMimeType(
            Filename); //_photo.absolute;// await controller1.getFileMIME(event);
        var FileSize = await storesModelFromData.photoF!.length();
        var FileData = await storesModelFromData.photoF!.readAsBytes();
        var FileUrl = storesModelFromData.photoF!.path;
        var custom_length_id = nanoid(10);

        print(FileMIME);
        print(FileSize);
        // print(FileData);
        print(FileUrl);
        print(custom_length_id);
        var fileType = FileMIME!.split('/')[0];
        myimage.Image? image = await myimage.decodeImage(FileData);
        myimage.Image thumbnail =
            myimage.copyResize(image!, width: 512, height: 128);

//// Encode the thumbnail as a JPEG file
        List<int> thumbnailData = myimage.encodeJpg(thumbnail);
        Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

        String headerB64 = uint8ListTob64(FileData);
        String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);
        Filename = (custom_length_id + Filename);

        if (!(FileMIME == 'image/jpeg' || FileMIME == 'image/png')) return;

        final myUsersApp_Provider =
            Provider.of<MyUsersApp_Provider>(context, listen: false);

        storesModelFromData.setDynVal(
            StoresModel.StroeLogoImgFN(),
            MetaDataModel.fromMap({
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }));
        final listImage = [
          {
            "blop": headerB64,
            "blopthumbnail": thumbnailDataU8HeaderB64,
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }
        ];

        storesModelFromData.UserId = myUsersApp_Provider.userApp.id;

        // var Triggers =[
        //   {
        //     'tableName':UserApp.staticNameCollection(),
        //     'crudAction':'Update',
        //     'ValueAction':'role=\'store\'',
        //     'condition':'id=\'${myUsersApp_Provider.userApp.id}\'',
        //
        //   }
        // ];

        String id = await basicInfo.addAnyDocWithRetFun(
            StoresModel.staticNameCollection(),
            storesModelFromData.toJson(),
            myUsersApp_Provider.userApp.token.toString(),
            listImage,
            context,
            2);
        UserApp userApp = myUsersApp_Provider.userApp;
        var updateVal = {
          'role': 'store',
          'StoreID': id,
          'StoreName': storesModelFromData.TitleStore,
        };

        await basicInfo.updateDocFun(
            UserApp.staticNameCollection(),
            userApp.id.toString(),
            updateVal,
            myUsersApp_Provider.userApp.token.toString(),
            context);
        Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
        setState(() {
          beginSave = false;
        });

        // provider.setViewStoresModelAddEdit(0,  StoresModel.fromMapID('', StoresModel.staticToJsonID()));
      } else {
        setState(() {
          beginSave = true;
        });
        print('beginEdit storesModelFromData');

        final myUsersApp_Provider =
            Provider.of<MyUsersApp_Provider>(context, listen: false);

        await basicInfo.updateDocFun(
            StoresModel.staticNameCollection(),
            storesModelFromData.id.toString(),
            storesModelFromData.toJsonWithOutImage(),
            myUsersApp_Provider.userApp.token.toString(),
            context);

        setState(() {
          beginSave = false;
        });
        //toJsonWithOutImage

        //changeInfoStoreForJuhaProfile
        GStoreListManagement_provider _gStoreListManagement =
            Provider.of<GStoreListManagement_provider>(context, listen: false);
        if (_gStoreListManagement.storesModelOfJuhaProfile.id.toString() ==
            storesModelFromData.id.toString()) {
          _gStoreListManagement.changeInfoStoreForJuhaProfile(
              StoresModel.fromMap(storesModelFromData.toJsonWithOutImage()));
        }

        GSpecialLocalDataProvider gSpecialLocalDataProvider =
            Provider.of<GSpecialLocalDataProvider>(context, listen: false);
        gSpecialLocalDataProvider.setStoreModelToLocal(
            StoresModel.fromMap(storesModelFromData.toJsonID()));

        provider.setViewStoresModelAddEdit(
            0, StoresModel.fromMapID('', StoresModel.staticToJsonID()));
        Navigator.pop(context);
      }
    } catch (exp) {
      print('mohito 2');
      print(exp.toString());
      Navigator.pop(context);
    }
  }
}
