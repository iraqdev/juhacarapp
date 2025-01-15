import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/FilterStageDir/FilterStagePageMain.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskWid/AskJuhaContainer.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/itemAskInSearchResultViwe/Item_Ask_View_widget.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/StatisticsPage.dart';
import 'package:juhacar/provider/AskCoreBtnBar_provider.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import 'AskJuhaItemAI/QuestionCard.dart';
import 'AskWid/AboutAskJuha.dart';
import 'AskWid/EmptyListASK.dart';
import 'AskWid/PinkPlusButton.dart';

class MainAskStageCreateAndListView extends StatefulWidget {
  const MainAskStageCreateAndListView({Key? key}) : super(key: key);

  @override
  State<MainAskStageCreateAndListView> createState() => _MainAskStageCreateAndListViewState();
}

class _MainAskStageCreateAndListViewState extends State<MainAskStageCreateAndListView>{
    // with TickerProviderStateMixin {
  // late TabController _tabController;

  late MyUsersApp_Provider myUsersApp_Provider;
  late String IdOwner;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel;
  late GeneralProvider_provider generalProvider;
  String pageKey = 'AskStage';
  //----
  bool _pinned = true;
  bool _snap = false;
  bool _floating = false;

  late GCoreMainProvider gCoreMainProvider;
  late ScrollController _mainScrollController;
  Timer? _debounce;
  Color _textColor = Colors.black54;
  double offset =150;


  double sizeSilver = 50;
  bool get _isSliverAppBarExpanded {
    return _mainScrollController.hasClients && _mainScrollController.offset > (sizeSilver - kToolbarHeight);
  }

  bool lastStatus = true;

  void _onScroll() {
    final screenHeight = MediaQuery.of(context).size.height;
    final offset   = screenHeight * 0.15; // 8% of screen height
    if (_mainScrollController.position.pixels >= _mainScrollController.position.maxScrollExtent +offset) {
      print('begin scroll');
      _reloadsearchCorBySubmit(context);
    }

    if (lastStatus != _isSliverAppBarExpanded) {
      lastStatus = _isSliverAppBarExpanded;
      setState(() {});
    }
  }

  //---
  List<SearchDynModel> otherTextExpr=[];
  String role='';
  String idUSer='';
  @override
  void initState() {
    super.initState();
    _mainScrollController = ScrollController();
    _mainScrollController.addListener(_onScroll);
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    role = myUsersApp_Provider.userApp.role.toString();
    idUSer =  myUsersApp_Provider.userApp.id.toString();
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);

    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    // if (myUsersApp_Provider.userApp.role.toString() == 'user'){

      SearchDynModel sdm =   addToTextExpr(
        nameF: CoreMainModel.UserIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: myUsersApp_Provider.userApp.id.toString(),
        opr2: '',
        valueF2: '',
      );
      otherTextExpr.clear();
      otherTextExpr.add(sdm);


    // }else
      if (myUsersApp_Provider.userApp.role.toString() == 'store') {
      storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
      //
      // SearchDynModel sdm =   addToTextExpr(
      //   nameF: CoreMainModel.DepartmentIdFN(),
      //   typeF: 'string',
      //   haveRange: false,
      //   opr1: '=',
      //   valueF1: storeModel.ListDepartmentActive![0].Department,
      //   opr2: '',
      //   valueF2: '',
      // );
      //
      // otherTextExpr.clear();//.removeWhere((element) => element.nameF ==  CoreMainModel.DepartmentIdFN());
      // otherTextExpr.add(sdm);
    }

    // _tabController = TabController(length: 2, initialIndex: 0, vsync: this);
    // _tabController.addListener(_handleTabSelection);



    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    // gCoreMainProvider.getData(context);
    /*
     SearchDynModel sdm =   addToTextExpr(
        nameF: CoreMainModel.UserIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: myUsersApp_Provider.userApp.id.toString(),
        opr2: '',
        valueF2: '',
      );

      otherTextExpr.clear();
      otherTextExpr.add(sdm);
      _searchCorBySubmit
     */
    getDataInit();


  }
  @override
  void dispose() {
    _debounce?.cancel();
    _mainScrollController.removeListener(_onScroll);
    _mainScrollController.dispose();
    super.dispose();
  }
  List<String> ListJsnAna= [
    'Animation - 1729284949517.json',
    'Animation - 1729285088801.json',
    'Animation - 1729285093007.json',
    'Animation - 1729285095973.json',
    'Animation - 1729285128904.json',
    'Animation - 1729285209174.json',
    'Animation - 1729285209174 (1).json',
    'Animation - 1729285226989.json',
    'Animation - 1729285230974.json',
    'buscaronroad.json'
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      body:
      CustomScrollView(
        controller: _mainScrollController,
        slivers: <Widget>[
            SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: true,
            floating: false,
            expandedHeight: sizeSilver,

            elevation: 0,
            backgroundColor: Colors.white,
            centerTitle: true,
            title:Text('اسال جحا'),

            leading:
            PopupMenuButton<String>(
              color: Colors.white,
              icon: Icon(Icons.tune, color: Colors.black87,size: 32,), // Customize your icon here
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
                  //       builder: (context) => StatisticsPage(),
                  //     ),
                  //   );
                    break;
                  default:
                    break;
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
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
                PopupMenuItem<String>(
                  value: 'statistics',
                  child: ListTile(
                    leading: Icon(Icons.bar_chart),
                    title: Text('Statistics'),
                  ),
                ),
              ],
            ),

            actions: [
              if (!(myUsersApp_Provider.userApp.role.toString() == 'developer' || myUsersApp_Provider.userApp.role.toString() == 'FullAdmin'))
                IconButton(
                  onPressed: () {
                    AskCoreBtnBar_provider askCoreBtnBar_provider = Provider.of<AskCoreBtnBar_provider>(context, listen: false);
                    askCoreBtnBar_provider.setIndexMenu(100);
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_forward,
                    color: ColorsConstant.eerieBlack,
                    size: 30,
                  )),
            ],

            bottom:
            PreferredSize(
              preferredSize: Size.fromHeight(50.0),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child:
                Container(
                  color: Colors.white54,
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child:

                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: listbuttonBuild(),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),

          ),

            if(words.length>0)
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
                        ),//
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



          //filtter item
          Consumer<FilterProvider>(
            builder: (context, filterProvider, child) {


              return SliverToBoxAdapter(
                child:
                filterProvider.listAnyListModelSelected.isEmpty?
                SizedBox.shrink():
                Container(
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
                          ),//
                          height: 50.0, // Fixed height f/ Fixed height for the ListView
                          child: Directionality(
                            textDirection: TextDirection.rtl,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: filterProvider.listAnyListModelSelected.length,
                              itemBuilder: (context, index) {
                                final word = filterProvider.listAnyListModelSelected[index];
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Chip(
                                    label: Text(word.ValueTitle.toString()),
                                    onDeleted: () {
                                      setState(() {
                                        filterProvider.removeSelectedFromList(word.idaVAlaue.toString());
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
              return
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index)
                    {


                      if (gcProvider.getLocalDataCoreMainModel(pageKey).isEmpty) {
                        return gcProvider.getIsLoading(pageKey)
                            ?
                        Center(
                          child:
                          Shimmer.fromColors(
                            baseColor: Colors.grey.withOpacity(0.5),
                            highlightColor: Colors.white.withOpacity(0.7),
                            child: Container(
                              height: MediaQuery.of(context).size.height * 0.51,
                              width: MediaQuery.of(context).size.width * 0.98,
                              margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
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
                                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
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

                      if (index == gcProvider.getLocalDataCoreMainModel(pageKey).length) {
                        return gcProvider.getIsLoading(pageKey) ? Center(child: CircularProgressIndicator(color: Colors.green,)) : SizedBox.shrink();//
                      }

                      return QuestionCard(
                        key: ValueKey(gcProvider.getLocalDataCoreMainModel(pageKey)[index].DateUpdate!.millisecondsSinceEpoch.toString()),//DateTime.now().millisecondsSinceEpoch),
                        IsStore:  myUsersApp_Provider.userApp.StoreID.toString() ,
                        role:role,
                        idUSer:idUSer,
                        coreMainModel: gcProvider.getLocalDataCoreMainModel(pageKey)[index],
                        index: index,
                        onRemove: ()
                        {
                        gcProvider.removeItem(context, pageKey, true, index);
                          Provider.of<CountAllTypeProvider>(context, listen: false).addRemoveAsk(context, -1);
                      },
                        token: myUsersApp_Provider.userApp.token.toString(),
                        imagePath: gcProvider.getLocalDataCoreMainModel(pageKey)[index].ListMedia!.firstWhere((element) => element.ViewerType == 'Image', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString(),

                        userAppMain:myUsersApp_Provider.userApp,
                        gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                        titleValueProperty: CentralGetCOREWithTypeFilter().getValueInfoForTitle(context, 'ask', gcProvider.getLocalDataCoreMainModel(pageKey)[index], gSpecialLocalDataProvider),
                        titleDepartment: CentralGetCOREWithTypeFilter().getDepartmentForTitle(context, gcProvider.getLocalDataCoreMainModel(pageKey)[index], gSpecialLocalDataProvider),
                        titleCategory: CentralGetCOREWithTypeFilter().getCategoriesForTitle(context, gcProvider.getLocalDataCoreMainModel(pageKey)[index], gSpecialLocalDataProvider),
                      );
                    },
                    childCount: gcProvider.getLocalDataCoreMainModel(pageKey).length + 1,
                  ),
                );
            },
          ),

        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          MyUsersApp_Provider userProviderTst = Provider.of<MyUsersApp_Provider>(context, listen: false);
          if(userProviderTst.userApp.id.toString().isEmpty){
            navigateGeustUserToLoginOrCreateAccount(context);
          }else{
            CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
            coreMainModel.CoreOrAsk='ask';
            // AddADSFunServicesG(context,1,coreMainModel,false);
            //  String pageKey = 'AskStage';
            AddASKFunServicesG(context,1,coreMainModel,false,'select','select','',pageKey);
          }

        },
        label: Text(
          "اسال",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.white),
        ),
        backgroundColor: Colors.redAccent,
        icon: Icon(Icons.add, color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        elevation: 5,
        extendedPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    );
  }

  // _handleTabSelection() {
  //   if (_tabController.indexIsChanging) {
  //     print(_tabController.index);
  //     setState(() {});
  //   }
  // }


  List<Widget> listbuttonBuild() {
    List<Widget> Lw=[];
    Lw =
    [
      // Container(
      //   width: 1,
      //   height: 40,
      //   color: Colors.black,
      // ),
      SizedBox(width: 5,),
      Consumer<GCoreMainProvider>(
          builder: (context, gcProvider, child) {

            return



              StoreSVGButton(
                isLoading: gcProvider.getIsLoading(pageKey),


                indBtn: 100,
                color: Colors.white,
                icon: ImageLinksConstant.askJuhaIcon,
                title:  "اسئلتك",
                onTap: () {
                  //AskCoreBtnBar_provider
                  AskCoreBtnBar_provider askCoreBtnBar_provider = Provider.of<AskCoreBtnBar_provider>(context, listen: false);
                  askCoreBtnBar_provider.setIndexMenu(100);

                  SearchDynModel sdm =   addToTextExpr(
                    nameF: CoreMainModel.UserIdFN(),
                    typeF: 'string',
                    haveRange: false,
                    opr1: '=',
                    valueF1: myUsersApp_Provider.userApp.id.toString(),
                    opr2: '',
                    valueF2: '',
                  );

                  otherTextExpr.clear();
                  otherTextExpr.add(sdm);
                  _searchCorBySubmit(context);

                },
              );
          }
      ),

    ];
    if(myUsersApp_Provider.userApp.role=='user'){



    }
    else
   if(myUsersApp_Provider.userApp.role=='store'){
      Lw.addAll(
      [
        Consumer<GCoreMainProvider>(
            builder: (context, gcProvider, child) {

              return



                StoreSVGButton(

                  isLoading: gcProvider.getIsLoading(pageKey),


                  indBtn: 101,
                  color: Colors.white,
                  icon: ImageLinksConstant.askJuhaIcon,
                  title:  "اسئلة موجهة لك",
                  onTap: () {
                    //AskCoreBtnBar_provider
                    AskCoreBtnBar_provider askCoreBtnBar_provider = Provider.of<AskCoreBtnBar_provider>(context, listen: false);
                    askCoreBtnBar_provider.setIndexMenu(101);

                    SearchDynModel sdm =   addToTextExpr(
                      nameF: CoreMainModel.DepartmentIdFN(),
                      typeF: 'string',
                      haveRange: false,
                      opr1: '=',
                      valueF1: storeModel.ListDepartmentActive![0].Department,
                      opr2: '',
                      valueF2: '',
                    );

                    otherTextExpr.clear();//.removeWhere((element) => element.nameF ==  CoreMainModel.DepartmentIdFN());
                    otherTextExpr.add(sdm);

                    _searchCorBySubmit(context);

                  },
                );
            }
        ),

      ]);



    }
   else{
     gSpecialLocalDataProvider.ListSettingDepartmentModel.forEach((dep){
       Lw.add(
           Consumer<GCoreMainProvider>(
               builder: (context, gcProvider, child) {

                 return
                   StoreSVGButton(
                   isLoading: gcProvider.getIsLoading(pageKey),

                   indBtn: dep.Index??0,
                   color: Colors.white,
                   icon: './assets/${dep.AssetsImg.toString()}',
                   title:  "اسئلة ${dep.DepartmentAr.toString()}",
                   onTap: () {
                     AskCoreBtnBar_provider askCoreBtnBar_provider = Provider.of<AskCoreBtnBar_provider>(context, listen: false);
                     askCoreBtnBar_provider.setIndexMenu( dep.Index??0);

                     SearchDynModel sdm =   addToTextExpr(
                       nameF: CoreMainModel.DepartmentIdFN(),
                       typeF: 'string',
                       haveRange: false,
                       opr1: '=',
                       valueF1: dep.Department.toString(),
                       opr2: '',
                       valueF2: '',
                     );
                     // SearchDynModel sdm1 =   addToTextExpr(
                     //   nameF: CoreMainModel.UserIdFN(),
                     //   typeF: 'string',
                     //   haveRange: false,
                     //   opr1: '=',
                     //   valueF1: myUsersApp_Provider.userApp.id.toString(),
                     //   opr2: '',
                     //   valueF2: '',
                     // );
                     otherTextExpr.clear();
                     otherTextExpr.add(sdm);
                     // otherTextExpr.add(sdm1);




                     _searchCorBySubmit(context);


                   },
                 );
               }
           ));
       // Lw.add( Container(
       //   width: 1,
       //   height: 40,
       //   color: Colors.black,
       // ));
     });
     /*
      StoreSVGButton(
          color: Colors.grey[200],
          icon: ImageLinksConstant.rocket,
          title: 'جميع الاسئلة',
          onTap: () {

            // Navigator.of(context).pushNamed('/MainWalletStage');
            //AdsMangerScreen
          },
        ),
        Container(
          width: 1,
          height: 40,
          color: Colors.black,
        ),
        StoreSVGButton(
          color: Colors.grey[200],
          icon: ImageLinksConstant.rocket,
          title: 'باقات المتجر',
          onTap: () {

            // Navigator.of(context).pushNamed('/MainWalletStage');
            //AdsMangerScreen
          },
        ),
        Container(
          width: 1,
          height: 40,
          color: Colors.black,
        ),
        StoreSVGButton(
          color: Colors.grey[200],
          icon: ImageLinksConstant.rocket,
          title: 'باقات المتجر',
          onTap: () {

            // Navigator.of(context).pushNamed('/MainWalletStage');
            //AdsMangerScreen
          },
        ),
       */
    }
    return Lw;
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
    words = searchTerm.trim().split(RegExp(r'\s+')).where((word) => word.isNotEmpty).toList();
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

   getDataInit() async {
     Future.microtask(() => gCoreMainProvider.getData(context,pageKey,'ask',false,'',otherTextExpr,[],[],'DESC'));
  }
  void _searchCorBySubmit(BuildContext context) async {
    gCoreMainProvider.clearList(pageKey);
    _showLoadingIndicator();

    FilterProvider filterProvider = Provider.of<FilterProvider>(context, listen: false);

    await Future.microtask(() => gCoreMainProvider.getData(context,pageKey,'ask',false, '', otherTextExpr,words, filterProvider.listAnyListModelSelected,filterProvider.sortDir));
    _hideLoadingIndicator();
  }

  void _reloadsearchCorBySubmit(BuildContext context) async {
    print('reload');
    _showLoadingIndicator();
    FilterProvider filterProvider = Provider.of<FilterProvider>(context, listen: false);
    await Future.microtask(() => gCoreMainProvider.loadMoreData(context,pageKey,'ask',false, '', gCoreMainProvider.getLocalDataCoreMainModel(pageKey).length,otherTextExpr, words, filterProvider.listAnyListModelSelected,filterProvider.sortDir));
    _hideLoadingIndicator();
  }
}


 
class StoreSVGButton extends StatelessWidget {
  final Color color;
  final String icon;
  final String title;
  final int indBtn;
  final bool isLoading;
  final VoidCallback onTap;

  const StoreSVGButton({
    Key? key,
    required this.color,
    required this.onTap,
    required this.title,
    required this.icon,
    required this.indBtn,
    required this.isLoading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AskCoreBtnBar_provider>(
      builder: (context, askCoreBtnBar_provider, child) {
        bool isSelected = askCoreBtnBar_provider.indBtn == indBtn;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: SizedBox(
            width: (MediaQuery.of(context).size.width/2)-15,
            child:
            ElevatedButton(

              onPressed: isLoading ? null : () {
                onTap();
                askCoreBtnBar_provider.setIndexMenu(indBtn);
              },
              style:
              isSelected?
              ElevatedButton.styleFrom(
                backgroundColor: isSelected ? Colors.black : color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0
                // padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              )
              :
              OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                side: BorderSide(color: Colors.grey,width: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                  elevation: 0
              ),
              child: isLoading
                  ? Stack(
                alignment: AlignmentDirectional.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        if(isSelected)
                          Icon(
                            Icons.circle,
                            color: Colors.blue,
                            size: 10,
                          ),
                          SizedBox(width: 5),
                          Text(
                            title,
                            style: TextStyle(color: !isSelected ? Colors.black : color, fontSize: 12,fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      Positioned(
                        child: CircularProgressIndicator(
                          color: Colors.grey,
                          strokeWidth: 1,

                        ),
                      ),
                    ],
                  )
                  :
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if(isSelected)
                    Icon(
                      Icons.circle,
                      color: Colors.blue,
                      size: 10,
                    ),
                  SizedBox(width: 5),
                  Text(
                    title,
                    style: TextStyle(color: !isSelected ? Colors.black : color, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

