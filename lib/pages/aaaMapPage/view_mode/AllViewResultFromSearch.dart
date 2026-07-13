//AllViewResultFromSearch
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/HomeScreen/home_widget/shortvide_container_widget.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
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

import 'view_mode_post/widget/Department_categories_selector_withSort_widget.dart';
import 'view_mode_post/widget/ItemForuserTile.dart';
import 'view_mode_post/widget/filter_words_selector_widget.dart';
import 'view_mode_post/widget/view_mode_posts_appbar.dart';

//https://blog.logrocket.com/how-to-add-sliverappbar-to-your-flutter-app/
class AllViewResultFromSearch extends StatefulWidget {
  const AllViewResultFromSearch({Key? key}) : super(key: key);

  @override
  State<AllViewResultFromSearch> createState() =>
      _AllViewResultFromSearchState();
}

class _AllViewResultFromSearchState extends State<AllViewResultFromSearch> {
  bool _pinned = true;
  bool _snap = false;
  bool _floating = false;
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late FilterProvider filterProvider;
  late GCoreMainProvider gCoreMainProvider;
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;
  Color _textColor = Colors.black54;
  double offset = 150;
  String pageKey = 'coreAllView';
  String DepartmentId = '';
  String CategoryId = '';

  @override
  void initState() {
    super.initState();

    // // Set the system UI overlay style to make the status bar background the same as the Scaffold background color
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor: ColorsConstant.background, // Set the background color for the status bar
    // ));

    _scrollController.addListener(_onScroll);
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    // gCoreMainProvider.getData(context);
    filterProvider = Provider.of<FilterProvider>(context, listen: false);
    Future.microtask(() => gCoreMainProvider.getData(
        context,
        pageKey,
        'core',
        false,
        filterProvider.StoreID.toString(),
        filterProvider.otherExpr,
        filterProvider.words,
        filterProvider.listAnyListModelSelected,
        filterProvider.sortDir));
    // Future.microtask(() => getTokenFromFCM());
    getTokenSearchForReels(context);
  }

  void getTokenSearchForReels(BuildContext context) {
    final filterProviderPH =
        Provider.of<FilterProvider>(context, listen: false);

    bool allReels = true;
    String departmentId = '';
    String categoryId = '';

    filterProviderPH.otherExpr.forEach((otherTelement) {
      if (otherTelement.nameF == CoreMainModel.DepartmentIdFN()) {
        departmentId = otherTelement.valueF1;
        allReels = false;
      }
      if (otherTelement.nameF == CoreMainModel.CategoryIdFN()) {
        categoryId = otherTelement.valueF1;
        allReels = false;
      }
    });

    if (allReels) {
      departmentId = '';
      categoryId = '';
    }

    // Use Future.microtask to defer the update

    // Use SchedulerBinding to defer the update until after the build phase
    print('PHDepartmentId $departmentId');
    print('PHCategoryId $categoryId');
    filterProviderPH.updateDepartmentAndCategory(departmentId, categoryId);

    // SchedulerBinding.instance.addPostFrameCallback((_) {});
  }

  // void getTokenSearchForReels(BuildContext context) {
  //   final filterProvider = Provider.of<FilterProvider>(context, listen: false);
  //
  //   bool allReels = true;
  //   String departmentId = '';
  //   String categoryId = '';
  //
  //   filterProvider.otherExpr.forEach((otherTelement) {
  //     if (otherTelement.nameF == CoreMainModel.DepartmentIdFN()) {
  //       departmentId = otherTelement.valueF1;
  //       allReels = false;
  //     }
  //     if (otherTelement.nameF == CoreMainModel.CategoryIdFN()) {
  //       categoryId = otherTelement.valueF1;
  //       allReels = false;
  //     }
  //   });
  //
  //   if (allReels) {
  //     departmentId = '';
  //     categoryId = '';
  //   }
  //
  //   // Update the provider instead of using setState()
  //   filterProvider.updateDepartmentAndCategory(departmentId, categoryId);
  // }
  // getTokenSearchForReels()   {
  //   bool AllRels = true;
  //   filterProvider.otherExpr.forEach((otherTelement){
  //     if(otherTelement.nameF==CoreMainModel.DepartmentIdFN()){
  //       DepartmentId=otherTelement.valueF1;
  //       AllRels = false;
  //     }
  //     if(otherTelement.nameF==CoreMainModel.CategoryIdFN()){
  //       CategoryId=otherTelement.valueF1;
  //       AllRels = false;
  //     }
  //   });
  //   if(AllRels==true){
  //     DepartmentId='';
  //     CategoryId='';
  //
  //   }
  //
  //   print('DepartmentId $DepartmentId');
  //   print('CategoryId $CategoryId');
  //
  // }
  double sizeSilver = 250;
  bool get _isSliverAppBarExpanded {
    return _scrollController.hasClients &&
        _scrollController.offset > (sizeSilver - kToolbarHeight);
  }

  bool lastStatus = true;

  void _onScroll() {
    final screenHeight = MediaQuery.of(context).size.height;
    final threshold = MediaQuery.of(context).size.height * 0.15;
    final offset = screenHeight * 0.15; // 8% of screen height
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - threshold) {
      print('begin _reloadsearchCorBySubmit');
      _reloadsearchCorBySubmit(context);
    }
    // if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent +offset) {
    //   print('begin scroll');
    //   _reloadsearchCorBySubmit(context);
    // }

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

//   Future<void> getTokenFromFCM() async {
//     try {
//
//       String? token = await FirebaseMessaging.instance.getToken();
//       print(token);
//      // final notificationSettings = await FirebaseMessaging.instance.requestPermission(provisional: true);
//
// // For apple platforms, ensure the APNS token is available before making any FCM plugin API calls
// //       final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
// //       if (apnsToken != null) {
//       // APNS token is available, make FCM plugin API requests...
//       print(await FirebaseMessaging.instance.getToken());
//       // print(aPNS);
//       // }
//
//
//     } on Exception catch (e) {
//       // TODO
//       print('FirebaseMessaging' + e.toString());
//     }
//     /*
//    import UIKit
// import Flutter
// import FirebaseCore
// import GoogleMaps
//
// @UIApplicationMain
// @objc class AppDelegate: FlutterAppDelegate {
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
// //    GeneratedPluginRegistrant.register(with: self)
//       FirebaseApp.configure() //add this before the code below
//       GeneratedPluginRegistrant.register(with: self)
//       // TODO: Add your Google Maps API key
//       GMSServices.provideAPIKey("AIzaSyAg-9CGvyzupKzg1oIftmolTbf4dBiI43M")
//
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }
// }
//     */
//   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: <Widget>[
          //AppBar Icon fillter iraq search
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.07,
                ),
                ViewModePostsAppBar(
                  pageKey: pageKey,
                ),
              ],
            ),
          ),

          //Selected Filter we selected
          words_filterselector(
            pageKey: pageKey,
          ),

          //Sort + Department + Category Available
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.005,
                ),
                CategoriesSelectorWithSort(
                  pageKey: pageKey,
                  listDepartment: gSpecialLocalDataProvider
                      .ListSettingDepartmentModel.toList(),
                ),
              ],
            ),
          ),

          //Reels
          SliverToBoxAdapter(
            child: Consumer<FilterProvider>(
              builder: (context, filterProviderP, child) {
                print('PHDepartmentIdConsumer ${filterProviderP.departmentId}');
                print('PHCategoryIdConsumer ${filterProviderP.categoryId}');
                return ShortVideos(
                  DepartmentId: filterProviderP.departmentId,
                  CategoryId: filterProviderP.categoryId,
                );
              },
            ),
          ),

          Consumer<GCoreMainProvider>(
            builder: (context, gcProvider, child) {
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    getTokenSearchForReels(context);
                    if (gcProvider.getLocalDataCoreMainModel(pageKey).length ==
                        0) {
                      return gcProvider.isLoading
                          ? Center(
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
                          : Center(
                              child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 20.0, horizontal: 8),
                              child: Text('لاتوجد عناصر لعرضها'),
                            ));
                    }
                    if (index ==
                        gcProvider.getLocalDataCoreMainModel(pageKey).length) {
                      return gcProvider.isLoading
                          ? Center(child: CircularProgressIndicator())
                          : SizedBox.shrink();
                    }

                    return ItemForuserTile(
                      key: ValueKey(gcProvider
                          .getLocalDataCoreMainModel(pageKey)[index]
                          .DateUpdate!
                          .millisecondsSinceEpoch
                          .toString()), //DateTime.now().millisecondsSinceEpoch),
                      myUsersApp_Provider: myUsersApp_Provider,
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
      floatingActionButton: Builder(
        builder: (context) {
          return myUsersApp_Provider.userApp.role.toString() == 'developer' ||
                  myUsersApp_Provider.userApp.role.toString() == 'FullAdmin'
              ? SizedBox
                  .shrink() // Hide if the role is 'developer' or 'FullAdmin'
              : GestureDetector(
                  onTap: () {
                    // ShowBottomSheetAddedThreeOption(context);
                    CoreMainModel coreMainModel = new CoreMainModel.fromMap(
                        CoreMainModel.staticToJsonID());
                    AddADSFunServicesG(context, 1, coreMainModel, false);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.red, // Replace with your color
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 5,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'اضافة اعلان',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          ImageLinksConstant.siquaradd,
                          fit: BoxFit.cover,
                          width: 28,
                          color: Colors.white, // Optional: To color the icon
                        ),
                      ],
                    ),
                  ),
                );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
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

    FilterProvider filterProviderBySubmit =
        Provider.of<FilterProvider>(context, listen: false);
    await Future.microtask(() => gCoreMainProvider.getData(
        context,
        pageKey,
        'core',
        false,
        filterProviderBySubmit.StoreID.toString(),
        filterProviderBySubmit.otherExpr,
        filterProviderBySubmit.words,
        filterProviderBySubmit.listAnyListModelSelected,
        filterProviderBySubmit.sortDir));

    _hideLoadingIndicator();
  }

  void _reloadsearchCorBySubmit(BuildContext context) async {
    _showLoadingIndicator();
    FilterProvider filterProviderBySubmit =
        Provider.of<FilterProvider>(context, listen: false);
    final alreadyLoaded =
        gCoreMainProvider.getLocalDataCoreMainModel(pageKey).length;

    await Future.microtask(() => gCoreMainProvider.loadMoreData(
        context,
        pageKey,
        'core',
        false,
        filterProviderBySubmit.StoreID.toString(),
        1, // offset
        alreadyLoaded, // fetch another 20
        filterProviderBySubmit.otherExpr,
        filterProviderBySubmit.words,
        filterProviderBySubmit.listAnyListModelSelected,
        filterProviderBySubmit.sortDir));
    _hideLoadingIndicator();
  }
}

class StoreImageCover extends StatelessWidget {
  const StoreImageCover({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
      onTap: () {
        editInfo == true
            ? showSnackBar(context, 'توجد عملية تحديث غير منتهية')
            : MypickImage(context);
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
                  })

            // _isSliverAppBarExpanded ?
            //   const Icon(
            // CupertinoIcons.camera_fill,
            // color: Colors.white,
            //   ),
            ),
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
          StoresModel.staticNameCollection(),
          storeModel.id.toString(),
          // {"urlImageAvatar": Filename},
          {
            'StroeLogoImg': {
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'StroeLogoImg',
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
        storeModel.StroeLogoImg = new MetaDataModel.fromMap({
          "filename": Filename,
          "mime": FileMIME,
          "filesize": FileSize,
        });
        // GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
        gSpecialLocalDataProvider
            .setStoreModelToLocal(StoresModel.fromMap(storeModel.toJsonID()));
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
                style: TextStyle(fontSize: 16, color: Colors.black87),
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
                            fontSize: 18,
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
                        fontSize: 18,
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
                        fontSize: 18,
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          width: 10,
        ),
        const SizedBox(
          width: 10,
        ),
      ],
    );
  }
}
