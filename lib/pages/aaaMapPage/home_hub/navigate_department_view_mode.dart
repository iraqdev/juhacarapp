import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart' show FilterProvider, DeclareBasicField;
import 'package:provider/provider.dart';

/// فتح وضع عرض المنشورات مفلترة حسب القسم (نفس منطق `Department_widget`).
void openDepartmentInViewMode(
  BuildContext context,
  String departmentId,
  String departmentAr,
  {bool onlyAccepted = false}
) {
  final gSpecialLocalDataProvider =
      Provider.of<GSpecialLocalDataProvider>(context, listen: false);

  final filterProvider = Provider.of<FilterProvider>(context, listen: false);
  final textExpr = <SearchDynModel>[];
  final sdm = addToTextExpr(
    nameF: CoreMainModel.DepartmentIdFN(),
    typeF: 'string',
    haveRange: false,
    opr1: '=',
    valueF1: departmentId.toString(),
    opr2: '',
    valueF2: '',
  );

  textExpr.removeWhere(
      (element) => element.nameF == CoreMainModel.DepartmentIdFN());
  textExpr.add(sdm);
  final sdm3 = addToTextExpr(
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

  final sdm4 = addToTextExpr(
    nameF: CoreMainModel.ActionBackOfficeFN(),
    typeF: 'string',
    haveRange: false,
    opr1: onlyAccepted ? '=' : '!=',
    valueF1: onlyAccepted ? 'accept' : 'reject',
    opr2: '',
    valueF2: '',
  );
  textExpr.removeWhere(
      (element) => element.nameF == CoreMainModel.ActionBackOfficeFN());
  textExpr.add(sdm4);
  final listDeclareBasicField = <DeclareBasicField>[
    DeclareBasicField(
      typeProperty: CoreMainModel.DepartmentIdFN(),
      idProperty: departmentId,
      titleProperty: departmentAr,
      Lock: false,
      indexProperty: 0,
    ),
  ];
  final listCategoriesAvailable =
      gSpecialLocalDataProvider.ListSettingCategoriesModel
          .where((test) => test.DepartmentId.toString() == departmentId.toString())
          .toList();
  filterProvider.setListCategoriesAvailable(listCategoriesAvailable);
  filterProvider.setOtherExpr(1, textExpr, listDeclareBasicField);

  Navigator.of(context).pushNamed('/viewmode');
}
