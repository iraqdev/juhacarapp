import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

class CategoriesSelectorWithSort extends StatelessWidget {
  final String pageKey; // Add the pageKey as a final variable

  const CategoriesSelectorWithSort(
      {Key? key, required this.listDepartment, required this.pageKey})
      : super(key: key);

  final List<SettingDepartmentModel> listDepartment;
  @override
  Widget build(BuildContext context) {
    return Consumer<FilterProvider>(builder: (context, filterProvider, child) {
      return Row(
        children: [
          Expanded(
            child: SizedBox(
                height: 38,
                child:
                    // filterProvider.
                    filterProvider.otherExpr
                                .where((test) =>
                                    test.nameF ==
                                    CoreMainModel.DepartmentIdFN())
                                .length ==
                            0
                        ? ListView.builder(
                            padding: const EdgeInsets.only(right: 5),
                            reverse: true,
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: listDepartment.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  final gSpecialLocalDataProvider =
                                      Provider.of<GSpecialLocalDataProvider>(
                                          context,
                                          listen: false);

                                  FilterProvider filterProvider =
                                      Provider.of<FilterProvider>(context,
                                          listen: false);
                                  List<SearchDynModel>? textExpr = [];
                                  SearchDynModel sdm = addToTextExpr(
                                    nameF: CoreMainModel.DepartmentIdFN(),
                                    typeF: 'string',
                                    haveRange: false,
                                    opr1: '=',
                                    valueF1: listDepartment[index]
                                        .Department
                                        .toString(),
                                    opr2: '',
                                    valueF2: '',
                                  );

                                  textExpr.removeWhere((element) =>
                                      element.nameF ==
                                      CoreMainModel.DepartmentIdFN());
                                  textExpr.add(sdm);
                                  SearchDynModel sdm3 = addToTextExpr(
                                    nameF: CoreMainModel.Status_ShowFN(),
                                    typeF: 'string',
                                    haveRange: false,
                                    opr1: '=',
                                    valueF1: 'online',
                                    opr2: '',
                                    valueF2: '',
                                  );
                                  textExpr.removeWhere((element) =>
                                      element.nameF ==
                                      CoreMainModel.Status_ShowFN());
                                  textExpr.add(sdm3);
                                  List<DeclareBasicField>
                                      listDeclareBasicField = [];
                                  listDeclareBasicField.add(
                                      new DeclareBasicField(
                                          typeProperty:
                                              CoreMainModel.DepartmentIdFN(),
                                          idProperty: listDepartment[index]
                                              .Department
                                              .toString(),
                                          titleProperty: listDepartment[index]
                                              .DepartmentAr
                                              .toString(),
                                          Lock: false,
                                          indexProperty: 0));
                                  List<SettingCategoriesModel>
                                      listCategoriesAvailable =
                                      gSpecialLocalDataProvider
                                              .ListSettingCategoriesModel
                                          .where((test) =>
                                              test.DepartmentId.toString() ==
                                              listDepartment[index]
                                                  .Department
                                                  .toString()).toList();
                                  filterProvider.setListCategoriesAvailable(
                                      listCategoriesAvailable);
                                  filterProvider.setOtherExpr(
                                      1, textExpr, listDeclareBasicField);

                                  _searchCorBySubmit(context);
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(left: 10),
                                  alignment: Alignment.center,
                                  // width: listDepartment[index].DepartmentAr.toString().length*8,
                                  height: 36,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: ColorsConstant.graniteGray2,
                                          width: 1),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: Text(
                                          listDepartment[index]
                                              .DepartmentAr
                                              .toString(),
                                          style: TextStyle(
                                              color: ColorsConstant.myBlack2,
                                              fontSize: 14),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.only(right: 5),
                            reverse: true,
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount:
                                filterProvider.listCategoriesAvailable.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  FilterProvider filterProvider =
                                      Provider.of<FilterProvider>(context,
                                          listen: false);

                                  List<SearchDynModel>? textExpr = [];
                                  SearchDynModel sdm = addToTextExpr(
                                    nameF: CoreMainModel.CategoryIdFN(),
                                    typeF: 'string',
                                    haveRange: false,
                                    opr1: '=',
                                    valueF1: filterProvider
                                        .listCategoriesAvailable[index]
                                        .Categories
                                        .toString(),
                                    opr2: '',
                                    valueF2: '',
                                  );

                                  textExpr.removeWhere((element) =>
                                      element.nameF ==
                                      CoreMainModel.CategoryIdFN());
                                  textExpr.add(sdm);
                                  List<DeclareBasicField>
                                      listDeclareBasicField = [];
                                  listDeclareBasicField.add(
                                      new DeclareBasicField(
                                          typeProperty:
                                              CoreMainModel.CategoryIdFN(),
                                          idProperty: filterProvider
                                              .listCategoriesAvailable[index]
                                              .Categories
                                              .toString(),
                                          titleProperty: filterProvider
                                              .listCategoriesAvailable[index]
                                              .CategoriesAr
                                              .toString()));
                                  filterProvider.setOtherExpr(
                                      0, textExpr, listDeclareBasicField);
                                  filterProvider.setListCategoriesAvailable([]);
                                  _searchCorBySubmit(context);
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(left: 10),
                                  alignment: Alignment.center,
                                  // width: filterProvider.listCategoriesAvailable[index].CategoriesAr.toString().length*8,
                                  height: 36,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: ColorsConstant.graniteGray2,
                                          width: 1),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: Text(
                                          filterProvider
                                              .listCategoriesAvailable[index]
                                              .CategoriesAr
                                              .toString(),
                                          style: TextStyle(
                                              color: ColorsConstant.myBlack2,
                                              fontSize: 14),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )),
          ),
          SizedBox(
              width: 120,
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 5, right: 10),
                    height: 35,
                    width: 0.5,
                    color: Colors.grey,
                  ),
                  //اعادة ترتيب
                  GestureDetector(
                    onTap: () {
                      filterProvider.setSortDir();
                      _searchCorBySubmit(context);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 92,
                      height: 36,
                      decoration: BoxDecoration(
                          color: ColorsConstant.blueAccent,
                          border:
                              Border.all(color: ColorsConstant.blue, width: 1),
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "الترتيب",
                            style: TextStyle(
                                color: ColorsConstant.blue, fontSize: 12),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Icon(
                            filterProvider.sortDir == 'DESC'
                                ? CupertinoIcons.arrow_down
                                : CupertinoIcons
                                    .arrow_up, //CupertinoIcons.arrow_up_arrow_down,
                            color: ColorsConstant.blue,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  //اعادة عرض بقياسات مختلفة
                  // GestureDetector(
                  //   onTap: (){
                  //     //_showFilterDialog(context);
                  //   },
                  //   child: Padding(
                  //     padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  //     child: Container(
                  //       width: 42,
                  //       height: 42,
                  //       padding: const EdgeInsets.all(6),
                  //       decoration: BoxDecoration(
                  //           borderRadius: BorderRadius.circular(10),
                  //           border: Border.all(color: ColorsConstant.graniteGray2,width: 1)
                  //       ),
                  //       child:  SvgPicture.asset(ImageLinksConstant.gridviewIcon,
                  //         fit: BoxFit.fitHeight,height: 32,width: 32,),
                  //
                  //     ),
                  //   ),
                  // ),
                ],
              )),
        ],
      );
    });
  }

  void _searchCorBySubmit(BuildContext context) async {
    print('from appbar filtter');
    final gCoreMainProvider =
        Provider.of<GCoreMainProvider>(context, listen: false);
    gCoreMainProvider.clearList(pageKey);

    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    print(filterProvider.sortDir);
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
