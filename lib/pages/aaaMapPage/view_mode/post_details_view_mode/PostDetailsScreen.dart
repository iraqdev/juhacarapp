import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/widgets/add_ads_widget.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/widgets/ads_owner_widget.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import 'widgets/image_slider_widegetReviewer.dart';
import 'widgets/list_data_info_widget.dart';
import 'widgets/top_data_info_widget.dart';

class PostDetailsScreen extends StatefulWidget {
  final String CoreId;
  // final String previousRoute;

  const PostDetailsScreen({Key? key, required this.CoreId}) : super(key: key);

  @override
  State<PostDetailsScreen> createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {
  late CoreMainModel coreMainModelFormData;
  bool inInitalLoad = true;

  List<SettingDepartmentModel> ListDepartment = [];
  List<SettingCategoriesModel> ListCategories = [];

  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel =
      StoresModel.fromMap(StoresModel.staticToJsonID());
  late SettingSchemaModel
      settingSchemaModel; // = SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());
  List<Widget> ListFieldWidget = [];

  Map<String, List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =
      {};
  List<SettingSchemaDetailsModel> listSettingSchemaDetailsModel = [];
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelJustSelected =
      [];
  late GCoreMainProvider gCoreMainProvider;

  String token = '';
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    //coreMainModelFormData.ListAttributes[0]
    // mapListAValuePropertyForAll   = gSpecialLocalDataProvider.mapListAValuePropertyForAll;
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);

    getDataOfCore();
  }

  Future<void> getDataOfCore() async {
    // Ensure that the widget is still mounted before proceeding
    if (!mounted) return;

    print('getDataOfCore 1');

    // Fetch data asynchronously
    await Future.microtask(() =>
        gCoreMainProvider.getSingleCoreById(context, widget.CoreId.toString()));

    if (!mounted)
      return; // Check again after the async operation to ensure the widget is still mounted

    print('getDataOfCore 2');

    // Proceed only if the widget is still mounted
    if (gCoreMainProvider.coreMainModel.id != null &&
        gCoreMainProvider.coreMainModel.id!.isNotEmpty) {
      coreMainModelFormData = gCoreMainProvider.coreMainModel;

      print('${coreMainModelFormData.id} 3');

      generalProvider =
          Provider.of<GeneralProvider_provider>(context, listen: false);
      gSpecialLocalDataProvider =
          Provider.of<GSpecialLocalDataProvider>(context, listen: false);
      globalKeyStatusForm_Provider =
          Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);

      settingSchemaModel =
          gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
        (element) => (element.CategurayId ==
                coreMainModelFormData.CategoryId.toString() &&
            element.OperationId == 'supply' &&
            element.SchemaStatus == 'Ready'),
        orElse: () =>
            SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()),
      );

      if (settingSchemaModel.id.toString().isEmpty) {
        settingSchemaModel =
            gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
          (element) => (element.DepartmentId ==
                  coreMainModelFormData.DepartmentId.toString() &&
              element.SchemaStatus == 'Ready'),
          orElse: () =>
              SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()),
        );
      }

      lATitlePropertyForAllAppModel =
          gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
      lAValuePropertyForAllAppModel =
          gSpecialLocalDataProvider.LAValuePropertyForAllAppModel.toList();
      inInitalLoad = false;

      // Build the attributes list
      buildListAttributes();

      setState(() {}); // Call setState only if the widget is still mounted
    } else {
      if (!(myUsersApp_Provider.userApp.role.toString() == 'developer' ||
          myUsersApp_Provider.userApp.role.toString() == 'FullAdmin')) {
        if (mounted) {
          Navigator.of(context).pop();
        }
      }
    }
  }

  // Future<void> getDataOfCore() async {
  //   print('getDataOfCore 1');
  //
  //   await Future.microtask(() => gCoreMainProvider.getSingleCoreById(context, widget.CoreId.toString()));
  //   print('getDataOfCore 2');
  //   if (gCoreMainProvider.coreMainModel.id != null &&
  //       gCoreMainProvider.coreMainModel.id!.isNotEmpty) {
  //     coreMainModelFormData = gCoreMainProvider.coreMainModel;
  //
  //     print('${coreMainModelFormData.id} 3');
  //
  //     generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
  //     gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
  //     globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
  //     //ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
  //
  //     //SettingDepartmentModel settingDepartmentModel =storeModel.ListDepartmentActive![0];// SettingDepartmentModel.fromMap();
  //     //ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
  //
  //     // coreMainModelFormData         = generalProvider.coreMainModel;
  //     settingSchemaModel = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere( (element) => (element.CategurayId == coreMainModelFormData.CategoryId.toString() && element.OperationId == 'supply' && element.SchemaStatus == 'Ready'),orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
  //     if(settingSchemaModel.id.toString().isEmpty){
  //       settingSchemaModel            = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere((element) => (element.DepartmentId == coreMainModelFormData.DepartmentId.toString()   && element.SchemaStatus=='Ready'),  orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
  //     }
  //     /*
  //      bool showAction=false;
  //   String role = myUsersApp_Provider.userApp.role.toString();
  //   String idOwnerUser = role=='store'? myUsersApp_Provider.userApp.StoreID.toString():myUsersApp_Provider.userApp.id.toString();
  //   String idOwnerCore = role=='store'?coreMainModel.StoreId.toString():coreMainModel.UserId.toString();
  //   if(idOwnerCore==idOwnerUser){
  //     showAction=true;
  //   }
  //      */
  //     lATitlePropertyForAllAppModel =
  //         gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
  //     lAValuePropertyForAllAppModel =
  //         gSpecialLocalDataProvider.LAValuePropertyForAllAppModel.toList();
  //     inInitalLoad = false;
  //     buildListAttributes();
  //     // incrementViews(gCoreMainProvider.coreMainModel.id.toString());
  //
  //   }
  //   else {
  //     if(!(myUsersApp_Provider.userApp.role.toString()=='developer' || myUsersApp_Provider.userApp.role.toString()=='FullAdmin'))
  //     Navigator.of(context).pop();
  //   }
  // }

  buildListAttributes() {
    coreMainModelFormData.ListAttributes!.forEach((elementCoreAttributes) {
      elementCoreAttributes.AValueString = lAValuePropertyForAllAppModel
          .firstWhere(
              (elementAValue) =>
                  elementAValue.id.toString() == elementCoreAttributes.AValueId,
              orElse: () => AValuePropertyForAllAppModel.fromMap(
                  AValuePropertyForAllAppModel.staticToJsonID()))
          .getTransEnAr('AValueDescpAr', 'ar')
          .toString(); //
    });
    setState(() {});
  }

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      // Get the parent size from constraints
      double parentHeight = constraints.maxHeight;
      double parentWidth = constraints.maxWidth;

      return Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        body: inInitalLoad == true
            ? Center(
                child: Container(
                  height: parentHeight, //MediaQuery.of(context).size.height,
                  width: parentWidth, //MediaQuery.of(context).size.width,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Image Section (30% of screen height)
                        Container(
                          height: MediaQuery.of(context).size.height * 0.25,
                          color: Colors.transparent,
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              color: Colors.white,
                              margin: EdgeInsets.symmetric(
                                  vertical: 8.0, horizontal: 16.0),
                            ),
                          ),
                        ),
                        // Details Section (50% of screen height)
                        Container(
                          height: MediaQuery.of(context).size.height * 0.50,
                          color: Colors.transparent,
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Column(
                              children: [
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.08,
                                  color: Colors.white,
                                  margin: EdgeInsets.symmetric(
                                      vertical: 4.0, horizontal: 16.0),
                                ),
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.28,
                                  color: Colors.white,
                                  margin: EdgeInsets.symmetric(
                                      vertical: 4.0, horizontal: 16.0),
                                ),
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.08,
                                  color: Colors.white,
                                  margin: EdgeInsets.symmetric(
                                      vertical: 4.0, horizontal: 16.0),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Footer Section (20% of screen height)
                        Container(
                          height: MediaQuery.of(context).size.height * 0.25,
                          color: Colors.transparent,
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Column(
                              children: [
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.10,
                                  color: Colors.white,
                                  margin: EdgeInsets.symmetric(
                                      vertical: 4.0, horizontal: 16.0),
                                ),
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.10,
                                  color: Colors.white,
                                  margin: EdgeInsets.symmetric(
                                      vertical: 4.0, horizontal: 16.0),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    ImagesSliderReviewer(
                      coreMainModelFormData: coreMainModelFormData,
                    ),
                    TopDataInfo(
                      coreMainModel: coreMainModelFormData,
                      parentWidth: parentWidth,
                    ),
                    ListDataInfo(
                        coreMainModel: coreMainModelFormData,
                        lATitlePropertyForAllAppModel:
                            lATitlePropertyForAllAppModel,
                        lAValuePropertyForAllAppModel:
                            lAValuePropertyForAllAppModel,
                        settingSchemaModel: settingSchemaModel),

                    //ShearNow(),

                    SizedBox(
                      height: 20,
                    ),
                    // Divider(
                    //   endIndent: 125,
                    //   indent: 125,
                    // ),

                    AdsOwner(
                      parentHeight: parentHeight,
                      parentWidth: parentWidth,
                      coreMainModel: coreMainModelFormData,
                    ),
                    if (!(myUsersApp_Provider.userApp.role.toString() ==
                            'developer' ||
                        myUsersApp_Provider.userApp.role.toString() ==
                            'FullAdmin'))
                      AddAds(
                        coreMainModel: coreMainModelFormData,
                      ),

                    //back office decision
                    if (checkOwner.checkOwnerByIDForCore(
                        myUsersApp_Provider.userApp, coreMainModelFormData))
                      // Consumer<GRefreshWidget_provider>(
                      //    builder: (context, dataB, child)
                      //    {
                      //       return
                      //
                      //     }
                      //   ),
                      // Padding(
                      //   padding: const EdgeInsets.all(8.0),
                      //   child: Container(
                      //     height: 50,
                      //     width: MediaQuery.of(context).size.width,
                      //     color: coreMainModelFormData.ActionBackOffice
                      //                 .toString() ==
                      //             'accept'
                      //         ? Colors.green
                      //         : coreMainModelFormData.ActionBackOffice
                      //                     .toString() ==
                      //                 'pending'
                      //             ? Colors.amber
                      //             : Colors.redAccent,
                      //     child: Row(
                      //       children: [
                      //         Padding(
                      //           padding:
                      //               const EdgeInsets.symmetric(horizontal: 8.0),
                      //           child: Text(coreMainModelFormData
                      //                   .ActionBackOffice.toString()
                      //               .toUpperCase()),
                      //         ),
                      //         Text(' : '),
                      //         Text(coreMainModelFormData.ActionBOMessage
                      //             .toString()),
                      //       ],
                      //     ),
                      //   ),
                      // ),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 16),
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.blue,
                                  width:
                                      1.2), // Optional: Adds a border color and width
                              borderRadius: BorderRadius.circular(
                                  12), // Rounded corners with a radius of 12
                              color: coreMainModelFormData.ActionBackOffice
                                          .toString() ==
                                      'accept'
                                  ? Colors.green
                                  : coreMainModelFormData.ActionBackOffice
                                              .toString() ==
                                          'pending'
                                      ? Colors.amber
                                      : Colors.redAccent,
                            ),
                            width: MediaQuery.of(context).size.width,
                            // color: coreMainModelFormData.ActionBackOffice.toString()=='accept'? Colors.green : coreMainModelFormData.ActionBackOffice.toString()=='pending'?Colors.amber:Colors.redAccent,
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(statusofBackOffice(
                                      coreMainModelFormData.ActionBackOffice
                                              .toString()
                                          .toLowerCase())),
                                ),
                                Text(' : '),
                                Text(coreMainModelFormData.ActionBackOffice
                                            .toString() ==
                                        'pending'
                                    ? 'بانتظار موافقة ادارة التطبيق'
                                    : coreMainModelFormData.ActionBOMessage
                                        .toString()),
                              ],
                            ),
                          ),
                        ),
                      ),
                    // ObjectSizeCalculator(exampleObject: coreMainModelFormData,),
                    const SizedBox(
                      height: 100,
                    ),
                  ],
                ),
              ),
      );
    });
  }

  String statusofBackOffice(String stringOfStatus) {
    String strRet = '';
    switch (stringOfStatus) {
      case 'accept':
        strRet = 'موافقة';
        break;
      case 'reject':
        strRet = 'رفض';
        break;
      case 'pending':
        strRet = 'انتظار';
        break;
      default:
        strRet = 'غير محدد';
    }
    return strRet;
  }
}
