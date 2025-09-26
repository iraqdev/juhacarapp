import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/FilterStageDir/FilterStagePageMain.dart';
import 'package:juhacar/pages/aaaMapPage/FilterStageDir/otherFilter/PriceFiltterWid.dart';
import 'package:juhacar/pages/aaaMapPage/FilterStageDir/otherFilter/StoreSelector.dart';
import 'package:juhacar/pages/aaaMapPage/FilterStageDir/otherFilter/TwoDateWid.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';

class ViewModePostsAppBar extends StatefulWidget {
  final String pageKey; // Add the pageKey as a final variable

  const ViewModePostsAppBar({super.key, required this.pageKey});

  @override
  State<ViewModePostsAppBar> createState() => _ViewModePostsAppBarState();
}

class _ViewModePostsAppBarState extends State<ViewModePostsAppBar> {
  bool _pinned = true;
  bool _snap = false;
  bool _floating = false;
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late GeneralProvider_provider generalProvider;
  late GCoreMainProvider gCoreMainProvider;

  Color _textColor = Colors.black54;
  double offset = 150;
  @override
  void initState() {
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    // gCoreMainProvider.getData(context);
    Future.microtask(() => gCoreMainProvider.getData(
        context,
        widget.pageKey,
        'core',
        false,
        gSpecialLocalDataProvider.storesModel.id.toString(),
        [],
        [],
        [],
        'DESC'));
    // Future.microtask(() => getTokenFromFCM());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
      child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: (myUsersApp_Provider.userApp.role.toString() ==
                        'developer' ||
                    myUsersApp_Provider.userApp.role.toString() == 'FullAdmin')
                ? MainAxisAlignment.end
                : MainAxisAlignment.spaceBetween,
            children: [
              if (!(myUsersApp_Provider.userApp.role.toString() ==
                      'developer' ||
                  myUsersApp_Provider.userApp.role.toString() == 'FullAdmin'))
                IconButton(
                    onPressed: () {
                      if (!(myUsersApp_Provider.userApp.role.toString() ==
                              'developer' ||
                          myUsersApp_Provider.userApp.role.toString() ==
                              'FullAdmin')) {
                        GRefreshWidget_provider gRefreshWidget_providerProv =
                            Provider.of<GRefreshWidget_provider>(context,
                                listen: false);

                        gRefreshWidget_providerProv.get_lReelsInCoreMainModel(
                            myUsersApp_Provider.userApp.token.toString(),
                            0,
                            30);
                        Navigator.pop(context);
                      }
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: ColorsConstant.graniteGray,
                      size: 30,
                    )),
              Row(
                // mainAxisAlignment:MainAxisAlignment.end,
                children: [
                  if ((myUsersApp_Provider.userApp.role.toString() ==
                          'developer' ||
                      myUsersApp_Provider.userApp.role.toString() ==
                          'FullAdmin'))
                    //بحث حالة الظهور  Status_ShowFN
                    Consumer<FilterProvider>(
                        builder: (context, filterProvider, child) {
                      String StatusShow = filterProvider.otherExpr
                                  .firstWhere(
                                      (test) =>
                                          test.nameF.toString() ==
                                          CoreMainModel.Status_ShowFN(),
                                      orElse: () => SearchDynModel())
                                  .valueF1
                                  .toString() ==
                              'online'
                          ? 'online'
                          : filterProvider.otherExpr
                                      .firstWhere(
                                          (test) =>
                                              test.nameF.toString() ==
                                              CoreMainModel.Status_ShowFN(),
                                          orElse: () => SearchDynModel())
                                      .valueF1
                                      .toString() ==
                                  'expired'
                              ? 'expired'
                              : filterProvider.otherExpr
                                          .firstWhere(
                                              (test) =>
                                                  test.nameF.toString() ==
                                                  CoreMainModel.Status_ShowFN(),
                                              orElse: () => SearchDynModel())
                                          .valueF1
                                          .toString() ==
                                      'draft'
                                  ? 'draft'
                                  : 'general';
                      return GestureDetector(
                        onTap: () {
                          _showStatusShowBottomSheet(context);

                          /*
                          _showdatesBottomSheet
                           */
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                            margin: const EdgeInsets.only(right: 10, left: 10),
                            child: SvgPicture.asset(
                              StatusShow == 'online'
                                  ? ImageLinksConstant.online
                                  : StatusShow == 'expired'
                                      ? ImageLinksConstant.expired
                                      : StatusShow == 'draft'
                                          ? ImageLinksConstant.draft
                                          : ImageLinksConstant.infoGeneral,
                              width: 32,
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                        ),
                      );
                    }),
                  if ((myUsersApp_Provider.userApp.role.toString() ==
                          'developer' ||
                      myUsersApp_Provider.userApp.role.toString() ==
                          'FullAdmin'))
                    //بحث حالة قرار الادمن ActionBackOfficeFN
                    Consumer<FilterProvider>(
                        builder: (context, filterProvider, child) {
                      return GestureDetector(
                        onTap: () {
                          _showActionBackOfficeBottomSheet(context);

                          /*
                          _showdatesBottomSheet
                           */
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                              margin:
                                  const EdgeInsets.only(right: 10, left: 10),
                              child: Icon(Icons.headset_mic)
                              // SvgPicture.asset(
                              //   ImageLinksConstant.decision,
                              //   width: 32,
                              //   fit: BoxFit.fitHeight,
                              // ),
                              ),
                        ),
                      );
                    }),

                  //بحث تاريخي
                  if ((myUsersApp_Provider.userApp.role.toString() ==
                          'developer' ||
                      myUsersApp_Provider.userApp.role.toString() ==
                          'FullAdmin'))
                    GestureDetector(
                      onTap: () {
                        _showDatesBottomSheet(context);
                        /*
                      _showdatesBottomSheet
                       */
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 2),
                        child: Container(
                          width: 42,
                          height: 42,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: ColorsConstant.graniteGray2,
                                  width: 1)),
                          child: SvgPicture.asset(
                            ImageLinksConstant.calenderFlat,
                            width: 32,
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ),
                    ),
                  //بحث سعر
                  if ((myUsersApp_Provider.userApp.role.toString() ==
                          'developer' ||
                      myUsersApp_Provider.userApp.role.toString() ==
                          'FullAdmin'))
                    GestureDetector(
                      onTap: () {
                        _showPriceBottomSheet(context);
                        /*
                      _showdatesBottomSheet
_showStoreBottomSheet
_showgovernoratesBottomSheet
                       */
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 2),
                        child: Container(
                          width: 42,
                          height: 42,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: ColorsConstant.graniteGray2,
                                  width: 1)),
                          child: SvgPicture.asset(
                            ImageLinksConstant.walletFlat,
                            width: 32,
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ),
                    ),

                  //بحث متجري
                  GestureDetector(
                    onTap: () {
                      _showStoreBottomSheet(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 2),
                      child: Container(
                        width: 42,
                        height: 42,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: ColorsConstant.graniteGray2, width: 1)),
                        child: SvgPicture.asset(ImageLinksConstant.shopFlat,
                            fit: BoxFit.fitHeight),
                      ),
                    ),
                  ),
                  //بحث موقعي
                  Consumer<FilterProvider>(
                      builder: (context, filterProvider, child) {
                    return GestureDetector(
                      onTap: () {
                        _showGovernoratesBottomSheet(context);

                        /*
                          _showdatesBottomSheet
                           */
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 2),
                        child: Container(
                          width: 42,
                          height: 42,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: ColorsConstant.graniteGray2,
                                  width: 1)),
                          child: SvgPicture.asset(
                            ImageLinksConstant.IraqFlat,
                            width: 32,
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ),
                    );
                  }),
                  //بحث نصي
                  GestureDetector(
                    onTap: () {
                      _showSearchDialog(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 2),
                      child: Container(
                        width: 42,
                        height: 42,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: ColorsConstant.graniteGray2, width: 1)),
                        child: SvgPicture.asset(
                          ImageLinksConstant.searchFlat,
                          fit: BoxFit.fitHeight,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ),
                  //بحثي فلتري
                  GestureDetector(
                    onTap: () {
                      _showFilterDialog(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 2),
                      child: Container(
                        width: 42,
                        height: 42,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: ColorsConstant.graniteGray2, width: 1)),
                        child: SvgPicture.asset(
                          ImageLinksConstant.settingSlidersIcon,
                          width: 32,
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          )),
    );
  }

  void _showFilterDialog(BuildContext context) {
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

        return Stack(
          children: [
            Positioned(
              top: MediaQuery.of(context).padding.top +
                  10, // Start just below the status bar
              left: 0,
              right: 0,
              child: Dialog(
                insetPadding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20.0),
                  ),
                ),
                child: Directionality(
                  textDirection: TextDirection.rtl, // Set the layout to RTL
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'بحث نصي',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.blueAccent,
                          ),
                        ),
                        SizedBox(height: 20),
                        TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            hintText: 'ما الذي تبحث عنه ؟',
                            hintStyle: TextStyle(color: Colors.grey),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.0)),
                              borderSide: BorderSide(
                                  color: Colors.blueAccent, width: 2),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.0)),
                              borderSide: BorderSide(
                                  color: Colors.blueAccent, width: 2),
                            ),
                            prefixIcon:
                                Icon(Icons.search, color: Colors.blueAccent),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              child: Text(
                                'الغاء',
                                style: TextStyle(color: Colors.redAccent),
                              ),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            TextButton(
                              child: Text(
                                'بحث',
                                style: TextStyle(color: Colors.blueAccent),
                              ),
                              onPressed: () {
                                String searchTerm = searchController.text;
                                Navigator.of(context).pop();
                                SearchCore(searchTerm, context);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // void _showSearchDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       TextEditingController searchController = TextEditingController();
  //
  //       return Dialog(
  //         insetPadding: EdgeInsets.zero,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.vertical(
  //             bottom: Radius.circular(20.0),
  //           ),
  //         ),
  //         child: Directionality(
  //           textDirection: TextDirection.rtl, // Set the layout to RTL
  //           child: Container(
  //             width: MediaQuery.of(context).size.width,
  //             constraints: BoxConstraints(
  //               maxHeight: MediaQuery.of(context).size.height * 0.3,
  //             ),
  //             padding: EdgeInsets.all(20.0),
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   'بحث نصي',
  //                   style: TextStyle(
  //                     fontWeight: FontWeight.bold,
  //                     fontSize: 20,
  //                     color: Colors.blueAccent,
  //                   ),
  //                 ),
  //                 SizedBox(height: 20),
  //                 TextField(
  //                   controller: searchController,
  //                   decoration: InputDecoration(
  //                     hintText: 'ما الذي تبحث عنه ؟',
  //                     hintStyle: TextStyle(color: Colors.grey),
  //                     enabledBorder: OutlineInputBorder(
  //                       borderRadius: BorderRadius.all(Radius.circular(10.0)),
  //                       borderSide: BorderSide(color: Colors.blueAccent, width: 2),
  //                     ),
  //                     focusedBorder: OutlineInputBorder(
  //                       borderRadius: BorderRadius.all(Radius.circular(10.0)),
  //                       borderSide: BorderSide(color: Colors.blueAccent, width: 2),
  //                     ),
  //                     prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
  //                   ),
  //                 ),
  //                 SizedBox(height: 20),
  //                 Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     TextButton(
  //                       child: Text(
  //                         'الغاء',
  //                         style: TextStyle(color: Colors.redAccent),
  //                       ),
  //                       onPressed: () {
  //                         Navigator.of(context).pop();
  //                       },
  //                     ),
  //                     TextButton(
  //                       child: Text(
  //                         'بحث',
  //                         style: TextStyle(color: Colors.blueAccent),
  //                       ),
  //                       onPressed: () {
  //                         String searchTerm = searchController.text;
  //                         Navigator.of(context).pop();
  //                         SearchCore(searchTerm, context);
  //                       },
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  // void _showSearchDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       TextEditingController searchController = TextEditingController();
  //
  //       return AlertDialog(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.all(Radius.circular(20.0)),
  //         ),
  //         title: Text(
  //           'بحث نصي',
  //           style: TextStyle(
  //             fontWeight: FontWeight.bold,
  //             fontSize: 20,
  //             color: Colors.blueAccent,
  //           ),
  //         ),
  //         content: TextField(
  //           controller: searchController,
  //           decoration: InputDecoration(
  //             hintText: 'ما الذي تبحث عنه ؟',
  //             hintStyle: TextStyle(color: Colors.grey),
  //             enabledBorder: OutlineInputBorder(
  //               borderRadius: BorderRadius.all(Radius.circular(10.0)),
  //               borderSide: BorderSide(color: Colors.blueAccent, width: 2),
  //             ),
  //             focusedBorder: OutlineInputBorder(
  //               borderRadius: BorderRadius.all(Radius.circular(10.0)),
  //               borderSide: BorderSide(color: Colors.blueAccent, width: 2),
  //             ),
  //             prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
  //           ),
  //         ),
  //         actions: <Widget>[
  //           TextButton(
  //             child: Text(
  //               'الغاء',
  //               style: TextStyle(color: Colors.redAccent),
  //             ),
  //             onPressed: () {
  //               Navigator.of(context).pop();
  //             },
  //           ),
  //           TextButton(
  //             child: Text(
  //               'بحث',
  //               style: TextStyle(color: Colors.blueAccent),
  //             ),
  //             onPressed: () {
  //               String searchTerm = searchController.text;
  //               Navigator.of(context).pop();
  //               SearchCore(searchTerm, context);
  //             },
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  void SearchCore(String searchTerm, BuildContext context) {
    List<String> words = [];
    words = searchTerm
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    filterProvider.setWordList(words);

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
    print('from appbar filtter');
    gCoreMainProvider.clearList(
      widget.pageKey,
    );
    _showLoadingIndicator();
    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    await Future.microtask(() => gCoreMainProvider.getData(
        context,
        widget.pageKey,
        'core',
        false,
        filterProvider.StoreID.toString(),
        filterProvider.otherExpr,
        filterProvider.words,
        filterProvider.listAnyListModelSelected,
        filterProvider.sortDir));
    _hideLoadingIndicator();
  }

  void _showPriceBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return BottomSheetPriceContent(onSubmitSearch: _searchCorBySubmit);
      },
    );
  }

  void _showDatesBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Twodatewid(onSubmitSearch: _searchCorBySubmit);
      },
    );
  }

  void _showStoreBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 1,
          child: StoreSelector(
            onSubmitSearch: _searchCorBySubmit,
            widthParent: MediaQuery.of(context).size.width,
          ),
        );
      },
    );
  }

  // void _showStoreBottomSheet(BuildContext context) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true, // Allows the modal to take full screen if needed
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (BuildContext context) {
  //       return FractionallySizedBox(
  //         heightFactor: 1, // Full height of the screen
  //         child: LayoutBuilder(
  //           builder: (BuildContext context, BoxConstraints constraints) {
  //             // Get the actual width of the bottom sheet
  //             double bottomSheetWidth = constraints.maxWidth;
  //
  //             return StoreSelector(
  //               onSubmitSearch: _searchCorBySubmit,
  //               widthParent: bottomSheetWidth, // Pass the bottom sheet width to StoreSelector
  //             );
  //           },
  //         ),
  //       );
  //     },
  //   );
  // }

  void _showGovernoratesBottomSheet(BuildContext context) {
    final List<String> governorates = [
      'بغداد',
      'البصرة',
      'النجف',
      'كربلاء',
      'الموصل',
      'أربيل',
      'دهوك',
      'السليمانية',
      'ديالى',
      'واسط',
      'ميسان',
      'ذي قار',
      'القادسية',
      'بابل',
      'المثنى',
      'الأنبار',
      'صلاح الدين',
      'كركوك',
      'نينوى',
      'حلبجة'
    ];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.75,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'اختر المحافظة',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Divider(),
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: ListView.builder(
                      itemCount: governorates.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            governorates[index],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                          // trailing: Icon(Icons.arrow_forward_ios, color: Colors.blueAccent),
                          onTap: () {
                            // setState(() {
                            //   selectedGovernorate = governorates[index];
                            // });
                            FilterProvider filterProvider =
                                Provider.of<FilterProvider>(context,
                                    listen: false);
                            //final testobj = filterProvider.listDeclareBasicField.firstWhereOrNull((test)=>test.typeProperty==CoreMainModel.GovernorateFN());
                            final existingFilter = filterProvider.otherExpr
                                .firstWhereOrNull((test) =>
                                    test.nameF ==
                                    CoreMainModel.GovernorateFN());

// && existingFilter.valueF1 == governorates[index]
                            if (existingFilter != null) {
                              // Remove the filter if the same status is tapped again
                              filterProvider.removeByObject(existingFilter);
                            }

                            List<SearchDynModel>? textExpr = [];

                            SearchDynModel sdm = addToTextExpr(
                              nameF: CoreMainModel.GovernorateFN(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: governorates[index],
                              opr2: '',
                              valueF2: '',
                            );

                            textExpr.removeWhere((element) =>
                                element.nameF == CoreMainModel.GovernorateFN());
                            textExpr.add(sdm);

                            List<DeclareBasicField> listDeclareBasicField = [];
                            // listDeclareBasicField = filterProvider.listDeclareBasicField.toList();
                            listDeclareBasicField.add(new DeclareBasicField(
                                typeProperty: CoreMainModel.GovernorateFN(),
                                idProperty: governorates[index],
                                titleProperty:
                                    ' محافظة ' + '${governorates[index]}'));
                            filterProvider.setOtherExpr(
                                0, textExpr, listDeclareBasicField);

                            _searchCorBySubmit(context);

                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showActionBackOfficeBottomSheet(BuildContext context) {
    final List<String> statuses = ['general', 'accept', 'reject', 'pending'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.75,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'اختر حالة الإجراءات',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Divider(),
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: ListView.builder(
                      itemCount: statuses.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            statuses[index],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                          onTap: () {
                            FilterProvider filterProvider =
                                Provider.of<FilterProvider>(context,
                                    listen: false);

                            // Check if the ActionBackOffice filter already exists
                            final existingFilter = filterProvider.otherExpr
                                .firstWhereOrNull((test) =>
                                    test.nameF ==
                                    CoreMainModel.ActionBackOfficeFN());

                            if (existingFilter != null) {
                              // Remove the filter if the same status is tapped again
                              filterProvider.removeByObject(existingFilter);
                            }

                            if (statuses[index] != 'general') {
                              List<SearchDynModel> textExpr = [];
                              SearchDynModel newFilter = addToTextExpr(
                                nameF: CoreMainModel.ActionBackOfficeFN(),
                                typeF: 'string',
                                haveRange: false,
                                opr1: '=',
                                valueF1: statuses[index],
                                opr2: '',
                                valueF2: '',
                              );

                              // Remove the previous filter if exists
                              textExpr.removeWhere((element) =>
                                  element.nameF ==
                                  CoreMainModel.ActionBackOfficeFN());
                              textExpr.add(newFilter);
                              filterProvider.setOtherExpr(0, textExpr, []);
                            }
                            _searchCorBySubmit(context);

                            // Close the bottom sheet
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showStatusShowBottomSheet(BuildContext context) {
    final List<String> statuses = ['general', 'online', 'draft', 'expired'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.75,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'اختر حالة العرض',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Divider(),
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: ListView.builder(
                      itemCount: statuses.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            statuses[index],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                          onTap: () {
                            FilterProvider filterProvider =
                                Provider.of<FilterProvider>(context,
                                    listen: false);

                            // Check if the Status_Show filter already exists
                            final existingFilter = filterProvider.otherExpr
                                .firstWhereOrNull((test) =>
                                    test.nameF ==
                                    CoreMainModel.Status_ShowFN());

                            if (existingFilter != null) {
                              // Remove the filter if the same status is tapped again
                              filterProvider.removeByObject(existingFilter);
                            }

                            if (statuses[index] != 'general') {
                              List<SearchDynModel> textExpr = [];
                              SearchDynModel newFilter = addToTextExpr(
                                nameF: CoreMainModel.Status_ShowFN(),
                                typeF: 'string',
                                haveRange: false,
                                opr1: '=',
                                valueF1: statuses[index],
                                opr2: '',
                                valueF2: '',
                              );

                              // Remove the previous filter if exists
                              textExpr.removeWhere((element) =>
                                  element.nameF ==
                                  CoreMainModel.Status_ShowFN());
                              textExpr.add(newFilter);

                              filterProvider.setOtherExpr(0, textExpr, []);
                            }

                            // Submit the filter and refresh the search
                            _searchCorBySubmit(context);

                            // Close the bottom sheet
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
