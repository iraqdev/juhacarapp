import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

class SellContainer extends StatefulWidget {
  const SellContainer({super.key});

  @override
  State<SellContainer> createState() => _SellContainerState();
}

class _SellContainerState extends State<SellContainer> {
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel;
  late GeneralProvider_provider
      generalProvider; // = Provider.of<GeneralProvider_provider>(context, listen: false);
  String token = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    // storeModel                = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    GRefreshWidget_provider gRefreshWidget_providerProv =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    gRefreshWidget_providerProv.get_CartCatagurySellConainer(
        context, gSpecialLocalDataProvider.ListSettingCategoriesModel.toList());
  }

  List<Widget> BuildCategoryHaveCore(
      Map<String, List<CoreMainModel>> maplistCoreMain) {
    List<Widget> lWidgetTmp = [];

    // Convert map entries to a list and sort by the length of the list in descending order
    List<MapEntry<String, List<CoreMainModel>>> sortedEntries =
        maplistCoreMain.entries.toList()
          ..sort((a, b) => b.value.length.compareTo(a.value.length));

    // Iterate through the sorted entries
    for (var entry in sortedEntries) {
      String key = entry.key;
      List<CoreMainModel> listCoreMainTmp = entry.value;

      if (listCoreMainTmp.isNotEmpty) {
        SettingCategoriesModel elementCategories =
            gSpecialLocalDataProvider.ListSettingCategoriesModel.toList()
                .firstWhere(
          (test) => test.Categories.toString().trim() == key.toString(),
          orElse: () => SettingCategoriesModel.fromMap(
              SettingCategoriesModel.staticToJsonID()),
        );

        lWidgetTmp.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: SellCar(
              CategoriesTitle: elementCategories.CategoriesAr.toString(),
              lCoreMainModel: listCoreMainTmp,
              token: token,
              Categories: elementCategories.Categories.toString(),
              DepartmentId: elementCategories.DepartmentId.toString(),
            ),
          ),
        );
      }
    }

    return lWidgetTmp;
  }

  // List<Widget>   BuildCategoryHaveCore( Map<String,List<CoreMainModel>> maplistCoreMain){
  //
  //
  //   List<Widget> lWidgetTmp=[];
  //   maplistCoreMain.forEach((key, value) {
  //     // print('Key: $key');
  //     // value.forEach((coreMainModel) {
  //     //   // Process each CoreMainModel in the list
  //     //   print(coreMainModel);
  //     // });
  //     List<CoreMainModel>? listCoreMainTmp =[];
  //     listCoreMainTmp = maplistCoreMain[key];
  //     if(listCoreMainTmp != null && listCoreMainTmp.length>0){
  //       SettingCategoriesModel elementCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.toList().firstWhere((test)=>test.Categories.toString().trim()==key.toString(),orElse:()=> SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID()));
  //         lWidgetTmp.add(Padding(
  //         padding: const EdgeInsets.symmetric(vertical: 8.0),
  //         child: SellCar( CategoriesTitle: elementCategories.CategoriesAr.toString(), lCoreMainModel: listCoreMainTmp, token: token, Categories: elementCategories.Categories.toString(),DepartmentId:elementCategories.DepartmentId.toString()),
  //         ));
  //     }
  //
  //   });
  //
  //
  //   return lWidgetTmp;
  //
  // }
// List<Widget> lWidget = [];
  @override
  Widget build(BuildContext context) {
    return Consumer<GRefreshWidget_provider>(builder: (context, data, child) {
      return data.maplistCoreMain.keys.length == 0
          ? SizedBox.shrink()
          : Column(
              children: BuildCategoryHaveCore(data.maplistCoreMain),
            );
    });
  }
}

class SellCar extends StatelessWidget {
  final String Categories;
  final String CategoriesTitle;
  final List<CoreMainModel> lCoreMainModel;
  final String token;
  final String DepartmentId;
  const SellCar(
      {super.key,
      required this.CategoriesTitle,
      required this.lCoreMainModel,
      required this.token,
      required this.Categories,
      required this.DepartmentId});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 18, right: 18, top: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFFF7F7F7),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              goToViewModeStage(context, Categories, CategoriesTitle);
            },
            child: Container(
              margin: const EdgeInsets.only(left: 14, right: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "المزيد",
                    style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: ColorsConstant.appBlue,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    CategoriesTitle,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          Directionality(
              textDirection: TextDirection.rtl, // Set RTL direction here
              child: GridView.builder(
                padding: const EdgeInsets.only(top: 5),
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 123,
                  childAspectRatio: 1,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: lCoreMainModel.length,
                itemBuilder: (BuildContext ctx, int index) {
                  // 1. Safely get the media list (may be null)
                  final mediaList = lCoreMainModel[index].ListMedia ?? [];

                  // 2. Check if there's at least one Image media with a non-empty filename
                  final hasValidImage = mediaList.any((m) =>
                      m.ViewerType.toString() == 'Image' &&
                      m.MediaPath?.filename?.isNotEmpty == true);

                  // 3. If we found one, grab it
                  DecorationImage? decorationImage;
                  if (hasValidImage) {
                    final imageMedia = mediaList.firstWhere((m) =>
                        m.ViewerType.toString() == 'Image' &&
                        m.MediaPath!.filename!.isNotEmpty);
                    decorationImage = DecorationImage(
                      image: NetworkImage(
                        '$imageload${imageMedia.MediaPath!.filename}',
                        headers: {
                          'Content-Type': 'application/json; charset=UTF-8',
                          'x-auth-token': token,
                        },
                      ),
                      fit: BoxFit.cover,
                    );
                  }

                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => PostDetailsScreen(
                          CoreId: lCoreMainModel[index].id.toString(),
                        ),
                      ));
                    },
                    child: Container(
                      height: 123,
                      alignment: Alignment.bottomCenter,
                      decoration: BoxDecoration(
                        // Light grey placeholder if no valid image was found:
                        color: decorationImage == null
                            ? Colors.grey.shade300
                            : null,
                        image: decorationImage,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        lCoreMainModel[index].PriceVal != null &&
                                lCoreMainModel[index].PriceVal! > 0
                            ? (lCoreMainModel[index].ShowPrice == 'private'
                                ? 'السعر خاص'
                                : '${lCoreMainModel[index].PriceVal!.toInt()} ${lCoreMainModel[index].currencyType}')
                            : 'السعر خاص',
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              )

              // GridView.builder(
              //   padding: const EdgeInsets.only(top: 5),
              //   physics: const NeverScrollableScrollPhysics(),
              //   shrinkWrap: true,
              //   gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              //     maxCrossAxisExtent: 123,
              //     childAspectRatio: 1,
              //     crossAxisSpacing: 10,
              //     mainAxisSpacing: 10,
              //   ),
              //   itemCount: lCoreMainModel.length,
              //   itemBuilder: (BuildContext ctx, int index) {
              //     // 1. Safely get the media list (may be null)
              //     final mediaList = lCoreMainModel[index].ListMedia ?? [];
              //
              //     // 2. Try to find the first image; return null if none match
              //     final imageMedia = mediaList.firstWhere(
              //           (e) => e.ViewerType.toString() == 'Image',
              //       orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID()),
              //     );
              //
              //     // 3. Build a DecorationImage only if we found a valid image path
              //     DecorationImage? decorationImage;
              //     if (imageMedia != null && imageMedia.MediaPath?.filename != null) {
              //       decorationImage = DecorationImage(
              //         image: NetworkImage(
              //           '$imageload${imageMedia.MediaPath!.filename}',
              //           headers: {
              //             'Content-Type': 'application/json; charset=UTF-8',
              //             'x-auth-token': token,
              //           },
              //         ),
              //         fit: BoxFit.cover,
              //       );
              //     }
              //
              //     return GestureDetector(
              //       onTap: () {
              //         Navigator.of(context).push(MaterialPageRoute(
              //           builder: (_) => PostDetailsScreen(
              //             CoreId: lCoreMainModel[index].id.toString(),
              //           ),
              //         ));
              //       },
              //       child: Container(
              //         height: 123,
              //         alignment: Alignment.bottomCenter,
              //         decoration: BoxDecoration(
              //           // Use a light grey placeholder color if no image was found
              //           color: decorationImage == null ? Colors.grey.shade300 : null,
              //           image: decorationImage,
              //           borderRadius: BorderRadius.circular(15),
              //         ),
              //         child: Text(
              //           lCoreMainModel[index].PriceVal != null && lCoreMainModel[index].PriceVal! > 0
              //               ? (lCoreMainModel[index].ShowPrice == 'private'
              //               ? 'السعر خاص'
              //               : '${lCoreMainModel[index].PriceVal!.toInt()} ${lCoreMainModel[index].currencyType}')
              //               : 'السعر خاص',
              //           textDirection: TextDirection.rtl,
              //           style: const TextStyle(color: Colors.white),
              //         ),
              //       ),
              //     );
              //   },
              // )

              // GridView.builder(
              //     padding: const EdgeInsets.only(top: 5),
              //     physics: const NeverScrollableScrollPhysics(),
              //     shrinkWrap: true,
              //     gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              //         maxCrossAxisExtent: 123,
              //         childAspectRatio: 1,
              //         crossAxisSpacing: 10,
              //         mainAxisSpacing: 10),
              //     itemCount: lCoreMainModel.length,
              //     itemBuilder: (BuildContext ctx, index) {
              //       final mediaList = lCoreMainModel[index].ListMedia ?? [];
              //       DecorationImage? decorationImage;
              //
              //       return GestureDetector(
              //         onTap: (){
              //           Navigator.of(context).push(MaterialPageRoute(
              //             builder: (context) => PostDetailsScreen(CoreId: lCoreMainModel[index].id.toString(),),
              //           ));
              //         },
              //         child: Container(
              //           height: 123,
              //           alignment: Alignment.bottomCenter,
              //           decoration: BoxDecoration(
              //               color: Colors.grey,
              //               image:   DecorationImage(
              //                   image:  NetworkImage(
              //               '$imageload${lCoreMainModel[index].ListMedia!.firstWhere((Felement) => Felement.ViewerType.toString() == 'Image').MediaPath!.filename.toString()}', // Ensure 'url' or relevant property is used correctly here.
              //                       headers: {
              //                       'Content-Type': 'application/json; charset=UTF-8',
              //                       'x-auth-token': token,
              //                       },
              //                       ),
              //                   fit: BoxFit.cover),
              //               borderRadius: BorderRadius.circular(15)),
              //           child:   Text(
              //             lCoreMainModel[index].PriceVal != null && lCoreMainModel[index].PriceVal!>0?
              //             lCoreMainModel[index].ShowPrice.toString() == 'private' ? 'السعر خاص' : '${lCoreMainModel[index].PriceVal != null ?lCoreMainModel[index].PriceVal!>0? lCoreMainModel[index].PriceVal!.toInt().toString():'':''}'+' '+'${lCoreMainModel[index].currencyType.toString()}'
              //                 :
              //             'السعر خاص',
              //             textDirection: TextDirection.rtl,
              //             style: TextStyle(color: Colors.white),
              //           ),
              //         ),
              //       );
              //     }),
              )
        ],
      ),
    );
  }

  goToViewModeStage(
      BuildContext context, String Categories, String CategoriesTitle) {
    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    List<SearchDynModel>? textExpr = [];

    final gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    String departmentAr = '';
    String department = '';
    gSpecialLocalDataProvider.ListSettingDepartmentModel.forEach(
        (elementDepartment) {
      if (elementDepartment.Department.toString() == DepartmentId.toString()) {
        // print('found it');
        departmentAr = elementDepartment.DepartmentAr.toString();
        department = elementDepartment.Department.toString();
        SearchDynModel sdm = addToTextExpr(
          nameF: CoreMainModel.DepartmentIdFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: elementDepartment.Department.toString(),
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere(
            (element) => element.nameF == CoreMainModel.DepartmentIdFN());
        textExpr.add(sdm);
      }
    });
    SearchDynModel sdm2 = addToTextExpr(
      nameF: CoreMainModel.CategoryIdFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: Categories.toString(),
      opr2: '',
      valueF2: '',
    );

    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.CategoryIdFN());
    textExpr.add(sdm2);

    SearchDynModel sdm3 = addToTextExpr(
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
    textExpr.add(sdm3);
    SearchDynModel sdm4 = addToTextExpr(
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
    textExpr.add(sdm4);
    //String typeProperty,String IDp,String Titlep
    List<DeclareBasicField> listDeclareBasicField = [];
    listDeclareBasicField.add(new DeclareBasicField(
        typeProperty: CoreMainModel.DepartmentIdFN(),
        idProperty: department,
        titleProperty: departmentAr,
        Lock: false,
        indexProperty: 0));
    listDeclareBasicField.add(new DeclareBasicField(
        typeProperty: CoreMainModel.CategoryIdFN(),
        idProperty: Categories,
        titleProperty: CategoriesTitle));
    List<SettingCategoriesModel> listCategoriesAvailable =
        []; // gSpecialLocalDataProvider.ListSettingCategoriesModel.where((test)=>test.DepartmentId.toString()==department.toString()).toList();
    filterProvider.setListCategoriesAvailable(listCategoriesAvailable);
    filterProvider.setOtherExpr(1, textExpr, listDeclareBasicField);

    Navigator.of(context).pushNamed('/viewmode');
  }
}
