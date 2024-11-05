import 'dart:async';
import 'dart:ui';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/FunServices/checkOwnerData.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/AddStore/MainCreateMarket.dart';
import 'package:juhacar/pages/aaaMapPage/AddStoreShort/AddStoreShortMain.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/ExpandableText.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/QuestionCard.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskWid/EmptyListASK.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/itemAskInSearchResultViwe/Item_Ask_View_widget.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/AddWidCore/EmptyListCore.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Reels.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditProfileScreen.dart';
import 'package:juhacar/pages/aaaMapPage/profile/RegistrationDir/RegistrationPage.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/view_mode_post/widget/ItemForuserTile.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/provider/markets/markets_provider.dart';
import 'package:juhacar/widgets/AddThreeOptionCoreAskReels.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

class JuhaProfilePage extends StatefulWidget {
  final String typeObjectComT;
  final String StoreIdOut;
  final String UserIdOut;

  const JuhaProfilePage(
      {super.key,
      required this.StoreIdOut,
      required this.UserIdOut,
      required this.typeObjectComT});

  @override
  State<JuhaProfilePage> createState() => _JuhaProfilePageState();
}

class _JuhaProfilePageState extends State<JuhaProfilePage> {
  final PageController _pageController = PageController();
  GStoreListManagement_provider _gStoreListManagement =
      GStoreListManagement_provider();
  String pageKey = 'coreProfile';
  int _currentPage = 0;
  String token = '';
  bool isKeyboardOpen = false;
  String _selectedStore = '';
  bool _isLoading = false;
  late MyUsersApp_Provider myUsersApp_Provider;

  late StoresModel storesModelJuhaProfile;
  late UserApp userAppJuhaProfile;
  //----
  bool _pinned = true;
  bool _snap = false;
  bool _floating = false;
  late GCoreMainProvider gCoreMainProvider;
  late ScrollController _mainScrollController;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;

  late GeneralProvider_provider generalProvider;
  Timer? _debounce;
  Color _textColor = Colors.black54;
  double offset = 150;

  double sizeSilver = 360;
  bool get _isSliverAppBarExpanded {
    return _mainScrollController.hasClients &&
        _mainScrollController.offset > (sizeSilver - kToolbarHeight);
  }

  bool lastStatus = true;

  void _onScroll() {
    final screenHeight = MediaQuery.of(context).size.height;
    final offset = screenHeight * 0.15; // 8% of screen height
    if (_mainScrollController.position.pixels >=
        _mainScrollController.position.maxScrollExtent + offset) {
      print('begin scroll');
      _reloadsearchCorBySubmit(context);
    }

    if (lastStatus != _isSliverAppBarExpanded) {
      lastStatus = _isSliverAppBarExpanded;
      setState(() {});
    }
  }

  int indexSelect = 0;
  int haveReels = 0;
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

  String dateTimeKey = DateTime.now().millisecondsSinceEpoch.toString();
  List<SearchDynModel> otherTextExpr = [];
  String RoleOfYou = '';
  String IdOfYou = '';
  String IdOfYouStore = '';
  bool YourOwnerOnThisData = false;
  getstoreId(String storeId) {
    if (storeId.isNotEmpty) {
      //       SearchDynModel sdm = addToTextExpr(
      //         nameF: StoresModel.idFN(), // Filter by store title
      //         typeF: 'string',
      //         haveRange: false,
      //         opr1: '=', // Use LIKE operator to find matching titles
      //         valueF1: '$storeId', // Match any store title containing the search text
      //         opr2: '',
      //         valueF2: '',
      //       );
      // //SIMILARITY
      //       //opr1: 'LIKE', // Use LIKE operator to find matching titles
      //       //           valueF1: '%$textSearch%',
      _gStoreListManagement.getSingleStoreByIdForJuhaProfile(context, storeId);
    } else {
      print('error');
    }
  }

  getuserId(String UserID) async {
    if (UserID.isNotEmpty) {
      // SearchDynModel sdm = addToTextExpr(
      //   nameF: 'id', // Filter by store title
      //   typeF: 'string',
      //   haveRange: false,
      //   opr1: '=', // Use LIKE operator to find matching titles
      //   valueF1: '$UserID', // Match any store title containing the search text
      //   opr2: '',
      //   valueF2: '',
      // );
      _gStoreListManagement.getSingleUserByIdForJuhaProfile(context, UserID);
    } else {
      print('error');
    }
  }

  @override
  void initState() {
    super.initState();

    otherTextExpr = [];
    _mainScrollController = ScrollController();
    _mainScrollController.addListener(_onScroll);
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    RoleOfYou = myUsersApp_Provider.userApp.role.toString();
    IdOfYou = myUsersApp_Provider.userApp.id.toString();
    IdOfYouStore = myUsersApp_Provider.userApp.StoreID.toString();
    /*
      final String typeObjectComT;
  final String StoreIdOut;
  final String UserIdOut;
     */
    YourOwnerOnThisData = checkOwnerData.checkOwnerDataByIDForAll(
        widget.typeObjectComT,
        widget.UserIdOut,
        widget.StoreIdOut,
        RoleOfYou,
        RoleOfYou == 'store' ? IdOfYouStore : IdOfYou);
    var keyboardVisibilityController = KeyboardVisibilityController();
    // Subscribe to keyboard visibility changes
    keyboardVisibilityController.onChange.listen((bool visible) {
      if (mounted) {
        setState(() {
          isKeyboardOpen = visible;
        });
      }
    });
    // Move API calls to post-frame callback to avoid setState() during build phase

    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);

    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    if (widget.typeObjectComT.toString() == 'store') {
      SearchDynModel sdm = addToTextExpr(
        nameF: CoreMainModel.StoreIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: widget.StoreIdOut,
        opr2: '',
        valueF2: '',
      );
      otherTextExpr.clear();
      otherTextExpr.add(sdm);
    } else if (widget.typeObjectComT.toString() == 'user') {
      SearchDynModel sdm = addToTextExpr(
        nameF: CoreMainModel
            .StoreIdFN(), //هذا شي صحيح لان كل الكورات اخزنها بقيمة ستور ايدي سواء ستور ايدي او يوزر ايدي
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: widget.UserIdOut,
        opr2: '',
        valueF2: '',
      );

      otherTextExpr
          .clear(); //.removeWhere((element) => element.nameF ==  CoreMainModel.DepartmentIdFN());
      otherTextExpr.add(sdm);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.typeObjectComT == 'store') {
        getstoreId(widget.StoreIdOut);
      } else {
        getuserId(widget.UserIdOut);
      }
      _searchCorBySubmit(context);

      // _getCountAllType(context);
    });
    // Add a listener to track the page changes
    // _pageController.addListener(() {
    //
    //   // Calculate the current page based on the PageController's offset
    //   int newPage = _pageController.page!.round();
    //
    //   if (newPage != _currentPage) {
    //     print('change main');
    //     setState(() {
    //       _currentPage = newPage;  // Update the current page index
    //     });
    //   }
    // });
    _fetchCounts(); // Call function to fetch counts
  }

  int coreCount = 0;
  int askCount = 0;
  int reelsCount = 0;

  bool isCoreLoading = true;
  bool isAskLoading = true;
  bool isReelsLoading = true;

  Future<void> _fetchCounts() async {
    // Fetch Core Count
    setState(() {
      isCoreLoading = true;
    });
    coreCount = await _AllCountCoreSubmit(context);
    setState(() {
      isCoreLoading = false;
    });

    // Fetch Ask Count
    setState(() {
      isAskLoading = true;
    });
    askCount = await _AllCountASKSubmit(context);
    setState(() {
      isAskLoading = false;
    });

    // Fetch Reels Count
    setState(() {
      isReelsLoading = true;
    });
    reelsCount = await _AllCountReelsSubmit(context);
    setState(() {
      isReelsLoading = false;
    });
  }

  @override
  void dispose() {
    // Provider.of<MarketsProvider>(context, listen: false).resetTabbarSelect();
    _debounce?.cancel();
    _pageController.dispose();
    _mainScrollController.removeListener(_onScroll);
    _mainScrollController.dispose();

    super.dispose();
  }

  // getDataInit() async {
  //   Future.microtask(() => gCoreMainProvider.getData(context,'ask',false,'',otherTextExpr,[],[],'DESC'));
  // }
  String CoreOrAsk = 'core';
  bool JustReelPR = false;
  void _searchCorBySubmit(BuildContext context) async {
    gCoreMainProvider.clearList(pageKey);
    _showLoadingIndicator();

    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);

    await Future.microtask(() => gCoreMainProvider.getData(context, pageKey,
        CoreOrAsk, JustReelPR, '', otherTextExpr, [], [], 'DESC'));
    _hideLoadingIndicator();
  }

  // void _getCountAllType(BuildContext context) async {
  //   _AllCountCoreSubmit(context);
  // }
  Future<int> _AllCountCoreSubmit(BuildContext context) async {
    if (!YourOwnerOnThisData) {
      //if your ugest
      SearchDynModel sdm3 = addToTextExpr(
        nameF: CoreMainModel.Status_ShowFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: 'online',
        opr2: '',
        valueF2: '',
      );
      otherTextExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.Status_ShowFN());
      otherTextExpr.add(sdm3);
      SearchDynModel sdm4 = addToTextExpr(
        nameF: CoreMainModel.ActionBackOfficeFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '!=',
        valueF1: 'reject',
        opr2: '',
        valueF2: '',
      );

      otherTextExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.ActionBackOfficeFN());
      otherTextExpr.add(sdm4);
    }

    return await gCoreMainProvider.getCount(
        context, 'core', false, '', otherTextExpr, [], [], 'DESC');
  }

  Future<int> _AllCountASKSubmit(BuildContext context) async {
    return await gCoreMainProvider.getCount(
        context, 'ask', false, '', otherTextExpr, [], [], 'DESC');
  }

  Future<int> _AllCountReelsSubmit(BuildContext context) async {
    if (!YourOwnerOnThisData) {
      //if your ugest
      SearchDynModel sdm3 = addToTextExpr(
        nameF: CoreMainModel.Status_ShowFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: 'online',
        opr2: '',
        valueF2: '',
      );
      otherTextExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.Status_ShowFN());
      otherTextExpr.add(sdm3);
      SearchDynModel sdm4 = addToTextExpr(
        nameF: CoreMainModel.ActionBackOfficeFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '!=',
        valueF1: 'reject',
        opr2: '',
        valueF2: '',
      );

      otherTextExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.ActionBackOfficeFN());
      otherTextExpr.add(sdm4);
    }
    return await gCoreMainProvider.getCount(
        context, 'core', true, '', otherTextExpr, [], [], 'DESC');
  }

  void _reloadsearchCorBySubmit(BuildContext context) async {
    print('reload');
    _showLoadingIndicator();
    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    await Future.microtask(() => gCoreMainProvider.loadMoreData(
        context,
        pageKey,
        CoreOrAsk,
        JustReelPR,
        '',
        gCoreMainProvider.getLocalDataCoreMainModel(pageKey).length,
        otherTextExpr,
        [],
        [],
        'DESC')); //filterProvider.listAnyListModelSelected,filterProvider.sortDir
    _hideLoadingIndicator();
  }

  @override
  Widget build(BuildContext context) {
    // الحصول على أبعاد الشاشة
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    // تحديد نسبة معينة من أبعاد الشاشة للحفاظ على نسبة العرض إلى الارتفاع
    double responsiveHeight =
        screenHeight * 0.3; // على سبيل المثال: 30% من ارتفاع الشاشة
    double responsiveWidth =
        screenWidth * 0.2; // على سبيل المثال: 20% من عرض الشاشة

    // الحفاظ على نفس نسبة العرض إلى الارتفاع
    double aspectRatio = 121 / 216;
    if (responsiveWidth / responsiveHeight > aspectRatio) {
      responsiveWidth = responsiveHeight * aspectRatio;
    } else {
      responsiveHeight = responsiveWidth / aspectRatio;
    }
    sizeSilver = MediaQuery.of(context).size.height * 0.48;
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        controller: _mainScrollController,
        slivers: <Widget>[
          // SliverAppBar with flexible space
          SliverAppBar(
            backgroundColor: Colors.white,
            leadingWidth: 260,
            leading: Container(
              width: 260,
              child: Row(
                children: [
                  YourOwnerOnThisData == true
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushNamed('/profile');
                            },
                            child: Container(
                                height: 28,
                                width: 28,
                                child: SvgPicture.asset(
                                  ImageLinksConstant.menusvg,
                                )),
                          ),
                        )
                      : SizedBox.shrink(),
                  YourOwnerOnThisData == true
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: () {
                              ShowBottomSheetAddedThreeOption(context);
                            },
                            child: Row(
                              children: [
                                Text('اضافة'),
                                SizedBox(
                                  width: 4,
                                ),
                                Container(
                                    height: 28,
                                    width: 28,
                                    child: SvgPicture.asset(
                                      ImageLinksConstant.siquaradd,
                                    )),
                              ],
                            ),
                          ),
                        )
                      : SizedBox.shrink(),

                  YourOwnerOnThisData == true
                      ? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        ShowBottomSheetsettingThreeOption(context);
                      },
                      child: Row(
                        children: [
                          Text('ادارة'),
                          SizedBox(
                            width: 4,
                          ),
                          Container(
                              height: 28,
                              width: 28,
                              child: SvgPicture.asset(
                                ImageLinksConstant.storePlanIcon,
                              )),
                        ],
                      ),
                    ),
                  )
                      : SizedBox.shrink(),

                  // YourOwnerOnThisData==true?
                  // Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: GestureDetector(
                  //     onTap: () {
                  //
                  //     },
                  //     child:
                  //     Container(  height: 36,
                  //         width: 36,child: SvgPicture.asset(ImageLinksConstant.msg, color: Colors.black,)),
                  //
                  //   ),
                  // )
                  //     :
                  // SizedBox.shrink(),
                  // YourOwnerOnThisData==true?
                  // InkWell(
                  //   onTap: (){
                  //     Navigator.of(context).pushNamed('/notification-page');
                  //   },
                  //   child:
                  //   Consumer<GSpecialLocalDataProvider>(
                  //       builder: (context, gSpecialLocalDataProvider, child)
                  //       {
                  //         return Container(
                  //           alignment: Alignment.center,
                  //           height: 36,
                  //           width: 36,
                  //           child: Stack(
                  //             children: [
                  //               SvgPicture.asset(ImageLinksConstant.bell,
                  //                 height: 36,
                  //                 width: 36,),
                  //               Positioned(
                  //                 top: 0,
                  //                 right: 2,
                  //                 child: Container(
                  //                   alignment: Alignment.center,
                  //                   padding: const EdgeInsets.all(2),
                  //                   decoration: const BoxDecoration(
                  //                     color: Colors.red,
                  //                     shape: BoxShape.circle,
                  //                   ),
                  //                   constraints: const BoxConstraints(
                  //                     minWidth: 16,
                  //                     minHeight: 16,
                  //                   ),
                  //                   child:   Text(
                  //                     gSpecialLocalDataProvider.listLocalNotificationModel.where((test) => test.status.toString() == 'new')
                  //                         .toList().length.toString(),
                  //                     style: TextStyle(
                  //                       color: Colors.white,
                  //                       fontWeight: FontWeight.bold,
                  //                       fontSize: 12,
                  //                     ),
                  //                     textAlign: TextAlign.center,
                  //                   ),
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //         );
                  //       }
                  //   ),
                  // )
                  //     :
                  // SizedBox.shrink(),
                  // YourOwnerOnThisData==true?
                  // GestureDetector(
                  //   onTap: () {
                  //     // Your action here, e.g., open a form to add a post/question/reel
                  //     final marketsProvider =   Provider.of<MarketsProvider>(context, listen: false);
                  //     switch (marketsProvider.tabbarSelect) {
                  //       case 0:
                  //         {
                  //           CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
                  //           AddADSFunServicesG(context,1,coreMainModel,false);
                  //         }
                  //         break;
                  //       case 1:
                  //         {
                  //           CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
                  //           coreMainModel.CoreOrAsk='ask';
                  //           // AddADSFunServicesG(context,1,coreMainModel,false);
                  //           AddASKFunServicesG(context,1,coreMainModel,false,'select','select','');
                  //         }
                  //         break;
                  //       case 2:
                  //         {
                  //           CoreMainModel coreMainModel =  new CoreMainModel.fromMap( CoreMainModel.staticToJsonID());
                  //           coreMainModel.JustReel = true;
                  //           AddRLSFunServicesG(context, 1, coreMainModel, false);
                  //         }
                  //         break;
                  //
                  //     }
                  //   },
                  //   child: Consumer<MarketsProvider>(
                  //     builder: (context, marketsProvider, child) {
                  //       String buttonText = '';
                  //       switch (marketsProvider.tabbarSelect) {
                  //         case 0:
                  //           buttonText = "اضافة منشور";
                  //           break;
                  //         case 1:
                  //           buttonText = "اضافة سؤال";
                  //           break;
                  //         case 2:
                  //           buttonText = "اضافة رييلز";
                  //           break;
                  //         default:
                  //           buttonText = "اضافة";
                  //       }
                  //
                  //       return Padding(
                  //         padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  //         child: Row(
                  //           children: [
                  //             Icon(
                  //               Icons.add,
                  //               color: ColorsConstant.eerieBlack,
                  //               size: 30,
                  //             ),
                  //             SizedBox(width: 8), // Add some spacing between icon and text
                  //             Expanded(
                  //               child: Text(
                  //                 buttonText,
                  //                 style: TextStyle(
                  //                   color: ColorsConstant.eerieBlack,
                  //                   fontSize: 14,
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       );
                  //     },
                  //   ),
                  // )
                  //     :
                  // SizedBox.shrink()
                ],
              ),
            ),

            pinned: true,
            floating: false,
            expandedHeight: sizeSilver, // Custom height
            automaticallyImplyLeading: false,
            actions: [
              if (!(myUsersApp_Provider.userApp.role == 'developer' ||
                  myUsersApp_Provider.userApp.role == 'FullAdmin'))
                IconButton(
                  onPressed: () {
                    Provider.of<MarketsProvider>(context, listen: false)
                        .changeTabbarSelect(0);
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_forward,
                    color: ColorsConstant.eerieBlack,
                    size: 30,
                  ),
                ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              // Match this with `expandedHeight`
              background: Container(
                  height: sizeSilver,
                  child: Directionality(
                      textDirection: TextDirection.rtl,
                      child:
                          buildMainCard())), // Custom widget for flexible space
            ),
          ),

          // Tab Bar inside SliverToBoxAdapter
          SliverToBoxAdapter(
            child: SizedBox(
              height: 50,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: TypeCoreTabBar(
                  onTabSelected: (index) {
                    print(index);
                    switch (index) {
                      case 0:
                        {
                          CoreOrAsk = 'core';
                          JustReelPR = false;
                          pageKey = 'coreProfile';
                          break;
                        }
                      case 1:
                        {
                          CoreOrAsk = 'ask';
                          JustReelPR = false;
                          pageKey = 'askProfile';
                          break;
                        }

                      case 2:
                        {
                          CoreOrAsk = 'core';
                          JustReelPR = true;
                          pageKey = 'reelsProfile';
                          break;
                        }
                    }
                    _searchCorBySubmit(context);
                    _pageController.jumpToPage(index); // Change PageView page
                  },
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Divider(
                color: Colors.grey, // Customize the color
                thickness: 1, // Customize the thickness
                height: 1, // Customize the height between TabBar and PageView
              ),
            ),
          ),
          // PageView inside SliverToBoxAdapter
          SliverToBoxAdapter(
            child: SizedBox(
              height: MediaQuery.of(context)
                  .size
                  .height, // Make sure the PageView takes full height
              child: PageView(
                controller:
                    _pageController, // Use the controller to manage pages
                physics: NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  Provider.of<MarketsProvider>(context, listen: false)
                      .changeTabbarSelect(index);
                },
                children: [
                  // Core 0 with SliverList from Consumer
                  CustomScrollView(
                    slivers: [
                      Consumer<GCoreMainProvider>(
                        builder: (context, gcProvider, child) {
                          if (gcProvider
                                  .getLocalDataCoreMainModel(pageKey)
                                  .isEmpty &&
                              gcProvider.isLoading) {
                            return SliverToBoxAdapter(
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                            );
                          }

                          return SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                if (gcProvider
                                    .getLocalDataCoreMainModel(pageKey)
                                    .isEmpty) {
                                  return gcProvider.isLoading
                                      ? Center(
                                          child: Shimmer.fromColors(
                                            baseColor:
                                                Colors.grey.withOpacity(0.5),
                                            highlightColor:
                                                Colors.white.withOpacity(0.7),
                                            child: Container(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.51,
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.98,
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 20,
                                                      horizontal: 10),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withOpacity(0.2),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: Colors.white
                                                      .withOpacity(0.3),
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                      : Center(
                                          child:
                                          EmptyListCore()); // Custom empty list widget
                                }

                                if (index ==
                                    gcProvider
                                        .getLocalDataCoreMainModel(pageKey)
                                        .length) {
                                  return gcProvider.isLoading
                                      ? Center(
                                          child: CircularProgressIndicator(
                                              color: Colors.green))
                                      : SizedBox.shrink();
                                }

                                return ItemForuserTile(
                                  key: ValueKey(gcProvider
                                      .getLocalDataCoreMainModel(pageKey)[index]
                                      .DateUpdate!
                                      .millisecondsSinceEpoch
                                      .toString()), // Use ValueKey instead of GlobalKey
                                  myUsersApp_Provider: myUsersApp_Provider,
                                  coreMainModel:
                                      gcProvider.getLocalDataCoreMainModel(
                                          pageKey)[index],
                                  index: index,
                                  onRemove: () => gcProvider.removeItem(
                                      context, pageKey, true, index),
                                  token: myUsersApp_Provider.userApp.token
                                      .toString(),
                                  imagePath: gcProvider
                                      .getLocalDataCoreMainModel(pageKey)[index]
                                      .ListMedia!
                                      .firstWhere(
                                          (element) =>
                                              element.ViewerType == 'Image',
                                          orElse: () => CoreMediaTable.fromMap(
                                              CoreMediaTable.staticToJsonID()))
                                      .MediaPath!
                                      .filename
                                      .toString(),
                                  gSpecialLocalDataProvider:
                                      gSpecialLocalDataProvider,
                                  titleValueProperty:
                                      CentralGetCOREWithTypeFilter()
                                          .getValueInfoForTitle(
                                              context,
                                              CoreOrAsk,
                                              gcProvider
                                                  .getLocalDataCoreMainModel(
                                                      pageKey)[index],
                                              gSpecialLocalDataProvider),
                                  titleDepartment:
                                      CentralGetCOREWithTypeFilter()
                                          .getDepartmentForTitle(
                                              context,
                                              gcProvider
                                                  .getLocalDataCoreMainModel(
                                                      pageKey)[index],
                                              gSpecialLocalDataProvider),
                                  titleCategory: CentralGetCOREWithTypeFilter()
                                      .getCategoriesForTitle(
                                          context,
                                          gcProvider.getLocalDataCoreMainModel(
                                              pageKey)[index],
                                          gSpecialLocalDataProvider),
                                  //gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere((elementDepartment) => elementDepartment.Categories.toString()== coreMainModel.CategoryId.toString(),orElse: ()=> new SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID())).CategoriesAr.toString()
                                ); // Replace with actual content widget
                              },
                              childCount: gcProvider
                                      .getLocalDataCoreMainModel(pageKey)
                                      .length +
                                  1,
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  //  ASk 1 Page with SliverList from Consumer
                  CustomScrollView(
                    slivers: [
                      Consumer<GCoreMainProvider>(
                        builder: (context, gcProvider, child) {
                          if (gcProvider
                                  .getLocalDataCoreMainModel(pageKey)
                                  .isEmpty &&
                              gcProvider.isLoading) {
                            return SliverToBoxAdapter(
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                            );
                          }

                          return SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                if (gcProvider
                                    .getLocalDataCoreMainModel(pageKey)
                                    .isEmpty) {
                                  return gcProvider.isLoading
                                      ? Center(
                                          child: Shimmer.fromColors(
                                            baseColor:
                                                Colors.grey.withOpacity(0.5),
                                            highlightColor:
                                                Colors.white.withOpacity(0.7),
                                            child: Container(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.51,
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.98,
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 20,
                                                      horizontal: 10),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withOpacity(0.2),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: Colors.white
                                                      .withOpacity(0.3),
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                      : Center(
                                          child:
                                              EmptyListASK()); // Custom empty list widget
                                }

                                if (index ==
                                    gcProvider
                                        .getLocalDataCoreMainModel(pageKey)
                                        .length) {
                                  return gcProvider.isLoading
                                      ? Center(
                                          child: CircularProgressIndicator(
                                              color: Colors.green))
                                      : SizedBox.shrink();
                                }

                                return QuestionCard(
                                  key: ValueKey(gcProvider
                                      .getLocalDataCoreMainModel(pageKey)[index]
                                      .DateUpdate!
                                      .millisecondsSinceEpoch
                                      .toString()), //DateTime.now().millisecondsSinceEpoch),
                                  IsStore: myUsersApp_Provider.userApp.StoreID
                                      .toString(),
                                  role: RoleOfYou,
                                  idUSer: IdOfYou,
                                  coreMainModel:
                                      gcProvider.getLocalDataCoreMainModel(
                                          pageKey)[index],
                                  index: index,
                                  onRemove: () => gcProvider.removeItem(
                                      context, pageKey, true, index),
                                  token: myUsersApp_Provider.userApp.token
                                      .toString(),
                                  //imagePath: gcProvider.getLocalDataCoreMainModel(pageKey)[index].ListMedia!.length>0?gcProvider.getLocalDataCoreMainModel(pageKey)[index].ListMedia!.firstWhere((element) => element.ViewerType == 'Image', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString():'',
                                  imagePath: gcProvider
                                              .getLocalDataCoreMainModel(
                                                  pageKey)[index]
                                              .ListMedia!
                                              .isNotEmpty &&
                                          gcProvider
                                              .getLocalDataCoreMainModel(
                                                  pageKey)[index]
                                              .ListMedia!
                                              .any((element) =>
                                                  element.ViewerType == 'Image')
                                      ? gcProvider
                                          .getLocalDataCoreMainModel(
                                              pageKey)[index]
                                          .ListMedia!
                                          .firstWhere((element) =>
                                              element.ViewerType == 'Image')
                                          .MediaPath!
                                          .filename
                                          .toString()
                                      : '', // Ensure imagePath is valid
                                  userAppMain: myUsersApp_Provider.userApp,
                                  gSpecialLocalDataProvider:
                                      gSpecialLocalDataProvider,
                                  titleValueProperty:
                                      CentralGetCOREWithTypeFilter()
                                          .getValueInfoForTitle(
                                              context,
                                              'ask',
                                              gcProvider
                                                  .getLocalDataCoreMainModel(
                                                      pageKey)[index],
                                              gSpecialLocalDataProvider),
                                  titleDepartment:
                                      CentralGetCOREWithTypeFilter()
                                          .getDepartmentForTitle(
                                              context,
                                              gcProvider
                                                  .getLocalDataCoreMainModel(
                                                      pageKey)[index],
                                              gSpecialLocalDataProvider),
                                  titleCategory: CentralGetCOREWithTypeFilter()
                                      .getCategoriesForTitle(
                                          context,
                                          gcProvider.getLocalDataCoreMainModel(
                                              pageKey)[index],
                                          gSpecialLocalDataProvider),
                                ); // Replace with actual content widget
                              },
                              childCount: gcProvider
                                      .getLocalDataCoreMainModel(pageKey)
                                      .length +
                                  1,
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  // Reels 1 Page with SliverList from Consumer
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: CustomScrollView(
                      slivers: [
                        Consumer<GCoreMainProvider>(
                          builder: (context, gcProvider, child) {
                            if (gcProvider
                                    .getLocalDataCoreMainModel(pageKey)
                                    .isEmpty &&
                                gcProvider.isLoading) {
                              return SliverToBoxAdapter(
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                              );
                            }

                            return SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4, // 4 items per row
                                childAspectRatio: responsiveWidth /
                                    responsiveHeight, // Maintain aspect ratio
                                mainAxisSpacing:
                                    5, // Adjust spacing between rows
                                crossAxisSpacing:
                                    2, // Adjust spacing between columns
                              ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  if (index == 0 && YourOwnerOnThisData) {
                                    // Add button
                                    return Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            print('add');
                                            CoreMainModel coreMainModel =
                                                CoreMainModel.fromMap(
                                              CoreMainModel.staticToJsonID(),
                                            );
                                            coreMainModel.JustReel = true;
                                            AddRLSFunServicesG(context, 1,
                                                coreMainModel, false);
                                          },
                                          child: Container(
                                            height: responsiveHeight,
                                            width: responsiveWidth,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFE8F4FE),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                              child: SvgPicture.asset(
                                                  ImageLinksConstant.addcircle),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                            height: 20, width: responsiveWidth),
                                      ],
                                    );
                                  } else {
                                    // Image item
                                    final dataIndex = YourOwnerOnThisData == true
                                        ? index - 1
                                        : index; // Adjust index for data access
                                    return
                                      Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            if (YourOwnerOnThisData == true) {
                                              indexSelect = dataIndex;
                                              setState(() {});
                                            } else {
                                              Navigator.of(context)
                                                  .push(MaterialPageRoute(
                                                builder: (context) =>
                                                    Vertical_Viewer_Reels(
                                                  lcoreMainModel: gcProvider
                                                      .getLocalDataCoreMainModel(
                                                          pageKey)
                                                      .toList(),
                                                  startIndex: dataIndex,
                                                ),
                                              ));
                                            }
                                          },
                                          child: Stack(
                                            children: [
                                              Container(
                                                height: responsiveHeight,
                                                width: responsiveWidth,
                                                decoration: BoxDecoration(
                                                  color: Colors.grey,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  image: DecorationImage(
                                                    image: gcProvider
                                                                .getLocalDataCoreMainModel(pageKey)![
                                                                    dataIndex]
                                                                .ListMedia!
                                                                .indexWhere(
                                                                    (Felement) =>
                                                                        Felement.ViewerType ==
                                                                        'Image') >=
                                                            0
                                                        ? gcProvider
                                                                    .getLocalDataCoreMainModel(pageKey)![
                                                                        dataIndex]
                                                                    .ListMedia!
                                                                    .firstWhere((Felement) =>
                                                                        Felement.ViewerType ==
                                                                        'Image')
                                                                    .AddEditMode ==
                                                                2
                                                            ? NetworkImage(
                                                                '$imageload${gcProvider.getLocalDataCoreMainModel(pageKey)![dataIndex].ListMedia!.firstWhere((Felement) => Felement.ViewerType == 'Image').MediaPath!.filename.toString()}',
                                                                headers: {
                                                                  'Content-Type':
                                                                      'application/json; charset=UTF-8',
                                                                  'x-auth-token':
                                                                      token
                                                                          .toString(),
                                                                },
                                                              )
                                                            : AssetImage(gcProvider
                                                                .getLocalDataCoreMainModel(pageKey)![
                                                                    dataIndex]
                                                                .ListMedia!
                                                                .firstWhere(
                                                                    (Felement) =>
                                                                        Felement.ViewerType ==
                                                                        'Image')
                                                                .photoF!
                                                                .path
                                                                .toString()) as ImageProvider
                                                        : AssetImage('assets/juhacarimg/car.png'),
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                              // Status label
                                              if (YourOwnerOnThisData == true)
                                                Positioned(
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.016, // 2% of screen height from top
                                                  left: -MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.01,
                                                  child: Transform.rotate(
                                                    angle: -pi /
                                                        3, // Rotation angle
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color: gcProvider
                                                                    .getLocalDataCoreMainModel(pageKey)![
                                                                        dataIndex]
                                                                    .ActionBackOffice ==
                                                                'accept'
                                                            ? Colors.green
                                                                .withOpacity(
                                                                    0.6)
                                                            : gcProvider
                                                                        .getLocalDataCoreMainModel(pageKey)![
                                                                            dataIndex]
                                                                        .ActionBackOffice ==
                                                                    'pending'
                                                                ? Colors.amber
                                                                    .withOpacity(
                                                                        0.6)
                                                                : Colors
                                                                    .redAccent
                                                                    .withOpacity(
                                                                        0.6),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                      ),
                                                      child: Text(
                                                        gcProvider
                                                            .getLocalDataCoreMainModel(
                                                                pageKey)![dataIndex]
                                                            .ActionBackOffice
                                                            .toString()
                                                            .toUpperCase(),
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        indexSelect == dataIndex &&
                                                YourOwnerOnThisData == true
                                            ? SizedBox(
                                                height: 20,
                                                width: responsiveWidth,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        Navigator.of(context)
                                                            .push(
                                                                MaterialPageRoute(
                                                          builder: (context) =>
                                                              Vertical_Viewer_Reels(
                                                            lcoreMainModel:
                                                                gcProvider
                                                                    .getLocalDataCoreMainModel(
                                                                        pageKey)
                                                                    .toList(),
                                                            startIndex:
                                                                dataIndex,
                                                          ),
                                                        ));
                                                      },
                                                      child: Container(
                                                        width:
                                                            responsiveWidth / 2,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(0),
                                                          child: Icon(Icons
                                                              .remove_red_eye_outlined),
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width:
                                                          responsiveWidth / 2,
                                                      child: _buildPopupMenuForReels(context, gcProvider.getLocalDataCoreMainModel(pageKey)[dataIndex],dataIndex),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            : SizedBox.shrink(),
                                      ],
                                    );
                                  }
                                },
                                childCount: YourOwnerOnThisData == true
                                    ? gcProvider.getLocalDataCoreMainModel(pageKey).length + 1
                                    : gcProvider.getLocalDataCoreMainModel(pageKey).length,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMainCard() {
    return Consumer<GStoreListManagement_provider>(
      builder: (context, gStoreListManagementPRo, child) {
        if (gStoreListManagementPRo.isLoading) {
          return Center(
              child: CircularProgressIndicator()); // Display loading indicator
        }

        Map<String, String> mabContact = {};
        if (widget.typeObjectComT == 'store') {
          if (gStoreListManagementPRo.storesModelOfJuhaProfile.StoreFacebookURL
              .toString()
              .trim()
              .isNotEmpty)
            mabContact['facebook'] = gStoreListManagementPRo
                .storesModelOfJuhaProfile.StoreFacebookURL
                .toString()
                .trim();
          if (gStoreListManagementPRo.storesModelOfJuhaProfile.StorewebsiteURL
              .toString()
              .trim()
              .isNotEmpty)
            mabContact['website'] = gStoreListManagementPRo
                .storesModelOfJuhaProfile.StorewebsiteURL
                .toString()
                .trim();
          if (gStoreListManagementPRo.storesModelOfJuhaProfile.StoreMob1WhatsApp
              .toString()
              .trim()
              .isNotEmpty)
            mabContact['mob1'] = gStoreListManagementPRo
                .storesModelOfJuhaProfile.StoreMob1WhatsApp
                .toString()
                .trim();
          if (gStoreListManagementPRo.storesModelOfJuhaProfile.StoreMob2WhatsApp
              .toString()
              .trim()
              .isNotEmpty)
            mabContact['mob2'] = gStoreListManagementPRo
                .storesModelOfJuhaProfile.StoreMob2WhatsApp
                .toString()
                .trim();
        } else {
          if (gStoreListManagementPRo.userOfJuhaProfile.MobileUser
              .toString()
              .trim()
              .isNotEmpty)
            mabContact['mob1'] = gStoreListManagementPRo
                .userOfJuhaProfile.MobileUser
                .toString()
                .trim();
        }

        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<GStoreListManagement_provider>(
                    builder: (context, gStoreListManagementPRo, child) {
                      return CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors
                            .grey, // Placeholder background color before image loads
                        backgroundImage: NetworkImage(
                          '$imageload${widget.typeObjectComT == 'store' ? gStoreListManagementPRo.storesModelOfJuhaProfile.StroeLogoImg?.filename.toString() ?? '' : gStoreListManagementPRo.userOfJuhaProfile.urlImageAvatar?['filename'].toString() ?? ''}',
                          headers: {
                            'Content-Type': 'application/json; charset=UTF-8',
                            'x-auth-token': token.toString(),
                          },
                        ),
                        onBackgroundImageError: (exception, stackTrace) {
                          // Error handling, fallback to an error icon
                          print('Image load failed: $exception');
                        },
                        child: (widget.typeObjectComT == 'store' &&
                                    gStoreListManagementPRo
                                            .storesModelOfJuhaProfile
                                            .StroeLogoImg ==
                                        null) ||
                                (widget.typeObjectComT != 'store' &&
                                    gStoreListManagementPRo
                                            .userOfJuhaProfile.urlImageAvatar ==
                                        null)
                            ? Icon(Icons.person,
                                size: 40,
                                color: Colors
                                    .white) // Default icon if image is null
                            : null, // If image exists, no need for child content
                      );
                    },
                  ),

                  // CircleAvatar(
                  //   radius: 40,
                  //   backgroundImage: Image.network(
                  //     '$imageload${widget.typeObjectComT == 'store'
                  //         ? gStoreListManagementPRo.storesModelOfJuhaProfile.StroeLogoImg!.filename.toString()
                  //         : gStoreListManagementPRo.userOfJuhaProfile.urlImageAvatar!['filename'].toString()}',
                  //     loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                  //       if (loadingProgress == null) {
                  //         return child;
                  //       }
                  //       return Center(
                  //         child: CircularProgressIndicator(
                  //           value: loadingProgress.expectedTotalBytes != null
                  //               ? loadingProgress.cumulativeBytesLoaded /
                  //               loadingProgress.expectedTotalBytes!
                  //               : null,
                  //         ),
                  //       );
                  //     },
                  //     fit: BoxFit.cover,
                  //     errorBuilder: (context, exception, stackTrack) => Icon(
                  //       Icons.error,
                  //       size: 32,
                  //     ),
                  //     height: 80,
                  //     width: 80,
                  //     headers: {
                  //       'Content-Type': 'application/json; charset=UTF-8',
                  //       'x-auth-token': token.toString(),
                  //     },
                  //   ).image,
                  // ),

                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // _buildStatColumn('9', 'Core'),
                            // _buildStatColumn('54', 'Ask'),
                            // _buildStatColumn('200', 'Reels'),
                            _buildStatColumnWithLoad(
                                isCoreLoading, coreCount, 'منشور'),
                            _buildStatColumnWithLoad(
                                isAskLoading, askCount, 'سؤال'),
                            _buildStatColumnWithLoad(
                                isReelsLoading, reelsCount, 'رييلز'),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            YourOwnerOnThisData == true
                                ? _buildProfileButton('تعديل المعلومات', () {
                                    if (RoleOfYou == 'store') {
                                      StoresModel storeModel =
                                          StoresModel.fromMap(
                                              gSpecialLocalDataProvider
                                                  .storesModel
                                                  .toJsonID());
                                      generalProvider.setViewStoresModelAddEdit(
                                          2, storeModel);
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  MainCreateMarket()));

                                      //
                                    } else {
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  EditProfileScreen()));
                                    }
                                  })
                                : _buildProfileButton('مشاركة الصفحة', () {}),
                            SizedBox(width: 4),

                            _buildProfileButton('جهات الاتصال', () {
                              showModalBottomSheet(
                                context: context,
                                builder: (BuildContext context) {
                                  return _buildContactInfoSheet(
                                      context, mabContact);
                                },
                              );
                            }),

                            // _buildProfileButton('Share profile'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: sizeSilver * 0.4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              widget.typeObjectComT == 'store'
                                  ? gStoreListManagementPRo
                                      .storesModelOfJuhaProfile.TitleStore
                                      .toString()
                                  : gStoreListManagementPRo
                                      .userOfJuhaProfile.NameUser
                                      .toString(),
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          ExpandableText(
                              text:
                              widget.typeObjectComT == 'store'
                              ? gStoreListManagementPRo
                                  .storesModelOfJuhaProfile.DescriptionStore
                                  .toString()
                              : '',
                            textDirection: TextDirection.rtl,
                            color:  ColorsConstant.graniteGray,
                          ),
                        ],
                      ),
                    ),
                    if (YourOwnerOnThisData == true && RoleOfYou == 'store')
                      GestureDetector(
                        onTap: () {
                          if (YourOwnerOnThisData == true && RoleOfYou == 'store')
                            ShowBottomSheetsettingThreeOption(context);
                            // Navigator.of(context).pushNamed('/yourMarket');
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xFFF5FAFF),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageLinksConstant.Marketblue,
                                    ),
                                    SizedBox(
                                      width: 8,
                                    ),
                                    Text('ادارة المتجر',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios, size: 12),
                            ],
                          ),
                        ),
                      ),
                    if (YourOwnerOnThisData == true && RoleOfYou == 'user')
                      GestureDetector(
                        onTap: () {
                          if (YourOwnerOnThisData == true &&
                              RoleOfYou == 'user') {
                            MyUsersApp_Provider myUsersApp_Provider =
                                Provider.of<MyUsersApp_Provider>(context,
                                    listen: false);
                            GeneralProvider_provider generalProvider =
                                Provider.of<GeneralProvider_provider>(context,
                                    listen: false);
                            GSpecialLocalDataProvider
                                gSpecialLocalDataProvider =
                                Provider.of<GSpecialLocalDataProvider>(context,
                                    listen: false);
                            if (myUsersApp_Provider.userApp.role == 'user') {
                              StoresModel storeModel = StoresModel.fromMap(
                                  StoresModel.staticToJsonID());
                              storeModel.UserId =
                                  myUsersApp_Provider.userApp.id;
                              generalProvider.setViewStoresModelAddEdit(
                                  1, storeModel);
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => Add_Store_Short()));
                            } else if (myUsersApp_Provider.userApp.role ==
                                'store') {
                              StoresModel storeModel = StoresModel.fromMap(
                                  gSpecialLocalDataProvider.storesModel
                                      .toJsonID());

                              generalProvider.setViewStoresModelAddEdit(
                                  2, storeModel);
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => MainCreateMarket()));
                            }
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xFFF5FAFF),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageLinksConstant.Marketblue,
                                    ),
                                    SizedBox(
                                      width: 8,
                                    ),
                                    Text('ترقية الى متجر',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios, size: 12),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper widget to build profile stats (Posts, Followers, Following)
  Column _buildStatColumn(String count, String label) {
    return Column(
      children: [
        Text(count,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text(label),
      ],
    );
  }

  Widget _buildStatColumnWithLoad(bool isLoading, int count, String label) {
    return Column(
      children: [
        isLoading
            ? Shimmer.fromColors(
                baseColor: Colors.grey.withOpacity(0.5),
                highlightColor: Colors.white.withOpacity(0.7),
                child: Container(
                  width: 30,
                  height: 20,
                  color: Colors.grey,
                ),
              )
            : Text(
                count.toString(),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
        SizedBox(height: 4),
        Text(label),
      ],
    );
  }

  // Helper widget to build profile buttons (Edit profile, Share profile)
  Expanded _buildProfileButton(String text, VoidCallback onCallFunction) {
    return Expanded(
      child: OutlinedButton(
        onPressed: onCallFunction,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(text),
      ),
    );
  }

  // Build GridView for user posts
  Widget _buildPostGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: 6, // Add the number of posts you want to display
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // Number of posts per row
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
        ),
        itemBuilder: (context, index) {
          return Container(
            color: Colors.grey[300], // Placeholder for posts
            child: Image.network(
              'https://your-image-url-here', // Add image URL
              fit: BoxFit.cover,
            ),
          );
        },
      ),
    );
  }

  Widget _buildContactInfoSheet(
      BuildContext context, Map<String, String> mabContact) {
    List<Widget> contactWidgets = [];

    // Iterate through mabContact to dynamically generate widgets
    mabContact.forEach((key, value) {
      if (key == 'facebook') {
        contactWidgets.add(
          Row(
            children: [
              Icon(Icons.facebook, color: Colors.blue),
              SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  _launchURL(value); // Navigate to Facebook URL
                },
                child: Text(
                  'Facebook: $value',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        );
      } else if (key == 'website') {
        contactWidgets.add(
          Row(
            children: [
              Icon(Icons.link, color: Colors.blueAccent),
              SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  _launchURL(value); // Navigate to website URL
                },
                child: Text(
                  'Website: $value',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        );
      } else if (key == 'mob1' || key == 'mob2') {
        contactWidgets.add(
          Row(
            children: [
              Icon(Icons.phone, color: Colors.green),
              SizedBox(width: 8),
              Text('Mobile: $value'),
            ],
          ),
        );
      }
      contactWidgets.add(SizedBox(height: 16)); // Add spacing between items
    });

    return Container(
      padding: const EdgeInsets.all(16.0),
      height: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'بيانات جهات الاتصال',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          ...contactWidgets, // Add the dynamically generated contact widgets
        ],
      ),
    );
  }

  // Widget _buildContactInfoSheet(BuildContext context) {
  //   return Container(
  //     padding: const EdgeInsets.all(16.0),
  //     height: 250,
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           'Contact Information',
  //           style: TextStyle(
  //             fontSize: 20,
  //             fontWeight: FontWeight.bold,
  //           ),
  //         ),
  //         SizedBox(height: 16),
  //         // Facebook link
  //         Row(
  //           children: [
  //             Icon(Icons.facebook, color: Colors.blue),
  //             SizedBox(width: 8),
  //             GestureDetector(
  //               onTap: () {
  //                 // Navigate to Facebook URL
  //                 _launchURL('https://www.facebook.com/yourprofile');
  //               },
  //               child: Text(
  //                 'Facebook: facebook.com/yourprofile',
  //                 style: TextStyle(color: Colors.blue),
  //               ),
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: 16),
  //         // Mobile number
  //         Row(
  //           children: [
  //             Icon(Icons.phone, color: Colors.green),
  //             SizedBox(width: 8),
  //             Text('Mobile: +123 456 7890'),
  //           ],
  //         ),
  //         SizedBox(height: 16),
  //         // Website link
  //         Row(
  //           children: [
  //             Icon(Icons.link, color: Colors.blueAccent),
  //             SizedBox(width: 8),
  //             GestureDetector(
  //               onTap: () {
  //                 // Navigate to website URL
  //                 _launchURL('https://www.hayderoz.com');
  //               },
  //               child: Text(
  //                 'Website: www.hayderoz.com',
  //                 style: TextStyle(color: Colors.blue),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Utility function to open a URL
  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // in reels
  Widget _buildPopupMenuForReels(
      BuildContext context, CoreMainModel coreMainModel, int dataIndex) {
    return PopupMenuButton<String>(
      padding: const EdgeInsets.all(0),
      icon: Icon(Icons.more_horiz),
      onSelected: (String value) {
        if (value == 'Edit') {
          AddRLSFunServicesG(context, 2, coreMainModel, false);
        } else if (value == 'Delete') {
          _showDeleteDialog(context, dataIndex);
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          _buildPopupMenuItem('Edit', Icons.edit, 'تعديل'),
          _buildPopupMenuItem('Delete', Icons.remove, 'حذف'),
        ];
      },
    );
  }

  PopupMenuItem<String> _buildPopupMenuItem(
      String value, IconData icon, String text) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(text),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int dataIndex) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('حذف المادة'),
            content: Text('هل انت متاكد من عملية الحذف؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('تراجع'),
              ),
              TextButton(
                onPressed: () {
                  // GRefreshWidget_provider gRefreshWidget_providerProv =
                  //     Provider.of<GRefreshWidget_provider>(context,
                  //         listen: false);
                  // gRefreshWidget_providerProv.removeItem(context, true, dataIndex);

                  GCoreMainProvider gcProvider =   Provider.of<GCoreMainProvider>(context,listen: false);
                  gcProvider.removeItem(context, pageKey, true, dataIndex);
                },
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }
}

class TypeCoreTabBar extends StatelessWidget {
  final Function(int)
      onTabSelected; // Add callback to pass index for PageView navigation

  const TypeCoreTabBar({Key? key, required this.onTabSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<MarketsProvider>(
      builder: (context, marketsProvider, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                marketsProvider.changeTabbarSelect(0); // Update provider state
                onTabSelected(
                    0); // Call the callback to switch PageView to page 0
              },
              child: Container(
                height: 36,
                width: 100,
                margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: (marketsProvider.tabbarSelect == 0)
                      ? ColorsConstant.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "المنشورات",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                      color: (marketsProvider.tabbarSelect == 0)
                          ? ColorsConstant.blue
                          : ColorsConstant.graniteGray),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                marketsProvider.changeTabbarSelect(1);
                onTabSelected(1); // Switch PageView to page 1
              },
              child: Container(
                height: 36,
                width: 100,
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: (marketsProvider.tabbarSelect == 1)
                      ? ColorsConstant.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "الاسئلة",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                      color: (marketsProvider.tabbarSelect == 1)
                          ? ColorsConstant.blue
                          : ColorsConstant.graniteGray),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                marketsProvider.changeTabbarSelect(2);
                onTabSelected(2); // Switch PageView to page 2
              },
              child: Container(
                height: 36,
                width: 100,
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: (marketsProvider.tabbarSelect == 2)
                      ? ColorsConstant.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "الريلزات",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                      color: (marketsProvider.tabbarSelect == 2)
                          ? ColorsConstant.blue
                          : ColorsConstant.graniteGray),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class TabbedPageView extends StatelessWidget {
  final String pageKey; // Add the pageKey as a final variable

  const TabbedPageView({Key? key, required this.pageKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<MarketsProvider>(
      builder: (context, marketsProvider, child) {
        return PageView(
          controller: marketsProvider.pageController,
          onPageChanged: (index) {
            marketsProvider.changeTabbarSelect(index);
          },
          children: [
            CorePageWithSliverList(
              pageKey: pageKey,
            ),
            CorePageWithSliverList(
              pageKey: pageKey,
            ),
            CorePageWithSliverList(
              pageKey: pageKey,
            ),
          ],
        );
      },
    );
  }
}

class CorePage extends StatelessWidget {
  const CorePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10, // Example number of posts
      itemBuilder: (context, index) {
        return InstagramPost(
          username: 'User $index',
          profileImageUrl:
              'https://commondatastorage.googleapis.com/codeskulptor-assets/lathrop/asteroid_blend.png',
          postImageUrl:
              'https://commondatastorage.googleapis.com/codeskulptor-assets/lathrop/asteroid_blend.png',
          caption: 'This is a caption for post $index on CorePage',
        );
      },
    );
  }
}

class AskedPage extends StatelessWidget {
  const AskedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5, // Example number of posts
      itemBuilder: (context, index) {
        return InstagramPost(
          username: 'AskedUser $index',
          profileImageUrl:
              'https://commondatastorage.googleapis.com/codeskulptor-assets/lathrop/asteroid_blend.png',
          postImageUrl:
              'https://commondatastorage.googleapis.com/codeskulptor-assets/lathrop/asteroid_blend.png',
          caption: 'This is a question or post $index on AskedPage',
        );
      },
    );
  }
}

class ReelsPage extends StatelessWidget {
  const ReelsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 8, // Example number of posts
      itemBuilder: (context, index) {
        return InstagramPost(
          username: 'ReelUser $index',
          profileImageUrl:
              'https://commondatastorage.googleapis.com/codeskulptor-assets/lathrop/asteroid_blend.png',
          postImageUrl:
              'https://commondatastorage.googleapis.com/codeskulptor-assets/lathrop/asteroid_blend.png',
          caption: 'This is a reel post $index on ReelsPage',
        );
      },
    );
  }
}

class InstagramPost extends StatelessWidget {
  final String username;
  final String profileImageUrl;
  final String postImageUrl;
  final String caption;

  const InstagramPost({
    Key? key,
    required this.username,
    required this.profileImageUrl,
    required this.postImageUrl,
    required this.caption,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(profileImageUrl),
            ),
            title:
                Text(username, style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Icon(Icons.more_vert),
          ),
          Image.network(postImageUrl),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              caption,
              style: TextStyle(fontSize: 14),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Icon(Icons.favorite_border),
                SizedBox(width: 16),
                Icon(Icons.comment),
                SizedBox(width: 16),
                Icon(Icons.send),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CorePageWithSliverList extends StatelessWidget {
  final String pageKey; // Add the pageKey as a final variable

  const CorePageWithSliverList({Key? key, required this.pageKey})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        Consumer<GCoreMainProvider>(
          builder: (context, gcProvider, child) {
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (gcProvider.getLocalDataCoreMainModel(pageKey).isEmpty) {
                    return gcProvider.isLoading
                        ? Center(
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey.withOpacity(0.5),
                              highlightColor: Colors.white.withOpacity(0.7),
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.51,
                                width: MediaQuery.of(context).size.width * 0.98,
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
                        : Center(child: EmptyListASK());
                  }

                  if (index ==
                      gcProvider.getLocalDataCoreMainModel(pageKey).length) {
                    return gcProvider.isLoading
                        ? Center(
                            child:
                                CircularProgressIndicator(color: Colors.green))
                        : SizedBox.shrink();
                  }

                  return Text('asd'); // Replace with your actual item widget

                  // Uncomment and use the following instead of Text when ready
                  // return Item_Ask_View(
                  //   key: ValueKey(gcProvider.getLocalDataCoreMainModel(pageKey)[index].DateUpdate!.millisecondsSinceEpoch.toString()),
                  //   coreMainModel: gcProvider.getLocalDataCoreMainModel(pageKey)[index],
                  //   // Add the rest of your item properties here
                  // );
                },
                childCount:
                    gcProvider.getLocalDataCoreMainModel(pageKey).length + 1,
              ),
            );
          },
        ),
      ],
    );
  }
}
