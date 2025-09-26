import 'package:flutter/material.dart';
import 'package:juhacar/model/generateMOd/AnyFilterModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:provider/provider.dart';

class words_filterselector extends StatelessWidget {
  final String pageKey; // Add the pageKey as a final variable

  const words_filterselector({Key? key, required this.pageKey})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<FilterProvider>(
      builder: (context, filterProvider, child) {
        List<SearchDynModel> otherExprFitFilter = [];
        otherExprFitFilter = filterProvider.otherExpr
            .where((test) =>
                test.nameF != CoreMainModel.Status_ShowFN() &&
                test.nameF != CoreMainModel.ActionBackOfficeFN())
            .toList();
        print('listAnyListModelSelected');
        print(filterProvider.listAnyListModelSelected.length);
        List<dynamic> combinedList = [
          ...otherExprFitFilter, //filterProvider.otherExpr.where((test)=>test.nameF !=  CoreMainModel.Status_ShowFN() && test.nameF !=  CoreMainModel.ActionBackOfficeFN()).toList(),
          ...filterProvider.listAnyListModelSelected,
          ...filterProvider.words,
        ];

        return SliverToBoxAdapter(
            child: filterProvider.words.isEmpty &&
                    otherExprFitFilter.isEmpty &&
                    filterProvider.listAnyListModelSelected.isEmpty
                ? SizedBox.shrink()
                : Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                              // width: MediaQuery.of(context).size.width -10,
                              height: 36,
                              child: ListView.builder(
                                // padding: const EdgeInsets.only(right: 10),
                                reverse: true,
                                itemCount: combinedList.length,
                                scrollDirection: Axis.horizontal,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  String textTitle =
                                      ''; // filterProvider.words[index];
                                  bool lock = false;
                                  double widthplus = 60;
                                  var item = combinedList[index];

                                  if (item is String) {
                                    textTitle = item;
                                  } else if (item is SearchDynModel) {
                                    // if(item.nameF.toString()=='')
                                    //   {
                                    //
                                    //   }
                                    textTitle = filterProvider
                                            .listDeclareBasicField
                                            .firstWhere(
                                                (test) =>
                                                    test.idProperty
                                                        .toString() ==
                                                    item.valueF1.toString(),
                                                orElse: () => DeclareBasicField(
                                                    idProperty: '001',
                                                    titleProperty: 'Title 1',
                                                    typeProperty:
                                                        'typeProperty'))
                                            .titleProperty ??
                                        '';
                                    lock = filterProvider.listDeclareBasicField
                                            .firstWhere(
                                                (test) =>
                                                    test.idProperty
                                                        .toString() ==
                                                    item.valueF1.toString(),
                                                orElse: () => DeclareBasicField(
                                                    idProperty: '001',
                                                    titleProperty: 'Title 1',
                                                    typeProperty:
                                                        'typeProperty'))
                                            .Lock ??
                                        false;
                                    if (lock == true) {
                                      widthplus = 0;
                                    }
                                  } else if (item is AnyFilterModel) {
                                    textTitle = item.ValueTitle ?? '';
                                  } else {
                                    textTitle = 'Unknown';
                                  }
                                  // double calculatedWidth = (textTitle.length * 10.0) + 50;
                                  return Container(
                                    margin: const EdgeInsets.only(left: 10),
                                    alignment: Alignment.center,
                                    // width: calculatedWidth,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        lock == true
                                            ? SizedBox.shrink()
                                            : GestureDetector(
                                                onTap: () {
                                                  // filterProvider.removeSelectedFromList(filterProvider.words[index].idaVAlaue.toString());
                                                  // filterProvider.removeItemWordList(index);
                                                  // _searchCorBySubmit(context);
                                                  if (item is SearchDynModel) {
                                                    print('nameF');
                                                    print(
                                                        item.nameF.toString());
                                                    if (item.nameF.toString() ==
                                                        CoreMainModel
                                                                .DepartmentIdFN()
                                                            .toString()) {
                                                      //=   filterProvider.listDeclareBasicField.where((test)=>test.typeProperty.toString()==CoreMainModel.CategoryIdFN().toString()).toList();
                                                      //test.nameF !=  CoreMainModel.Status_ShowFN() && test.nameF !=  CoreMainModel.ActionBackOfficeFN() &&
                                                      List<SearchDynModel>
                                                          removeAllOtherITem =
                                                          otherExprFitFilter
                                                              .where((test) =>
                                                                  test.nameF
                                                                      .toString() !=
                                                                  item.nameF
                                                                      .toString())
                                                              .toList();
                                                      removeAllOtherITem
                                                          .forEach((action) {
                                                        filterProvider
                                                            .removeByObject(
                                                                action);
                                                      });

                                                      filterProvider
                                                          .setListCategoriesAvailable(
                                                              []);
                                                    }
                                                    if (item.nameF.toString() ==
                                                        CoreMainModel
                                                                .CategoryIdFN()
                                                            .toString()) {
                                                      String DepartmentId = filterProvider
                                                          .listDeclareBasicField
                                                          .firstWhere((test) =>
                                                              test.typeProperty
                                                                  .toString() ==
                                                              CoreMainModel
                                                                      .DepartmentIdFN()
                                                                  .toString())
                                                          .idProperty
                                                          .toString();
                                                      // String DepartmentId = filterProvider.listDeclareBasicField.firstWhere((test)=>test.Lock==true).idProperty.toString();
                                                      final gSpecialLocalDataProvider =
                                                          Provider.of<
                                                                  GSpecialLocalDataProvider>(
                                                              context,
                                                              listen: false);
                                                      List<SettingCategoriesModel>
                                                          listCategoriesAvailable =
                                                          gSpecialLocalDataProvider
                                                                  .ListSettingCategoriesModel
                                                              .where((test) =>
                                                                  test.DepartmentId
                                                                      .toString() ==
                                                                  DepartmentId).toList();
                                                      filterProvider
                                                          .setListCategoriesAvailable(
                                                              listCategoriesAvailable);
                                                    }
                                                  }

                                                  filterProvider
                                                      .removeByObject(item);
                                                  _searchCorBySubmit(
                                                      context); // Uncomment this if needed
                                                },
                                                child: SizedBox(
                                                  width: 50,
                                                  child: Center(
                                                    child: Icon(
                                                      Icons.clear,
                                                      size: 20,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                        // SizedBox(width: 5),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Text(
                                            textTitle, //filterProvider.words[index].toString(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            softWrap: false,
                                            textDirection: TextDirection.rtl,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )),
                        )
                        // ,
                        // Expanded(
                        //   child:        GestureDetector(
                        //     onTap: (){
                        //       filterProvider.removeAllFilterAndSearch();
                        //       _searchCorBySubmit(context);
                        //     },
                        //     child: Text(
                        //       "حذف",
                        //       style: TextStyle(
                        //           color: ColorsConstant.appRed, fontSize: 18),
                        //
                        //     ),
                        //   ),),
                      ],
                    ),
                  ));
      },
    );

    // (true)?
    // Container(
    //   margin: const EdgeInsets.only(top: 10,right: 10),
    //   child: Row(
    //     children: [
    //       SizedBox(
    //
    //           width: MediaQuery.of(context).size.width - 50,
    //           height: 36,
    //           child: ListView.builder(
    //             padding: const EdgeInsets.only(right: 10),
    //             reverse: true,
    //             itemCount: 1,
    //             scrollDirection: Axis.horizontal,
    //             shrinkWrap: true,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 margin: const EdgeInsets.only(left: 10),
    //                 alignment: Alignment.center,
    //                 width: 120,
    //                 height: 36,
    //                 decoration: BoxDecoration(
    //                     color: ColorsConstant.blue,
    //
    //                     borderRadius: BorderRadius.circular(10)),
    //                 child: Row(
    //                   mainAxisAlignment: MainAxisAlignment.center,
    //                   crossAxisAlignment: CrossAxisAlignment.center,
    //                   children: const [
    //                     Icon(Icons.clear,size: 20,color: Colors.white,),
    //                     SizedBox(width: 5,),
    //                     Text(
    //                       "سيارات للبيع",
    //                       style: TextStyle(
    //                           color: Colors.white, fontSize: 16),
    //                     ),
    //
    //                   ],
    //                 ),
    //               );
    //             },
    //           )),
    //       Expanded(
    //         child:        Text(
    //           "حذف",
    //           style: TextStyle(
    //               color: ColorsConstant.appRed, fontSize: 18),
    //
    //         ),),
    //     ],
    //   ),
    // ):const SizedBox();
// Container(
    //   height: 50,
    //   color: Colors.grey[200],
    //   child: Column(
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     children: [
    //       Padding(
    //         padding: const EdgeInsets.symmetric(horizontal: 8.0),
    //         child: Container(
    //           decoration: BoxDecoration(
    //             border: Border(
    //               top: BorderSide(
    //                 color: Colors.black87, // Color of the top border
    //                 width: 0.5, // Width of the top border
    //               ),
    //             ),
    //           ),//
    //           height: 50.0, // Fixed height f/ Fixed height for the ListView
    //           child: Directionality(
    //             textDirection: TextDirection.rtl,
    //             child: ListView.builder(
    //               scrollDirection: Axis.horizontal,
    //               itemCount: filterProvider.listAnyListModelSelected.length,
    //               itemBuilder: (context, index) {
    //                 final word = filterProvider.listAnyListModelSelected[index];
    //                 return Padding(
    //                   padding: const EdgeInsets.only(right: 8.0),
    //                   child: Chip(
    //                     label: Text(word.ValueTitle.toString()),
    //                     onDeleted: () {
    //
    //                         filterProvider.removeSelectedFromList(word.idaVAlaue.toString());
    //
    //                       _searchCorBySubmit(context);
    //                     },
    //                   ),
    //                 );
    //               },
    //             ),
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // ),
  }

  void _searchCorBySubmit(BuildContext context) async {
    print('from appbar filtter');
    final gCoreMainProvider =
        Provider.of<GCoreMainProvider>(context, listen: false);
    gCoreMainProvider.clearList(pageKey);

    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    await Future.microtask(() => gCoreMainProvider.getData(
        context,
        pageKey,
        'core',
        false,
        filterProvider.StoreID.toString(),
        filterProvider.otherExpr,
        filterProvider.words,
        filterProvider.listAnyListModelSelected,
        filterProvider.sortDir));
  }
}
