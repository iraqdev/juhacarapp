import 'dart:async';
import 'dart:ui';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/AddStore/MainCreateMarket.dart';
import 'package:juhacar/pages/aaaMapPage/FilterStageDir/FilterStagePageMain.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/view_mode_post/widget/ItemForuserTile.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';

import 'dart:io';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:nanoid/nanoid.dart';
import 'dart:typed_data';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;
import 'package:shimmer/shimmer.dart';

//https://blog.logrocket.com/how-to-add-sliverappbar-to-your-flutter-app/
class StoreProfileScreen extends StatefulWidget {
  const StoreProfileScreen({Key? key}) : super(key: key);

  @override
  State<StoreProfileScreen> createState() => _StoreProfileScreenState();
}

class _StoreProfileScreenState extends State<StoreProfileScreen> {
  bool _pinned = true;
  bool _snap = false;
  bool _floating = false;
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late GeneralProvider_provider generalProvider;
  late StoresModel storeModel;
  late GCoreMainProvider gCoreMainProvider;
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;
  Color _textColor = Colors.black54;
  double offset = 150;
  String pageKey = 'storeManage';
  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    storeModel =
        StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);

    Future.microtask(() => gCoreMainProvider.getData(
        context,
        pageKey,
        'core',
        false,
        gSpecialLocalDataProvider.storesModel.id.toString(),
        [],
        [],
        [],
        'DESC'));
  }

  double sizeSilver = 250;
  bool get _isSliverAppBarExpanded {
    return _scrollController.hasClients &&
        _scrollController.offset > (sizeSilver - kToolbarHeight);
  }

  bool lastStatus = true;

  void _onScroll() {
    print('begin scroll');
    final screenHeight = MediaQuery.of(context).size.height;
    final offset = screenHeight * 0.15; // 8% of screen height
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent + offset) {
      print('begin _reloadsearchCorBySubmit');
      _reloadsearchCorBySubmit(context);
    }

    if (lastStatus != _isSliverAppBarExpanded) {
      lastStatus = _isSliverAppBarExpanded;
      setState(() {});
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> getTokenFromFCM() async {
    try {
      String? token = await FirebaseMessaging.instance.getToken();
      print(token);
      final notificationSettings =
          await FirebaseMessaging.instance.requestPermission(provisional: true);

// For apple platforms, ensure the APNS token is available before making any FCM plugin API calls
//       final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
//       if (apnsToken != null) {
      // APNS token is available, make FCM plugin API requests...
      print(await FirebaseMessaging.instance.getToken());
      // print(aPNS);
      // }
    } on Exception catch (e) {
      // TODO
      print('FirebaseMessaging' + e.toString());
    }
    /*
   import UIKit
import Flutter
import FirebaseCore
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
//    GeneratedPluginRegistrant.register(with: self)
      FirebaseApp.configure() //add this before the code below
      GeneratedPluginRegistrant.register(with: self)
      // TODO: Add your Google Maps API key
      GMSServices.provideAPIKey("AIzaSyAg-9CGvyzupKzg1oIftmolTbf4dBiI43M")

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
    */
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsConstant.background,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: <Widget>[
          SliverAppBar(
            elevation: 0,
            automaticallyImplyLeading: false,
            pinned: true,
            floating: false,
            expandedHeight: sizeSilver,
            leadingWidth: 120,
            backgroundColor: Colors.black87,
            centerTitle: true,
            leading: Row(
              children: [
                ButtonChangeImageStore(
                  sttausSilver: lastStatus,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.black.withOpacity(0.5),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white70, width: 2.0),
                        borderRadius: BorderRadius.circular(50.0),
                      ),
                      child: IconButton(
                        icon: Icon(Icons.edit, color: Colors.white, size: 22),
                        onPressed: () async {
                          // bool granted =await PermissionHelper.requestLocationPermission(context);
                          // if(granted){
                          StoresModel storeModel = StoresModel.fromMap(
                              gSpecialLocalDataProvider.storesModel.toJsonID());
                          generalProvider.setViewStoresModelAddEdit(
                              2, storeModel);
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => MainCreateMarket()));
                          // }else{
                          //   Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
                          // }
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            title: Container(
              // decoration: BoxDecoration(
              //   gradient: LinearGradient(
              //     colors: [Colors.black.withOpacity(0.7), Colors.transparent],
              //     begin: Alignment.bottomCenter,
              //     end: Alignment.topCenter,
              //   ),
              // ),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                storeModel.TitleStore.toString(),
                style: TextStyle(
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      offset: Offset(1.0, 1.0),
                      blurRadius: 2.0,
                      color: Color.fromARGB(150, 0, 0, 0),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.arrow_forward_rounded,
                    color: Colors.white, size: 22),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                storeModel.TitleStore.toString(),
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
              ),
              background: StoreImageCover(),
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(50.0),
              child: Container(
                color: Colors.grey[200],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          StoreSVGButton(
                            color: Colors.grey[200],
                            icon: ImageLinksConstant.adsIcon,
                            title: 'اضافة اعلان',
                            ontap: () {
                              CoreMainModel coreMainModel =
                                  CoreMainModel.fromMap(
                                      CoreMainModel.staticToJsonID());
                              AddADSFunServicesG(
                                  context, 1, coreMainModel, false);
                            },
                          ),
                          Container(
                            width: 1,
                            height: 40,
                            color: Colors.black,
                          ),
                          // StoreSVGButton(
                          //   color: Colors.grey[200],
                          //   icon: ImageLinksConstant.rocket,
                          //   title: 'باقات المتجر',
                          //   ontap: () {
                          //
                          //     Navigator.of(context).pushNamed('/MainWalletStage');
                          //     //AdsMangerScreen
                          //   },
                          // ),
                          // Container(
                          //   width: 1,
                          //   height: 40,
                          //   color: Colors.black,
                          // ),
                          // StoreSVGButton(
                          //   color: Colors.grey[200],
                          //   icon: ImageLinksConstant.viewIcon,
                          //   title: 'احصائيات',
                          //   ontap: () {},
                          // ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 50,
                      child: PopupMenuButton<String>(
                        icon: Icon(Icons.more_vert,
                            color: Colors.black87), // Customize your icon here
                        // onSelected: (int result) {
                        //   // Handle your selection
                        //   print(result);
                        // },
                        onSelected: (String result) {
                          // Handle your selection
                          switch (result) {
                            case 'search':
                              _showSearchDialog(context);
                              break;
                            case 'filter':
                              print('Filter selected');
                              _showFilterDialog(context);
                              break;
                              // case 'statistics':
                              //   Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //       builder: (context) => CoreMainReportPage(coreMainModel: coreMainModel),
                              //     ),
                              //   );
                              break;
                            default:
                              break;
                          }
                        },
                        itemBuilder: (BuildContext context) =>
                            <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: 'search',
                            child: ListTile(
                              leading: Icon(Icons.search),
                              title: Text('Search'),
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: 'filter',
                            child: ListTile(
                              leading: Icon(Icons.filter_list),
                              title: Text('Filter'),
                            ),
                          ),
                          // PopupMenuItem<String>(
                          //   value: 'statistics',
                          //   child: ListTile(
                          //     leading: Icon(Icons.bar_chart),
                          //     title: Text('Statistics'),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (words.length > 0)
            SliverToBoxAdapter(
              child: Container(
                height: 50,
                color: Colors.grey[200],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: Colors.black87, // Color of the top border
                              width: 0.5, // Width of the top border
                            ),
                          ),
                        ), //
                        height: 50.0, // Fixed height for the ListView
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: words.length,
                            itemBuilder: (context, index) {
                              final word = words[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Chip(
                                  label: Text(word),
                                  onDeleted: () {
                                    setState(() {
                                      words.removeAt(index);
                                    });
                                    _searchCorBySubmit(context);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Consumer<FilterProvider>(
            builder: (context, filterProvider, child) {
              return SliverToBoxAdapter(
                child: filterProvider.listAnyListModelSelected.isEmpty
                    ? SizedBox.shrink()
                    : Container(
                        height: 50,
                        color: Colors.grey[200],
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    top: BorderSide(
                                      color: Colors
                                          .black87, // Color of the top border
                                      width: 0.5, // Width of the top border
                                    ),
                                  ),
                                ), //
                                height:
                                    50.0, // Fixed height f/ Fixed height for the ListView
                                child: Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: filterProvider
                                        .listAnyListModelSelected.length,
                                    itemBuilder: (context, index) {
                                      final word = filterProvider
                                          .listAnyListModelSelected[index];
                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8.0),
                                        child: Chip(
                                          label:
                                              Text(word.ValueTitle.toString()),
                                          onDeleted: () {
                                            setState(() {
                                              filterProvider
                                                  .removeSelectedFromList(word
                                                      .idaVAlaue
                                                      .toString());
                                            });
                                            _searchCorBySubmit(context);
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
              );
            },
          ),
          Consumer<GCoreMainProvider>(
            builder: (context, gcProvider, child) {
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (gcProvider.getLocalDataCoreMainModel(pageKey).length ==
                        0) {
                      return gcProvider.isLoading
                          ?
                          // Center(child:
                          // Container(
                          //   height: MediaQuery.of(context).size.height * 0.51,
                          //   width: MediaQuery.of(context).size.width * 0.98,
                          // )
                          // )
                          Center(
                              child: Shimmer.fromColors(
                                baseColor: Colors.grey.withOpacity(0.5),
                                highlightColor: Colors.white.withOpacity(0.7),
                                child: Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.51,
                                  width:
                                      MediaQuery.of(context).size.width * 0.98,
                                  margin: const EdgeInsets.symmetric(
                                      vertical: 20, horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.3),
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                          sigmaX: 10, sigmaY: 10),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.1),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : Center(child: Text('لاتوجد عناصر لعرضها'));
                    }
                    if (index ==
                        gcProvider.getLocalDataCoreMainModel(pageKey).length) {
                      return gcProvider.isLoading
                          ? Center(child: CircularProgressIndicator())
                          : SizedBox.shrink();
                    }

                    return
                        //ItemForAdminTile(
                        ItemForuserTile(
                      key: ValueKey(gcProvider
                          .getLocalDataCoreMainModel(pageKey)[index]
                          .DateUpdate!
                          .millisecondsSinceEpoch
                          .toString()),
                      coreMainModel:
                          gcProvider.getLocalDataCoreMainModel(pageKey)[index],
                      index: index,
                      onRemove: () {
                        gcProvider.removeItem(context, pageKey, true, index);
                        Provider.of<CountAllTypeProvider>(context,
                                listen: false)
                            .addRemoveCore(context, -1);
                      },
                      token: myUsersApp_Provider.userApp.token.toString(),
                      imagePath: gcProvider
                          .getLocalDataCoreMainModel(pageKey)[index]
                          .ListMedia!
                          .firstWhere(
                              (element) => element.ViewerType == 'Image',
                              orElse: () => CoreMediaTable.fromMap(
                                  CoreMediaTable.staticToJsonID()))
                          .MediaPath!
                          .filename
                          .toString(),
                      gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                      titleValueProperty: CentralGetCOREWithTypeFilter()
                          .getValueInfoForTitle(
                              context,
                              'core',
                              gcProvider
                                  .getLocalDataCoreMainModel(pageKey)[index],
                              gSpecialLocalDataProvider),
                      titleDepartment: CentralGetCOREWithTypeFilter()
                          .getDepartmentForTitle(
                              context,
                              gcProvider
                                  .getLocalDataCoreMainModel(pageKey)[index],
                              gSpecialLocalDataProvider),
                      titleCategory: CentralGetCOREWithTypeFilter()
                          .getCategoriesForTitle(
                              context,
                              gcProvider
                                  .getLocalDataCoreMainModel(pageKey)[index],
                              gSpecialLocalDataProvider),
                      myUsersApp_Provider: myUsersApp_Provider,
                      //gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere((elementDepartment) => elementDepartment.Categories.toString()== coreMainModel.CategoryId.toString(),orElse: ()=> new SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID())).CategoriesAr.toString()
                    );
                  },
                  childCount:
                      gcProvider.getLocalDataCoreMainModel(pageKey).length + 1,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    words = [];
    words.clear();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => FilterStagePageMain(
          onFilterApplied: () => _searchCorBySubmit(context),
        ),
      ),
    );
  }

  void _showSearchDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        TextEditingController searchController = TextEditingController();

        return AlertDialog(
          title: Text('Search'),
          content: TextField(
            controller: searchController,
            decoration: InputDecoration(hintText: 'Enter search term'),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Search'),
              onPressed: () {
                String searchTerm = searchController.text;
                Navigator.of(context).pop();
                SearchCore(searchTerm, context);
              },
            ),
          ],
        );
      },
    );
  }

  List<String> words = [];

  void SearchCore(String searchTerm, BuildContext context) {
    words.clear();
    words = searchTerm
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    setState(() {});
    _searchCorBySubmit(context);
  }

  bool isLoading = false;

  void _showLoadingIndicator() {
    setState(() {
      isLoading = true;
    });
  }

  void _hideLoadingIndicator() {
    setState(() {
      isLoading = false;
    });
  }

  void _searchCorBySubmit(BuildContext context) async {
    gCoreMainProvider.clearList(pageKey);
    _showLoadingIndicator();

    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);

    await Future.microtask(() => gCoreMainProvider.getData(
        context,
        pageKey,
        'core',
        false,
        gSpecialLocalDataProvider.storesModel.id.toString(),
        [],
        words,
        filterProvider.listAnyListModelSelected,
        filterProvider.sortDir));
    _hideLoadingIndicator();
  }

  void _reloadsearchCorBySubmit(BuildContext context) async {
    _showLoadingIndicator();
    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    await Future.microtask(() => gCoreMainProvider.loadMoreData(
        context,
        pageKey,
        'core',
        false,
        gSpecialLocalDataProvider.storesModel.id.toString(),
        1,
        gCoreMainProvider.getLocalDataCoreMainModel(pageKey).length,
        [],
        words,
        filterProvider.listAnyListModelSelected,
        filterProvider.sortDir));
    _hideLoadingIndicator();
  }
}

class StoreImageCover extends StatelessWidget {
  const StoreImageCover({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    GSpecialLocalDataProvider gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    GeneralProvider_provider generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    StoresModel storeModel =
        StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    MyUsersApp_Provider myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    return SizedBox(
      height: 280,
      child: Stack(
        children: [
          SizedBox(
            height: 242,
            width: double.infinity,
            child: Consumer<GSpecialLocalDataProvider>(
                builder: (context, cart, child) {
              return ClipRRect(
                  borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(50),
                      bottomLeft: Radius.circular(50)),
                  child: Image.network(
                    //userApp.urlImageAvatar!['filename'].toString()
                    // '${firebaseUploadPublicUrl("thumbnail"+storeModel.StroeLogoImg!['filename'].toString())}',
                    '${firebaseUploadPublicUrl(cart.storesModel.StroeLogoImg!.filename.toString())}',
                    loadingBuilder: (BuildContext context, Widget child,
                        ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    fit: BoxFit.fitHeight,
                    errorBuilder: (context, exception, stackTrack) => Icon(
                      Icons.error,
                      size: 32,
                    ),
                    height: 114,
                    width: 114,
                    // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                    headers: {
                      'Content-Type': 'application/json; charset=UTF-8',
                      'x-auth-token':
                          myUsersApp_Provider.userApp.token.toString(),
                    },
                  ));
            }),
          ),
          //exit
          // Positioned(
          //     top: 60,
          //     right: 25,
          //     child: InkWell(
          //       onTap: (){
          //         Navigator.pop(context);
          //       },
          //       child: CircleAvatar(
          //         radius: 22,
          //         backgroundColor: Colors.black.withOpacity(0.5),
          //         child: const Icon(
          //           CupertinoIcons.forward,
          //           color: Colors.white,
          //         ),
          //       ),
          //     )),

          //buttonuploadprofileStore
          // Positioned(
          //     top: 60,
          //     left: 25,
          //     child: ButtonChangeImageStore()
          // ),
          // //info
          // Positioned(
          //     top: 215,
          //     right: 25,
          //     child: CircleAvatar(
          //       radius: 22,
          //       backgroundColor: Colors.black.withOpacity(0.5),
          //       child: const Icon(
          //         CupertinoIcons.info,
          //         color: Colors.white,
          //       ),
          //     )),

          // Positioned(
          //     top: 215,
          //     left:20, //MediaQuery.of(context).size.width * 0.23,
          //     right: 20,
          //     child:
          //     InkWell(
          //       onTap: (){
          //         StoresModel storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
          //         generalProvider.setViewStoresModelAddEdit(2, storeModel);
          //         Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  MainCreateMarket()));
          //       },
          //       child: Container(
          //         height: 42,
          //         width: 220,
          //         decoration: BoxDecoration(
          //             color: ColorsConstant.eerieBlack.withOpacity(0.4),
          //             borderRadius: BorderRadius.circular(24),
          //             boxShadow: [
          //               BoxShadow(
          //                   offset: const Offset(0, 4),
          //                   blurRadius: 8,
          //                   color: Colors.black.withOpacity(0.225)),
          //             ]),
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.start,
          //           crossAxisAlignment: CrossAxisAlignment.center,
          //           children: [
          //             Padding(
          //               padding: const EdgeInsets.all(8.0),
          //               child: Container(
          //                   alignment: Alignment.center,
          //                   width: 20,
          //                   padding: const EdgeInsets.only(left: 3),
          //                   decoration: BoxDecoration(
          //                       shape: BoxShape.circle,
          //                       border:
          //                           Border.all(color: Colors.white, width: 1.5)),
          //                   child: const Center(
          //                     child: Icon(
          //                       Icons.edit,
          //                       color: Colors.white,
          //                       size: 10,
          //                     ),
          //                   )),
          //             ),
          //             const SizedBox(
          //               width: 10,
          //             ),
          //              Expanded(
          //                child: Row(
          //                  mainAxisAlignment: MainAxisAlignment.end,
          //                  crossAxisAlignment: CrossAxisAlignment.center,
          //                  children: [
          //                    Padding(
          //                      padding: const EdgeInsets.all(8.0),
          //                      child: Text(
          //                       storeModel.TitleStore.toString(),
          //                       style: TextStyle(
          //                           color: Colors.white,
          //                           fontWeight: FontWeight.bold,
          //                           fontSize: 20),
          //                                          ),
          //                    ),
          //                  ],
          //                ),
          //              )
          //           ],
          //         ),
          //       ),
          //     )),
        ],
      ),
    );
  }
}

class ButtonChangeImageStore extends StatefulWidget {
  final bool sttausSilver;
  const ButtonChangeImageStore({Key? key, required this.sttausSilver})
      : super(key: key);

  @override
  State<ButtonChangeImageStore> createState() => _ButtonChangeImageStoreState();
}

class _ButtonChangeImageStoreState extends State<ButtonChangeImageStore> {
  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel =
      StoresModel.fromMap(StoresModel.staticToJsonID());

  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode = 0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    storeModel =
        StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());

//
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        bool granted = await PermissionHelper.requestPhotosPermission(context);
        if (granted) {
          editInfo == true
              ? showSnackBar(context, 'توجد عملية تحديث غير منتهية')
              : MypickImage(context);
        } else {
          Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => PermissionAndroidPage()));
        }
      },
      child: Container(
        child: CircleAvatar(
            radius: 22,
            backgroundColor: Colors.black.withOpacity(0.5),
            child: editInfo == true
                ? SizedBox(
                    width: 50,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : Consumer<GSpecialLocalDataProvider>(
                    builder: (context, cart, child) {
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color:
                              Colors.white70, // Set your desired border color
                          width: 2.0, // Set border thickness
                        ),
                        borderRadius:
                            BorderRadius.circular(50.0), // Round corners
                      ),
                      child: widget.sttausSilver == true
                          ? ClipRRect(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(50)),
                              child: Image.network(
                                //userApp.urlImageAvatar!['filename'].toString()
                                // '${firebaseUploadPublicUrl("thumbnail"+storeModel.StroeLogoImg!['filename'].toString())}',
                                '${firebaseUploadThumbnailPublicUrl(cart.storesModel.StroeLogoImg!.filename.toString())}',
                                loadingBuilder: (BuildContext context,
                                    Widget child,
                                    ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                    ),
                                  );
                                },
                                fit: BoxFit.fitHeight,
                                errorBuilder:
                                    (context, exception, stackTrack) => Icon(
                                  Icons.error,
                                  size: 32,
                                ),
                                height: 114,
                                width: 114,
                                // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                headers: {
                                  'Content-Type':
                                      'application/json; charset=UTF-8',
                                  'x-auth-token': myUsersApp_Provider
                                      .userApp.token
                                      .toString(),
                                },
                              ))
                          : SizedBox(
                              height: 114,
                              width: 114,
                              child: Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                    );
                  })),
      ),
    );
  }

  Future MypickImage(BuildContext context) async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    // final pickedFile = await picker.getImage(source: ImageSource.camera);

    setState(() {
      if (pickedFile != null) {
        _photo = File(pickedFile.path);

        uploadFile(context);
      } else {
        print('No image selected.');
      }
    });
    //.buffer.asUint8List()
    //   uploadImageToFirebase(context);
    //
  }

  final picker = ImagePicker();
  File? _photo;
  bool editInfo = false;
  Future uploadFile(BuildContext context) async {
    if (_photo == null) return;

    setState(() {
      editInfo = true;
    });

    String Filename = pathF.basename(_photo!.path);
    GStoreListManagement_provider _gStoreListManagement =
        Provider.of<GStoreListManagement_provider>(context, listen: false);
    var FileMIME = lookupMimeType(
        Filename); //_photo.absolute;// await controller1.getFileMIME(event);
    var FileSize = await _photo!.length();
    var FileData = await _photo!.readAsBytes();
    var FileUrl = _photo!.path;
    var custom_length_id = nanoid(10);

    print(FileMIME);
    print(FileSize);

    // print(FileData);
    print(FileUrl);
    print(custom_length_id);
    var fileType = FileMIME!.split('/')[0];
    myimage.Image? image = await myimage.decodeImage(FileData);
    myimage.Image thumbnail =
        myimage.copyResize(image!, width: 128, height: 128);

//// Encode the thumbnail as a JPEG file
    List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

    MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
    String headerB64 = uint8ListTob64(FileData);

    String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);

    Filename = (custom_length_id + Filename);

    if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
      // if(mounted){}
      bool retAvatar = await mDbBasicInfoFun.setReplaceOnceImageFun(
          // StoresModel.staticNameCollection(),
          // storeModel.id.toString(),
          // // {"urlImageAvatar": Filename},
          // {
          //   'StroeLogoImg': {
          //     "filename": Filename,
          //     "mime": FileMIME,
          //     "filesize": FileSize,
          //   }
          // },
          // myUsersApp_Provider.userApp.token.toString(),
          // 'StroeLogoImg',
          // {
          //   "blop": headerB64,
          //   "blopthumbnail": thumbnailDataU8HeaderB64,
          //   "filename": Filename,
          //   "mime": FileMIME,
          //   "filesize": FileSize,
          // },
          myUsersApp_Provider.userApp.role.toString() == 'store'
              ? StoresModel.staticNameCollection()
              : UserApp.staticNameCollection(),
          myUsersApp_Provider.userApp.role.toString() == 'store'
              ? storeModel.id.toString()
              : myUsersApp_Provider.userApp.id.toString(),
          {
            myUsersApp_Provider.userApp.role.toString() == 'store'
                ? StoresModel.StroeLogoImgFN()
                : UserApp.urlImageAvatarFN(): {
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }
          },
          myUsersApp_Provider.userApp.token.toString(),
          myUsersApp_Provider.userApp.role.toString() == 'store'
              ? StoresModel.StroeLogoImgFN()
              : UserApp.urlImageAvatarFN(),
          {
            "blop": headerB64,
            "blopthumbnail": thumbnailDataU8HeaderB64,
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          },
          context);

      print(retAvatar);
      if (retAvatar == true) {
        // storeModel.StroeLogoImg = new MetaDataModel.fromMap({
        //   "filename": Filename,
        //   "mime": FileMIME,
        //   "filesize": FileSize,
        // });
        // // GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
        // gSpecialLocalDataProvider.setStoreModelToLocal(StoresModel.fromMap(storeModel.toJsonID()));
        // myUsersApp_Provider.setUserAppImageStore(new MetaDataModel.fromMap({
        //   "filename": Filename,
        //   "mime": FileMIME,
        //   "filesize": FileSize,
        // }).toJson());
        if (myUsersApp_Provider.userApp.role.toString() == 'store') {
          storeModel.StroeLogoImg = new MetaDataModel.fromMap({
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          });
          // GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
          gSpecialLocalDataProvider
              .setStoreModelToLocal(StoresModel.fromMap(storeModel.toJsonID()));
          myUsersApp_Provider.setUserAppImageStore(new MetaDataModel.fromMap({
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }).toJson());

          if (_gStoreListManagement.storesModelOfJuhaProfile.id.toString() ==
              storeModel.id.toString()) {
            _gStoreListManagement
                .changeStoreImgForJuhaProfile(new MetaDataModel.fromMap({
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }).toJson());
          }
        } else {
          myUsersApp_Provider.setUserAppImageAvatar(new MetaDataModel.fromMap({
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }).toJson());

          if (_gStoreListManagement.userOfJuhaProfile.id.toString() ==
              myUsersApp_Provider.userApp.id.toString()) {
            _gStoreListManagement
                .changeAvataImgForJuhaProfile(new MetaDataModel.fromMap({
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }).toJson());
          }
        }
      }
      setState(() {
        editInfo = false;
      });
    }
  }
}

class StoreSVGButton extends StatelessWidget {
  final Color? color;
  final String icon;
  final String title;

  final VoidCallback ontap;
  const StoreSVGButton(
      {Key? key,
      required this.color, // = Colors.black,
      required this.ontap,
      required this.title,
      required this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ontap();
      },
      child: Container(
        height: 44,
        margin: const EdgeInsets.all(5),
        decoration:
            BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                icon,
                color: Colors.black87,
                fit: BoxFit.contain,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                title,
                style: TextStyle(fontSize: 12, color: Colors.black87),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class StoreProfileButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final VoidCallback ontap;
  const StoreProfileButton(
      {Key? key,
      this.color = Colors.black,
      this.icon = Icons.person_add_alt_1,
      required this.ontap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: InkWell(
      onTap: () {
        ontap();
      },
      child: Container(
        height: 44,
        margin: const EdgeInsets.all(5),
        decoration:
            BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
        child: Icon(
          icon,
          color: Colors.white,
        ),
      ),
    ));
  }
}

class StoreStatisticsHeaderInfo extends StatelessWidget {
  const StoreStatisticsHeaderInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 100,
          margin: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(ImageLinksConstant.starIcon),
                      const SizedBox(
                        width: 5,
                      ),
                      const Text(
                        "4.5",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    "التقييم",
                    style: TextStyle(
                        color: ColorsConstant.graniteGray2,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                width: 0.5,
                height: 52,
                color: Colors.grey,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "120 k",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    "منشورات",
                    style: TextStyle(
                        color: ColorsConstant.graniteGray2,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                width: 0.5,
                height: 52,
                color: Colors.grey,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "234 k",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    "المشاهدات",
                    style: TextStyle(
                        color: ColorsConstant.graniteGray2,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class StoreUserHeaderInfo extends StatelessWidget {
  const StoreUserHeaderInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          width: 10,
        ),
        StoreProfileButton(
          icon: Icons.person_add_alt_1,
          ontap: () {},
        ),
        StoreProfileButton(
          color: ColorsConstant.blue,
          icon: const IconData(0xe593, fontFamily: 'MaterialIcons'),
          ontap: () {},
        ),
        StoreProfileButton(
          color: ColorsConstant.appGreen,
          icon: Icons.call,
          ontap: () {},
        ),
        const SizedBox(
          width: 10,
        ),
      ],
    );
  }
}

class StoreAdminHeaderInfo extends StatelessWidget {
  final StoresModel storesModel;
  final UserApp userApp;
  const StoreAdminHeaderInfo(
      {Key? key, required this.storesModel, required this.userApp})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    GeneralProvider_provider generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          width: 10,
        ),
        // StoreProfileButton(
        //     color: ColorsConstant.blue,
        //     icon: const IconData(0xe145, fontFamily: 'MaterialIcons')),
        // const StoreProfileButton(icon: Icons.add),
        // StoreSVGButton(
        //   color: ColorsConstant.blue,
        //   icon: ImageLinksConstant.adsIcon,
        //   title: 'اعلان',
        //   ontap: () {
        //     CoreMainModel coreMainModel =
        //         new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
        //     AddADSFunServicesG(context, 1, coreMainModel, false);
        //     // print( 'storesModel.ListDepartmentActive!.length');
        //     // print( storesModel.ListDepartmentActive!.length);
        //     // coreMainModel.DepartmentId  = storesModel.ListDepartmentActive![0].Department.toString();
        //     // coreMainModel.CategoryId = '';
        //     // coreMainModel.AddEditMode=1;
        //     //
        //     // coreMainModel.StoreId=storesModel.id;
        //     // coreMainModel.StoreName=storesModel.TitleStore;
        //     // coreMainModel.StoreImgLogo=storesModel.StroeLogoImg!;
        //     //
        //     // coreMainModel.UserId = userApp.id;
        //     // coreMainModel.UserName= userApp.NameUser;
        //     // coreMainModel.UserImg =new MetaDataModel.fromMap(userApp.urlImageAvatar!);
        //     //
        //     // coreMainModel.Index = int.parse(DateTime.now().year.toString()+DateTime.now().month.toString()+DateTime.now().day.toString()+DateTime.now().hour.toString()+DateTime.now().minute.toString()+DateTime.now().second.toString());
        //     // coreMainModel.DateCreated= DateTime.now();
        //     // coreMainModel.Status_Show = 'select';
        //     // coreMainModel.ShowNumber = false;
        //     // coreMainModel.ShowPrice = 'select';
        //     // coreMainModel.currencyType = 'select';
        //     // coreMainModel.ShowPrice='private';
        //     // coreMainModel.PriceVal=0;
        //     // coreMainModel.ListAttributes=[];
        //     // coreMainModel.ListMedia=[];
        //     //
        //     // coreMainModel.Governorate = storesModel.StoreGovernorate;
        //     // coreMainModel.Address_location='';
        //     // coreMainModel.Phone_Contact=storesModel.StoreMob1WhatsApp;
        //     //
        //     // generalProvider.setViewCoreMainModelAddEdit(1, coreMainModel);
        //     // Navigator.of(context).pushNamed('/AddAdsScreen');
        //   },
        // ),
        // StoreSVGButton(
        //   icon: ImageLinksConstant.walletIcon,
        //   title: 'محفظة',
        //   ontap: () {},
        // ),
        //
        // StoreSVGButton(
        //   color: ColorsConstant.appGreen,
        //   icon: ImageLinksConstant.viewIcon,
        //   title: 'احصائيات',
        //   ontap: () {},
        // ),
        const SizedBox(
          width: 10,
        ),
      ],
    );
  }
}
