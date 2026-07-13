import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/pages/developer/SubLinkManagment/AddEditMainSupProperty/CheckboxListPage.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/styles.dart';

import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';

import 'SortLinkPage.dart';

class AddEditMainSubLink extends StatefulWidget {
  const AddEditMainSubLink({Key? key}) : super(key: key);

  @override
  _AddEditMainSubLinkState createState() => _AddEditMainSubLinkState();
}

class _AddEditMainSubLinkState extends State<AddEditMainSubLink> {
  late MyUsersApp_Provider myUsersApp_Provider;
  bool beginLoad = false;
  ATitlePropertyForAllAppModel ParentMainATitlePropertyForAllAppModel =
      new ATitlePropertyForAllAppModel.fromMapID(
          'select', ATitlePropertyForAllAppModel.staticToJsonID());
  ATitlePropertyForAllAppModel ParentSubATitlePropertyForAllAppModel =
      new ATitlePropertyForAllAppModel.fromMapID(
          'select', ATitlePropertyForAllAppModel.staticToJsonID());
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];
  getDataFuture() async {
    print(' getDataFuture()');
    beginLoad = true;
    try {
      final myUsersApp_Provider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);

      final providerAddEditBufferProvider =
          Provider.of<GeneralProvider_provider>(context, listen: false);
      List<ATitlePropertyForAllAppModel>? lATitlePropertyForAllAppModeltmp =
          await dataBaseProvider()
              .getATitlePropertyForAllAppModelServiceFutureList(
                  myUsersApp_Provider.userApp.token.toString(),
                  0,
                  2000,
                  '',
                  null);
      //lATitlePropertyForAllAppModel = (await dataBaseProvider().getATitlePropertyForAllAppModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<ATitlePropertyForAllAppModel>();
      if (lATitlePropertyForAllAppModeltmp != null) {
        lATitlePropertyForAllAppModel = lATitlePropertyForAllAppModeltmp;
        print(lATitlePropertyForAllAppModel.length);
        lATitlePropertyForAllAppModel
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        buildlistDropDownMenuItemATitlePropertyForAllAppModel();
      } else {
        lATitlePropertyForAllAppModel = [];
        buildlistDropDownMenuItemATitlePropertyForAllAppModel();
      }

      beginLoad = false;
      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }

  List<DropdownMenuItem<ATitlePropertyForAllAppModel>>
      listDropDownMenuItemATitlePropertyForAllAppModel = [];
  buildlistDropDownMenuItemATitlePropertyForAllAppModel() {
    listDropDownMenuItemATitlePropertyForAllAppModel.clear();
    if (lATitlePropertyForAllAppModel.isNotEmpty) {
      ATitlePropertyForAllAppModel pm =
          new ATitlePropertyForAllAppModel.fromMapID(
              'select', ATitlePropertyForAllAppModel.staticToJsonID());
      pm.id = 'select';
      pm.ATitleProperty = 'select';

      lATitlePropertyForAllAppModel.insert(0, pm);
      lATitlePropertyForAllAppModel.forEach((element) {
        DropdownMenuItem<ATitlePropertyForAllAppModel> fdpm =
            new DropdownMenuItem<ATitlePropertyForAllAppModel>(
          value: element,
          child: element.ATitleProperty == 'select'
              ? Text(element.ATitleProperty.toString(),
                  style: new TextStyle(color: Colors.grey, fontSize: 16))
              : Text(element.ATitleProperty.toString(),
                  style: new TextStyle(color: Colors.black, fontSize: 18)),
        );

        listDropDownMenuItemATitlePropertyForAllAppModel.add(fdpm);
      });
      setState(() {});
    }
  }

  Widget get _buildIdParentMainPropertyField {
    // TODO 8: Wrap the Column with a FormField<bool>
    List<String> LID = [];
    lATitlePropertyForAllAppModel.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 370,
        height: 60,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: lATitlePropertyForAllAppModel.isEmpty
            ? CircularProgressIndicator()
            : FormField<ATitlePropertyForAllAppModel>(
                // 1
                initialValue: lATitlePropertyForAllAppModel.firstWhere(
                    (element) =>
                        element.id ==
                        ChkSelectItemID(
                            LID, ParentSubATitlePropertyForAllAppModel.id)),
                onSaved: (ATitlePropertyForAllAppModel? val) =>
                    subLinkModelFormData.IdParentMasterProperty = val!.id,
                builder: (FormFieldState<ATitlePropertyForAllAppModel> state) {
                  // 2
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 4.0, bottom: 4.0, left: 8),
                        child: SizedBox(
                          width: 100,
                          child: Text(
                            "Parent Main"
                            " : ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Container(
                            height: 45,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.grey, width: 0.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(9))),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: DropdownButtonHideUnderline(
                                child: new DropdownButton<
                                    ATitlePropertyForAllAppModel>(
                                  dropdownColor: Colors.white, //<
                                  focusColor: Colors.white,
                                  value: lATitlePropertyForAllAppModel
                                      .firstWhere((element) =>
                                          element.id ==
                                          ChkSelectItemID(
                                              LID,
                                              ParentMainATitlePropertyForAllAppModel
                                                  .id)),
                                  isDense: true,
                                  onChanged:
                                      (ATitlePropertyForAllAppModel? newValue) {
                                    // setState(() {
                                    //
                                    // });
                                    ParentMainATitlePropertyForAllAppModel =
                                        newValue!; //.id.toString();
                                    getDetailesForMainValue();
                                    state.didChange(newValue);
                                  },
                                  items:
                                      listDropDownMenuItemATitlePropertyForAllAppModel,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (state.isValid == false)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        )
                    ],
                  );
                },
                // 7
                // validator:_validateIdParentMasterProperty,
              ));
  }

  Widget get _buildIdParentSubPropertyField {
    // TODO 8: Wrap the Column with a FormField<bool>
    List<String> LID = [];
    lATitlePropertyForAllAppModel.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 370,
        height: 60,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: lATitlePropertyForAllAppModel.isEmpty
            ? CircularProgressIndicator()
            : FormField<ATitlePropertyForAllAppModel>(
                // 1
                initialValue: lATitlePropertyForAllAppModel.firstWhere(
                    (element) =>
                        element.id ==
                        ChkSelectItemID(
                            LID, ParentSubATitlePropertyForAllAppModel.id)),
                onSaved: (ATitlePropertyForAllAppModel? val) =>
                    subLinkModelFormData.IdParentSubProperty = val!.id,
                builder: (FormFieldState<ATitlePropertyForAllAppModel> state) {
                  // 2
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 4.0, bottom: 4.0, left: 8),
                        child: SizedBox(
                          width: 100,
                          child: Text(
                            "Parent Sub"
                            " : ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Container(
                            height: 45,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.grey, width: 0.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(9))),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: DropdownButtonHideUnderline(
                                child: new DropdownButton<
                                    ATitlePropertyForAllAppModel>(
                                  dropdownColor: Colors.white, //<
                                  focusColor: Colors.white,
                                  value: lATitlePropertyForAllAppModel
                                      .firstWhere((element) =>
                                          element.id ==
                                          ChkSelectItemID(
                                              LID,
                                              ParentSubATitlePropertyForAllAppModel
                                                  .id)),
                                  isDense: true,
                                  onChanged:
                                      (ATitlePropertyForAllAppModel? newValue) {
                                    setState(() {
                                      ParentSubATitlePropertyForAllAppModel =
                                          newValue!; //.id.toString();
                                    });
                                    getDetailesForSubValue();
                                    state.didChange(newValue);
                                  },
                                  items:
                                      listDropDownMenuItemATitlePropertyForAllAppModel,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (state.isValid == false)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        )
                    ],
                  );
                },
                // 7
                // validator:_validateIdParentMasterProperty,
              ));
  }

// A Value begin

  List<AValuePropertyForAllAppModel> MainListAValuePropertyForAllAppModel = [];
  late AValuePropertyForAllAppModel MainAValuePropertyForAllAppModel;

  List<AValuePropertyForAllAppModel> SubListAValuePropertyForAllAppModel = [];
  late AValuePropertyForAllAppModel SubAValuePropertyForAllAppModel;

  //begin load
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];
  getDataListAValue() async {
    print(' getDataFuture()');
    setState(() {
      beginLoad = true;
      // textExpr =  [];
    });
    try {
      final myUsersApp_Provider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);

      // SearchDynModel sdm =   addToTextExpr(
      //   nameF:   'parentPropertyID',
      //   typeF: 'string',
      //   haveRange: false,
      //   opr1: '=',
      //   valueF1: ParentMainATitlePropertyForAllAppModel.id,
      //   opr2: '',
      //   valueF2: '',
      // );
      // setState(() {
      //   textExpr!.removeWhere((element) => element.nameF == 'parentPropertyID');
      //   textExpr!.add(sdm);
      // });

      final mres = await dataBaseProvider()
          .getAValuePropertyForAllAppModelServiceFutureListDynSerch(
              '\"Index\" ASC ',
              0,
              2000,
              '',
              null,
              myUsersApp_Provider.userApp.token.toString());
      List<AValuePropertyForAllAppModel>? lAValuePropertyForAllAppModeltmp =
          mres["lu"];

      //lAValuePropertyForAllAppModel = (await dataBaseProvider().getAValuePropertyForAllAppModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<AValuePropertyForAllAppModel>();
      if (lAValuePropertyForAllAppModeltmp != null) {
        print(lAValuePropertyForAllAppModel.length);
        lAValuePropertyForAllAppModeltmp
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        lAValuePropertyForAllAppModeltmp.forEach((element) {
          element.AddEditMode = 3;
        });
        lAValuePropertyForAllAppModel = lAValuePropertyForAllAppModeltmp;
      } else {
        lAValuePropertyForAllAppModel = [];
      }

      beginLoad = false;
      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }

  // getDetailesForSubValue()
  getDetailesForMainValue() {
    MainListAValuePropertyForAllAppModel = [];
    MainListAValuePropertyForAllAppModel = lAValuePropertyForAllAppModel.where((element) => element.parentPropertyID == ParentMainATitlePropertyForAllAppModel.id).toList();
    MainListAValuePropertyForAllAppModel.sort((a, b) => a.Index!.compareTo(b.Index!));
    setState(() {});
    buildlistDropDownForMainValue();
  }

  List<DropdownMenuItem<AValuePropertyForAllAppModel>>   listDropDownForMainValue = [];
  buildlistDropDownForMainValue() {
    listDropDownForMainValue.clear();
    if (MainListAValuePropertyForAllAppModel.isNotEmpty) {
      AValuePropertyForAllAppModel pm =
          new AValuePropertyForAllAppModel.fromMapID(
              'select', AValuePropertyForAllAppModel.staticToJsonID());
      pm.id = 'select';
      pm.AValueDescpAr = 'select';

      MainListAValuePropertyForAllAppModel.insert(0, pm);
      MainListAValuePropertyForAllAppModel.forEach((element) {
        DropdownMenuItem<AValuePropertyForAllAppModel> fdpm =
            new DropdownMenuItem<AValuePropertyForAllAppModel>(
          value: element,
          child: element.AValueDescpAr == 'select'
              ? Text(element.AValueDescpAr.toString(),
                  style: new TextStyle(color: Colors.grey, fontSize: 16))
              : Text(element.AValueDescpAr.toString(),
                  style: new TextStyle(color: Colors.black, fontSize: 18)),
        );

        listDropDownForMainValue.add(fdpm);
      });
      setState(() {});
    }
  }

  getDetailesForSubValue() {
    //SubListAValuePropertyForAllAppModel
    SubListAValuePropertyForAllAppModel = [];
    SubListAValuePropertyForAllAppModel = lAValuePropertyForAllAppModel
        .where((element) =>
            element.parentPropertyID ==
            ParentSubATitlePropertyForAllAppModel.id)
        .toList();
    SubListAValuePropertyForAllAppModel.sort(
        (a, b) => a.Index!.compareTo(b.Index!));
    setState(() {});
    buildlistDropDownForSubValue();
  }

  List<DropdownMenuItem<AValuePropertyForAllAppModel>> listDropDownForSubValue =   [];
  buildlistDropDownForSubValue() {
    listDropDownForSubValue.clear();
    if (SubListAValuePropertyForAllAppModel.isNotEmpty) {
      AValuePropertyForAllAppModel pm =
          new AValuePropertyForAllAppModel.fromMapID(
              'select', AValuePropertyForAllAppModel.staticToJsonID());
      pm.id = 'select';
      pm.AValueDescpAr = 'select';

      SubListAValuePropertyForAllAppModel.insert(0, pm);
      SubListAValuePropertyForAllAppModel.forEach((element) {
        DropdownMenuItem<AValuePropertyForAllAppModel> fdpm =
            new DropdownMenuItem<AValuePropertyForAllAppModel>(
          value: element,
          child: element.AValueDescpAr == 'select'
              ? Text(element.AValueDescpAr.toString(),
                  style: new TextStyle(color: Colors.grey, fontSize: 16))
              : Text(element.AValueDescpAr.toString(),
                  style: new TextStyle(color: Colors.black, fontSize: 18)),
        );

        listDropDownForSubValue.add(fdpm);
      });
      setState(() {});
    }
  }

  Widget get _buildMainValueField {
    // TODO 8: Wrap the Column with a FormField<bool>
    List<String> LID = [];
    MainListAValuePropertyForAllAppModel.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 370,
        height: 60,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: MainListAValuePropertyForAllAppModel.isEmpty
            ? Center(child: Text('لم تحدد الصفة الاساسية'))
            : FormField<AValuePropertyForAllAppModel>(
                // 1
                initialValue: MainListAValuePropertyForAllAppModel.firstWhere(
                    (element) =>
                        element.id ==
                        ChkSelectItemID(LID, subLinkModelFormData.IdMainValue)),
                onSaved: (AValuePropertyForAllAppModel? val) =>
                    subLinkModelFormData.IdMainValue = val!.id,
                builder: (FormFieldState<AValuePropertyForAllAppModel> state) {
                  // 2
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 4.0, bottom: 4.0, left: 8),
                        child: SizedBox(
                          width: 90,
                          child: Text(
                            "Main Value : ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Container(
                            height: 45,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.grey, width: 0.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(9))),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: DropdownButtonHideUnderline(
                                child: new DropdownButton<
                                    AValuePropertyForAllAppModel>(
                                  dropdownColor: Colors.white, //<
                                  focusColor: Colors.white,
                                  value: MainListAValuePropertyForAllAppModel
                                      .firstWhere((element) =>
                                          element.id ==
                                          ChkSelectItemID(
                                              LID,
                                              subLinkModelFormData
                                                  .IdMainValue)),
                                  isDense: true,
                                  onChanged:
                                      (AValuePropertyForAllAppModel? newValue) {
                                    subLinkModelFormData.IdMainValue =
                                        newValue!.id.toString();
                                    MainAValuePropertyForAllAppModel = newValue;
                                    setState(() {});
                                    state.didChange(newValue);
                                  },
                                  items: listDropDownForMainValue,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (state.isValid == false)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        )
                    ],
                  );
                },
                // 7
                // validator:_validateIdMainValue,
              ));
  }

  Widget get _buildSubValueField {
    // TODO 8: Wrap the Column with a FormField<bool>
    List<String> LID = [];
    SubListAValuePropertyForAllAppModel.forEach((element) {
      LID.add(element.id.toString());
    });
    return Container(
        width: 370,
        height: 60,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: SubListAValuePropertyForAllAppModel.isEmpty
            ? Center(child: Text('لم تحدد الصفة الاساسية'))
            : FormField<AValuePropertyForAllAppModel>(
                // 1
                initialValue: SubListAValuePropertyForAllAppModel.firstWhere(
                    (element) =>
                        element.id ==
                        ChkSelectItemID(LID, subLinkModelFormData.IdSubValue)),
                onSaved: (AValuePropertyForAllAppModel? val) =>
                    subLinkModelFormData.IdSubValue = val!.id,
                builder: (FormFieldState<AValuePropertyForAllAppModel> state) {
                  // 2
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 4.0, bottom: 4.0, left: 8),
                        child: SizedBox(
                          width: 90,
                          child: Text(
                            "Sub Value : ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Container(
                            height: 45,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.grey, width: 0.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(9))),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: DropdownButtonHideUnderline(
                                child: new DropdownButton<
                                    AValuePropertyForAllAppModel>(
                                  dropdownColor: Colors.white, //<
                                  focusColor: Colors.white,
                                  value: SubListAValuePropertyForAllAppModel
                                      .firstWhere((element) =>
                                          element.id ==
                                          ChkSelectItemID(LID,
                                              subLinkModelFormData.IdSubValue)),
                                  isDense: true,
                                  onChanged:
                                      (AValuePropertyForAllAppModel? newValue) {
                                    setState(() {
                                      subLinkModelFormData.IdSubValue =
                                          newValue!.id.toString();
                                    });
                                    state.didChange(newValue);
                                  },
                                  items: listDropDownForSubValue,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (state.isValid == false)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        )
                    ],
                  );
                },
                // 7
                // validator:_validateIdParentMasterProperty,
              ));
  }

// A Value End

  List<SubLinkModel> lSubLinkModel = [];
  // late SubLinkModel subLinkModel;
  SubLinkModel subLinkModelFormData = SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
  getDatalSubLinkModel(String IdParentMAinSub) async {
    print(' getDataFuture()');
    setState(() {
      beginLoad = true;
      textExpr = [];
    });
    try {
      final myUsersApp_Provider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);

      SearchDynModel sdm = addToTextExpr(
        nameF: 'IdParentMainSubLink',
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: IdParentMAinSub,
        opr2: '',
        valueF2: '',
      );
      setState(() {
        textExpr!
            .removeWhere((element) => element.nameF == 'IdParentMainSubLink');
        textExpr!.add(sdm);
      });

      final mres = await dataBaseProvider()
          .getSubLinkModelServiceFutureListDynSerch('\"Index\" ASC ', 0, 2000,
              '', textExpr, myUsersApp_Provider.userApp.token.toString());
      List<SubLinkModel>? lSubLinkModeltmp = mres["lu"];

      //lSubLinkModel = (await dataBaseProvider().getSubLinkModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SubLinkModel>();
      if (lSubLinkModeltmp!.length > 0) {
        print('IdParentMainSubLink 1');
        print(lSubLinkModel.length);
        lSubLinkModel.clear();
        int kdb = 0;
        lSubLinkModeltmp.sort((a, b) => a.Index!.compareTo(b.Index!));
        lSubLinkModeltmp.forEach((element) {
          element.AddEditMode = 3;
          lSubLinkModel.add(element);
          kdb++;
        });
        SubListAValuePropertyForAllAppModel.forEach((element) {
          if (element.id != 'select') {
            bool foundF = false;
            lSubLinkModel.forEach((elementLinker) {
              if (element.id == elementLinker.IdSubValue) {
                foundF = true;
              }
            });
            if (foundF == false) {
              kdb++;
              SubLinkModel subLinkModel =
                  new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
              subLinkModel.AddEditMode = 1;
              subLinkModel.Index = kdb;

              subLinkModel.ParentMasterProperty =
                  ParentMainATitlePropertyForAllAppModel.ATitlePropertyValAr
                      .toString();
              subLinkModel.IdParentMasterProperty =
                  ParentMainATitlePropertyForAllAppModel.id;

              subLinkModel.ParentSubProperty =
                  ParentSubATitlePropertyForAllAppModel.ATitlePropertyValAr
                      .toString();
              subLinkModel.IdParentSubProperty =
                  ParentSubATitlePropertyForAllAppModel.id;

              subLinkModel.IdParentMainSubLink =
                  ParentMainATitlePropertyForAllAppModel.id.toString() +
                      ParentSubATitlePropertyForAllAppModel.id.toString();

              subLinkModel.IdMainValue =
                  MainAValuePropertyForAllAppModel.id; //select by default
              subLinkModel.MainValue = MainAValuePropertyForAllAppModel
                  .AValueDescpAr; //select by default

              subLinkModel.IdMainSubLink =
                  MainAValuePropertyForAllAppModel.id.toString() +
                      element.id.toString();

              subLinkModel.IdSubValue = element.id;
              subLinkModel.SubValue = element.AValueDescpAr;

              subLinkModel.LCD = DateTime.now();

              lSubLinkModel.add(subLinkModel);

              // k++;
            } //end if founF
          } //end if select
        });
      } else {
        print('elese');
        lSubLinkModel.clear();
        int k = 1;
        SubListAValuePropertyForAllAppModel.forEach((element) {
          if (element.id != 'select') {
            SubLinkModel subLinkModel =
                new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
            subLinkModel.AddEditMode = 1;
            subLinkModel.Index = k;

            subLinkModel.ParentMasterProperty =
                ParentMainATitlePropertyForAllAppModel.ATitlePropertyValAr
                    .toString();
            subLinkModel.IdParentMasterProperty =
                ParentMainATitlePropertyForAllAppModel.id;

            subLinkModel.ParentSubProperty =
                ParentSubATitlePropertyForAllAppModel.ATitlePropertyValAr
                    .toString();
            subLinkModel.IdParentSubProperty =
                ParentSubATitlePropertyForAllAppModel.id;

            subLinkModel.IdParentMainSubLink =
                ParentMainATitlePropertyForAllAppModel.id.toString() +
                    ParentSubATitlePropertyForAllAppModel.id.toString();

            subLinkModel.IdMainValue = MainAValuePropertyForAllAppModel.id;
            subLinkModel.MainValue =
                MainAValuePropertyForAllAppModel.AValueDescpAr;

            subLinkModel.IdMainSubLink =
                MainAValuePropertyForAllAppModel.id.toString() +
                    element.id.toString();

            subLinkModel.IdSubValue = element.id;
            subLinkModel.SubValue = element.AValueDescpAr;

            subLinkModel.LCD = DateTime.now();

            lSubLinkModel.add(subLinkModel);

            k++;
          }
        });
        setState(() {});
      }

      beginLoad = false;
      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }
  Future<void> getDatalSubLinkModelFromPoped(String IdParentMAinSub) async {
    print(' getDataFuture()');
    setState(() {
      beginLoad = true;
      textExpr = [];
    });
    try {
      final myUsersApp_Provider =
      Provider.of<MyUsersApp_Provider>(context, listen: false);

      SearchDynModel sdm = addToTextExpr(
        nameF: 'IdParentMainSubLink',
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: IdParentMAinSub,
        opr2: '',
        valueF2: '',
      );
      setState(() {
        textExpr!
            .removeWhere((element) => element.nameF == 'IdParentMainSubLink');
        textExpr!.add(sdm);
      });

      final mres = await dataBaseProvider()
          .getSubLinkModelServiceFutureListDynSerch('\"Index\" ASC ', 0, 2000,
          '', textExpr, myUsersApp_Provider.userApp.token.toString());
      List<SubLinkModel>? lSubLinkModeltmp = mres["lu"];

      //lSubLinkModel = (await dataBaseProvider().getSubLinkModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SubLinkModel>();
      if (lSubLinkModeltmp!.length > 0) {
        print('IdParentMainSubLink 1');
        print(lSubLinkModel.length);
        lSubLinkModel.clear();
        int kdb = 0;
        lSubLinkModeltmp.sort((a, b) => a.Index!.compareTo(b.Index!));
        lSubLinkModeltmp.forEach((element) {
          element.AddEditMode = 3;
          lSubLinkModel.add(element);
          kdb++;
        });
        SubListAValuePropertyForAllAppModel.forEach((element) {
          if (element.id != 'select') {
            bool foundF = false;
            lSubLinkModel.forEach((elementLinker) {
              if (element.id == elementLinker.IdSubValue) {
                foundF = true;
              }
            });
            if (foundF == false) {
              kdb++;
              SubLinkModel subLinkModel =
              new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
              subLinkModel.AddEditMode = 1;
              subLinkModel.Index = kdb;

              subLinkModel.ParentMasterProperty =
                  ParentMainATitlePropertyForAllAppModel.ATitlePropertyValAr
                      .toString();
              subLinkModel.IdParentMasterProperty =
                  ParentMainATitlePropertyForAllAppModel.id;

              subLinkModel.ParentSubProperty =
                  ParentSubATitlePropertyForAllAppModel.ATitlePropertyValAr
                      .toString();
              subLinkModel.IdParentSubProperty =
                  ParentSubATitlePropertyForAllAppModel.id;

              subLinkModel.IdParentMainSubLink =
                  ParentMainATitlePropertyForAllAppModel.id.toString() +
                      ParentSubATitlePropertyForAllAppModel.id.toString();

              subLinkModel.IdMainValue =
                  MainAValuePropertyForAllAppModel.id; //select by default
              subLinkModel.MainValue = MainAValuePropertyForAllAppModel
                  .AValueDescpAr; //select by default

              subLinkModel.IdMainSubLink =
                  MainAValuePropertyForAllAppModel.id.toString() +
                      element.id.toString();

              subLinkModel.IdSubValue = element.id;
              subLinkModel.SubValue = element.AValueDescpAr;

              subLinkModel.LCD = DateTime.now();

              lSubLinkModel.add(subLinkModel);

              // k++;
            } //end if founF
          } //end if select
        });
      } else {
        print('elese');
        lSubLinkModel.clear();
        int k = 1;
        SubListAValuePropertyForAllAppModel.forEach((element) {
          if (element.id != 'select') {
            SubLinkModel subLinkModel =
            new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
            subLinkModel.AddEditMode = 1;
            subLinkModel.Index = k;

            subLinkModel.ParentMasterProperty =
                ParentMainATitlePropertyForAllAppModel.ATitlePropertyValAr
                    .toString();
            subLinkModel.IdParentMasterProperty =
                ParentMainATitlePropertyForAllAppModel.id;

            subLinkModel.ParentSubProperty =
                ParentSubATitlePropertyForAllAppModel.ATitlePropertyValAr
                    .toString();
            subLinkModel.IdParentSubProperty =
                ParentSubATitlePropertyForAllAppModel.id;

            subLinkModel.IdParentMainSubLink =
                ParentMainATitlePropertyForAllAppModel.id.toString() +
                    ParentSubATitlePropertyForAllAppModel.id.toString();

            subLinkModel.IdMainValue = MainAValuePropertyForAllAppModel.id;
            subLinkModel.MainValue =
                MainAValuePropertyForAllAppModel.AValueDescpAr;

            subLinkModel.IdMainSubLink =
                MainAValuePropertyForAllAppModel.id.toString() +
                    element.id.toString();

            subLinkModel.IdSubValue = element.id;
            subLinkModel.SubValue = element.AValueDescpAr;

            subLinkModel.LCD = DateTime.now();

            lSubLinkModel.add(subLinkModel);

            k++;
          }
        });
        setState(() {});
      }

      beginLoad = false;
      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }

  List<SearchDynModel>? textExpr = [];

  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);

    getDataFuture();
    getDataListAValue();
  }

  @override
  void dispose() {
    lATitlePropertyForAllAppModel = [];
    lAValuePropertyForAllAppModel = [];
    MainListAValuePropertyForAllAppModel = [];
    SubListAValuePropertyForAllAppModel = [];
    super.dispose();
  }

  Widget buildDashBordToMAinAndSubStaticUsed(
      List<AValuePropertyForAllAppModel> tmoForStatic, String MainSubStm) {
    List<AValuePropertyForAllAppModel> ForStaticTmp = [];
    if (tmoForStatic.length > 0) {
      ForStaticTmp =
          tmoForStatic.where((element) => element.id != 'select').toList();
    }

    if (MainSubStm == 'Main') {
      print(lSubLinkModel
          .where((element) => element.AddEditMode == 3)
          .toList()
          .length);
    } else {}
    return Container(
      width: 100,
      child: Text(ForStaticTmp.length.toString()),
    );
  }

  // Widget BuildListLinker(GeneralProvider_provider providerAddEditBufferProvider) {
  //   return SizedBox(
  //     width: double.infinity,
  //     height: 1000,
  //     child: SingleChildScrollView(
  //       child: DataTable(
  //         border: TableBorder.all(
  //             color: Colors.black,
  //             width: 1,
  //             style: BorderStyle.solid,
  //             borderRadius: BorderRadius.all(Radius.circular(20))),
  //         headingTextStyle: const TextStyle(
  //             fontWeight: FontWeight.bold, color: Colors.black, fontSize: 18),
  //         headingRowHeight: 65,
  //         headingRowColor:
  //             WidgetStateColor.resolveWith((states) => Colors.blue),
  //         horizontalMargin: 10,
  //         dataRowHeight: 65,
  //         columnSpacing: defaultPadding,
  //         columns: [
  //           DataColumn(
  //             label: Expanded(
  //                 child: Text(
  //               "Index",
  //               textAlign: TextAlign.center,
  //             )),
  //           ),
  //           DataColumn(
  //             label: Expanded(
  //                 child: Text(
  //               "Master Title property",
  //               textAlign: TextAlign.center,
  //             )),
  //           ),
  //           DataColumn(
  //             label: Expanded(
  //                 child: Text(
  //               "Master Value",
  //               textAlign: TextAlign.center,
  //             )),
  //           ),
  //           DataColumn(
  //             label: Expanded(
  //                 child: Text(
  //               "Sub Value",
  //               textAlign: TextAlign.center,
  //             )),
  //           ),
  //           DataColumn(
  //             label: Expanded(
  //                 child: Text(
  //               "Sub Title property",
  //               textAlign: TextAlign.center,
  //             )),
  //           ),
  //           // DataColumn(
  //           //   label: Expanded(child:Text("Property Logo",textAlign: TextAlign.center,)),
  //           // ),
  //
  //           // DataColumn(
  //           //   label: Expanded(child:Text("Type Inpute",textAlign: TextAlign.center,)),
  //           // ),
  //           //
  //
  //           DataColumn(
  //             label: Expanded(
  //                 child: Text(
  //               "Edit",
  //               textAlign: TextAlign.center,
  //             )),
  //           ),
  //           DataColumn(
  //             label:
  //                 Expanded(child: Text("Delete", textAlign: TextAlign.center)),
  //           ),
  //           // DataColumn(
  //           //   label: Expanded(child: Text("Add list",textAlign: TextAlign.center)),
  //           // ),
  //         ],
  //         rows: List.generate(
  //           lSubLinkModel.length,
  //           (index) => allDataRow(lSubLinkModel[index],
  //               providerAddEditBufferProvider, context, index),
  //         ),
  //       ),
  //     ),
  //   );
  // }


  //احصائيات
  Widget BuildListForMasterValue(
    GeneralProvider_provider providerAddEditBufferProvider) {
    List<SubLinkModel> lSubLinkModelForMaster = [];
    int kk = 0;
    MainListAValuePropertyForAllAppModel.forEach((element) {
      if (element.id != 'select') {
        kk++;
        SubLinkModel subLinkModel =
            new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
        subLinkModel.AddEditMode = 1;
        subLinkModel.Index = kk;
        subLinkModel.ParentMasterProperty = ParentMainATitlePropertyForAllAppModel.ATitlePropertyValAr.toString();
        subLinkModel.IdParentMasterProperty = ParentMainATitlePropertyForAllAppModel.id;
        subLinkModel.ParentSubProperty = ParentSubATitlePropertyForAllAppModel.ATitlePropertyValAr.toString();
        subLinkModel.IdParentSubProperty = ParentSubATitlePropertyForAllAppModel.id;
        subLinkModel.IdParentMainSubLink = ParentMainATitlePropertyForAllAppModel.id.toString() + ParentSubATitlePropertyForAllAppModel.id.toString();
        subLinkModel.IdMainValue = element.id;
        subLinkModel.MainValue = element.AValueDescpAr;
        //
        // subLinkModel.IdMainSubLink = MainAValuePropertyForAllAppModel.id.toString() + element.id.toString();
        //
        // subLinkModel.IdSubValue = element.id;
        // subLinkModel.SubValue = element.AValueDescpAr;
        subLinkModel.LCD = DateTime.now();
        lSubLinkModelForMaster.add(subLinkModel);
      }
    });

    DataRow TableMaster(
        SubLinkModel subLinkModel,
        GeneralProvider_provider providerAddEditBufferProvider,
        context,
        int index) {
      bool actionDo = false;

      return DataRow(
        color: WidgetStateColor.resolveWith(
          (states) => index % 2 == 0 ? Colors.grey.shade300 : Colors.white,
        ),
        cells: [
          DataCell(Text(subLinkModel.Index.toString(),
              overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
          DataCell(Text("${subLinkModel.ParentMasterProperty.toString()}",
              overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
          DataCell(SizedBox(
              height: 60,
              width : 140,
              child: Row(
                children: [
                  MainListAValuePropertyForAllAppModel.firstWhere((element) =>  element.id == subLinkModel.IdMainValue) .AValueLogo != null ?
                        Image.network(
                          '${firebaseUploadPublicUrl(MainListAValuePropertyForAllAppModel.firstWhere((element) => element.id == subLinkModel.IdMainValue).AValueLogo!['filename'].toString())}',
                          loadingBuilder: (BuildContext context, Widget child,
                              ImageChunkEvent? loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }
                            return Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                          fit: BoxFit.scaleDown,
                          errorBuilder: (context, exception, stackTrack) =>
                              Icon(
                            Icons.error,
                            size: 32,
                          ),
                          height: 40,
                          width: 40,
                          // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                          headers: {
                            'Content-Type': 'application/json; charset=UTF-8',
                            'x-auth-token':
                                myUsersApp_Provider.userApp.token.toString(),
                          },
                        )
                      : SizedBox.shrink(),
                  Text("${subLinkModel.MainValue.toString()}",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      softWrap: false)
                ],
              ))),
          DataCell(Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: SizedBox(width:300,child: RowSubValue(subLinkModel, lSubLinkModel.where((element) => element.IdMainValue == subLinkModel.IdMainValue).toList())),
          )),
          // DataCell(SizedBox(width: 300 ,height: 300,child: Padding(
          //   padding: const EdgeInsets.symmetric(vertical: 4.0),
          //   child: Text('sort'),
          // ))),
          DataCell(Text("${subLinkModel.ParentSubProperty.toString()}",
              overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
        ],
      );
    }


    return SizedBox(
      width: double.infinity,
      height: 1000,
      child: SingleChildScrollView(
        child: DataTable(
          border: TableBorder.all(
              color: Colors.black,
              width: 1,
              style: BorderStyle.solid,
              borderRadius: BorderRadius.all(Radius.circular(20))),
          headingTextStyle: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.black, fontSize: 18),
          headingRowHeight: 65,
          headingRowColor:
              WidgetStateColor.resolveWith((states) => Colors.blue),
          horizontalMargin: 10,
          dataRowHeight: 65,
          columnSpacing: defaultPadding,
          columns: [
            DataColumn(
              label: Text(
                              "Index",
                              textAlign: TextAlign.center,
                            ),
            ),
            DataColumn(
              label: Text(
                              "Master Title property",
                              textAlign: TextAlign.center,
                            ),
            ),
            DataColumn(
              label: Text(
                              "Master Value",
                              textAlign: TextAlign.center,
                            ),
            ),
            DataColumn(
              label: Text(
                              "Sub Value linker with it",
                              textAlign: TextAlign.center,
                            ),
            ),
            // DataColumn(
            //   label: Expanded(
            //       child: Text(
            //         "Sort it",
            //         textAlign: TextAlign.center,
            //       )),
            // ),
            DataColumn(
              label: Text(
                              "Sub Title property",
                              textAlign: TextAlign.center,
                            ),
            ),
          ],
          rows: List.generate(
            lSubLinkModelForMaster.length,
            (index) => TableMaster(lSubLinkModelForMaster[index],
                providerAddEditBufferProvider, context, index),
          ),
        ),
      ),
    );
  }
  Widget RowSubValue(SubLinkModel MainSubLinkModelTmp,List<SubLinkModel> minSubAValuePropertyForAllAppModeltmp){

    List<Widget> lw =[];
    lw.add( Padding(
      padding: const EdgeInsets.all(2.0),
      child: GestureDetector(
        onTap: (){
          print(MainSubLinkModelTmp.ParentSubProperty.toString());
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => CheckboxListPage(subLinkModelForInheritance: MainSubLinkModelTmp,
                onPopCallback: () async {
                 await  getDatalSubLinkModelFromPoped(
                      ParentMainATitlePropertyForAllAppModel.id.toString() +
                          ParentSubATitlePropertyForAllAppModel.id.toString());
                 Navigator.of(context).pop();
                },
              ),
            ),
          );

        },
        child: Container(
          decoration: BoxDecoration(
            // color: secondaryColor,
            color: Colors.orange.shade300,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),

          child:  Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: SizedBox(
              width: 80,
              child: Row(
                children: [
                  Text('Build'),
                  Icon(Icons.add)
                ],
              ),
            ),
          ),
        ),
      ),
    ));
    minSubAValuePropertyForAllAppModeltmp.forEach((elementMainSub) {
      lw.add(
        Padding(
          padding: const EdgeInsets.all(2.0),
          child: Container(
            decoration: BoxDecoration(
              // color: secondaryColor,
              color: Colors.green.shade300,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),

            child:  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0,vertical: 2),
                  child: Text(elementMainSub.SubValue.toString()),
                ),
              ],
            ),
          ),
        ),

      );
    });
    if(lw.length>1){
      lw.add( Padding(
        padding: const EdgeInsets.all(2.0),
        child: GestureDetector(
          onTap: (){
            print(MainSubLinkModelTmp.ParentSubProperty.toString());
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => SubLinkSortPage(SubLinkModelForSort: minSubAValuePropertyForAllAppModeltmp,
                  onPopCallback: () async {
                    await  getDatalSubLinkModelFromPoped(
                        ParentMainATitlePropertyForAllAppModel.id.toString() +
                            ParentSubATitlePropertyForAllAppModel.id.toString());
                    Navigator.of(context).pop();
                  },
                ),
              ),
            );

          },
          child: Container(
            decoration: BoxDecoration(
              // color: secondaryColor,
              color: Colors.orange.shade300,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),

            child:  Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: SizedBox(
                width: 80,
                child: Row(
                  children: [
                    Text('Sort'),
                    Icon(Icons.sort)
                  ],
                ),
              ),
            ),
          ),
        ),
      ));
    }
    return
      // Wrap(
      //   // This next line does the trick.
      //     direction: Axis.horizontal,
      //     children: lw
      // );
      Directionality(
        textDirection: TextDirection.ltr,
        child: ListView.builder(
            itemCount: lw.length,
            scrollDirection:Axis.horizontal ,
            itemBuilder: (context, index) {
              return   lw[index];
            }),
      );
  }

  @override
  Widget build(BuildContext context) {
    final providerAddEditBufferProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(
          //   "All ATitlePropertyForAllAppModel in App",
          //   style: Theme.of(context).textTheme.titleMedium,
          // ),

          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child:
                    listDropDownMenuItemATitlePropertyForAllAppModel
                                    .length >
                                0
                        ? _buildIdParentMainPropertyField
                        : Text('Load'),
              ),
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: lAValuePropertyForAllAppModel.length > 0
                    ? _buildMainValueField
                    : Text('Load'),
              ),
              buildDashBordToMAinAndSubStaticUsed(
                  MainListAValuePropertyForAllAppModel, "Main")
              // Text(MainListAValuePropertyForAllAppModel.length.toString())
            ],
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child:
                    listDropDownMenuItemATitlePropertyForAllAppModel
                                    .length >
                                0
                        ? _buildIdParentSubPropertyField
                        : Text('Load'),
              ),
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: lAValuePropertyForAllAppModel.length > 0
                    ? _buildSubValueField
                    : Text('Load'),
              ),
              buildDashBordToMAinAndSubStaticUsed(
                  SubListAValuePropertyForAllAppModel, "Sub")
            ],
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: ElevatedButton.icon(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: defaultPadding * 1.5,
                    vertical:
                        defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                  ),
                ),
                onPressed: () async {
                  if (beginLoad == true) return;
                  getDatalSubLinkModel(
                      ParentMainATitlePropertyForAllAppModel.id.toString() +
                          ParentSubATitlePropertyForAllAppModel.id.toString());
                },
                icon: beginLoad == true
                    ? Icon(Icons.refresh)
                    : Icon(Icons.history_edu),
                label: beginLoad == true
                    ? Text("جاري التحميل")
                    : Text("بناء ارتباط جديد"),
              ),
            )
          ]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical: defaultPadding /
                          (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {
                    beginSave = true;
                    setState(() {});
                    print('beginEdit');

                    final myUsersApp_Provider =
                        Provider.of<MyUsersApp_Provider>(context,
                            listen: false);

                    lSubLinkModel.forEach((element) async {
                      await basicInfoFun.updateDocFun(
                          SubLinkModel.staticNameCollection(),
                          element.id.toString(),
                          {'Index': element.Index},
                          myUsersApp_Provider.userApp.token.toString(),
                          context,
                          2);
                    });

                    beginSave = false;
                    setState(() {});
                  },
                  icon: Icon(Icons.save),
                  label: Text("حفظ التسلسل"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "كل المواصفات الرئيسية",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical: defaultPadding /
                          (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {
                    int k = 0;
                    lSubLinkModel.forEach((element) async {
                      if (element.AddEditMode != 3) {
                        AddEditSubLinkFun(element, k);
                      }
                    });
                  },
                  icon: Icon(Icons.add),
                  label: Text(" حفظ التغيير"),
                ),
              ),
            ],
          ),

          SizedBox(height: defaultPadding),
          beginLoad == false
              ? lATitlePropertyForAllAppModel.length > 0
                  ? Container(
                      height: 1000,
                      width: double.infinity,
                      child: ContainedTabBarView(
                        tabs: [
                          // Padding(
                          //   padding: const EdgeInsets.all(8.0),
                          //   child: Text(
                          //     'Linker',
                          //     style: TextStyle(fontSize: 18),
                          //   ),
                          // ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'احصائيات',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.all(8.0),
                          //   child: Text(
                          //     'مجموعات',
                          //     style: TextStyle(fontSize: 18),
                          //   ),
                          // ),
                        ],
                        tabBarProperties: TabBarProperties(
                          isScrollable: true,
                          width: double.infinity,
                          height: 90,
                          padding: EdgeInsets.all(8),
                          background: Container(
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8.0)),
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.black.withOpacity(0.4),
                              //     spreadRadius: 0.5,
                              //     blurRadius: 2,
                              //     offset: Offset(1, -1),
                              //   ),
                              // ],
                            ),
                          ),
                          position: TabBarPosition.top,
                          alignment: TabBarAlignment.end,
                          indicatorColor: Colors.transparent,
                          labelColor: Colors.white,
                          unselectedLabelColor: Colors.grey[400],
                        ),
                        views: [
                          // Padding(
                          //   padding: const EdgeInsets.all(8.0),
                          //   child:
                          //       BuildListLinker(providerAddEditBufferProvider),
                          // ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: BuildListForMasterValue(
                                providerAddEditBufferProvider),
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.all(8.0),
                          //   child: Text('مجموعات'),
                          // ),
                        ],
                        onChange: (index) => print(index),
                      ),
                    )
                  : Text('NoData')
              : CircularProgressIndicator()
        ],
      ),
    );
  }

  static String _displayStringForOption(AValuePropertyForAllAppModel option) =>
      option.AValueDescpAr.toString();

  Widget buildMainAutoCompulete(String idMainValue, int Index) {
    return Autocomplete<AValuePropertyForAllAppModel>(
      initialValue: TextEditingValue(text: idMainValue),
      displayStringForOption: _displayStringForOption,
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text == '') {
          // MainListAValuePropertyForAllAppModel.firstWhere(
          //         (element) =>
          //     element.id ==
          //         ChkSelectItemID(LID, idMainValue))
          return const Iterable<AValuePropertyForAllAppModel>.empty();

          // return MainListAValuePropertyForAllAppModel.where((AValuePropertyForAllAppModel option) {
          //   return option.id
          //       .toString()
          //       .contains(idMainValue);
          // });
        }
        return MainListAValuePropertyForAllAppModel.where(
            (AValuePropertyForAllAppModel option) {
          return option.AValueDescpAr.toString()
              .contains(textEditingValue.text.toLowerCase());
        });
      },
      onSelected: (AValuePropertyForAllAppModel selection) {
        debugPrint('You just selected ${_displayStringForOption(selection)}');
        lSubLinkModel[Index].IdMainValue = selection.id.toString();
        lSubLinkModel[Index].MainValue = selection.AValueDescpAr.toString();
        lSubLinkModel[Index].IdMainSubLink = selection.id.toString() +
            lSubLinkModel[Index].IdSubValue.toString();
        lSubLinkModel[Index].AddEditMode =
            lSubLinkModel[Index].AddEditMode == 1 ? 1 : 2;

        setState(() {});
      },
    );
  }

  bool beginSave = false;
  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();

  Future<bool> AddEditSubLinkFun(
      SubLinkModel subLinkModelForSave, int Index) async {
    bool retF = false;
    try {
      final provider =
          Provider.of<GeneralProvider_provider>(context, listen: false);

      print(subLinkModelForSave.Index);
      if (subLinkModelForSave.AddEditMode == 1) {
        // setState(() {
        //   beginSave=true;
        // });

        lSubLinkModel[Index].checkForUpdate = true;

        setState(() {});

        String id = await basicInfoFun.addAnyDocWithRetFun(
            SubLinkModel.staticNameCollection(),
            subLinkModelForSave.toJson(),
            myUsersApp_Provider.userApp.token.toString(),
            [],
            context,
            2);

        // setState(() {
        //   beginSave=false;
        // });

        lSubLinkModel[Index].id = id;
        lSubLinkModel[Index].checkForUpdate = false;
        lSubLinkModel[Index].AddEditMode = 3;

        setState(() {});
        retF = true;
      } else {
        lSubLinkModel[Index].checkForUpdate = true;

        setState(() {});
        await basicInfoFun.updateDocFun(
            SubLinkModel.staticNameCollection(),
            subLinkModelForSave.id.toString(),
            subLinkModelForSave.toJsonWithOutImage(),
            myUsersApp_Provider.userApp.token.toString(),
            context,
            2);

        lSubLinkModel[Index].checkForUpdate = false;
        lSubLinkModel[Index].AddEditMode = 3;

        setState(() {});
        retF = true;
      }

      return retF;
    } catch (exp) {
      return false;
    }
  }

  DataRow allDataRow(
      SubLinkModel subLinkModel,
      GeneralProvider_provider providerAddEditBufferProvider,
      context,
      int index) {
    bool actionDo = false;

    return DataRow(
      color: WidgetStateColor.resolveWith(
        (states) => index % 2 == 0 ? Colors.grey.shade300 : Colors.white,
      ),
      cells: [
        DataCell(SizedBox(
          width: 160,
          child: Row(
            children: [
              beginSave == false
                  ? IconButton(
                      onPressed: () async {
                        if (index == 0) {
                          // lSubLinkModel[index].Index =lSubLinkModel[index].Index! - 1;
                        } else {
                          lSubLinkModel[index].Index =
                              lSubLinkModel[index].Index! - 1;
                          lSubLinkModel[index - 1].Index =
                              lSubLinkModel[index].Index! + 1;
                          lSubLinkModel
                              .sort((a, b) => a.Index!.compareTo(b.Index!));

                          setState(() {});
                        }
                      },
                      icon: Icon(Icons.arrow_upward_sharp))
                  : SizedBox(width:50,child: Center(child: CircularProgressIndicator())),
              Text(subLinkModel.Index.toString(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  softWrap: false),
              beginSave == false
                  ? IconButton(
                      onPressed: () async {
                        if (index == (lSubLinkModel.length - 1)) {
                          // lSubLinkModel[index].Index =lSubLinkModel[index].Index! + 1;
                        } else {
                          lSubLinkModel[index].Index =
                              lSubLinkModel[index].Index! + 1;
                          lSubLinkModel[index + 1].Index =
                              lSubLinkModel[index].Index! - 1;
                          lSubLinkModel
                              .sort((a, b) => a.Index!.compareTo(b.Index!));

                          setState(() {});
                        }
                      },
                      icon: Icon(Icons.arrow_downward_outlined))
                  : SizedBox(width:50,child: Center(child: CircularProgressIndicator())),
            ],
          ),
        )),
        DataCell(Text("${subLinkModel.ParentMasterProperty.toString()}",
            overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
        DataCell(
            buildMainAutoCompulete(subLinkModel.MainValue.toString(), index)
            // Text("${subLinkModel.MainValue.toString()}", overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)
            ),
        DataCell(Center(
          child: Text(
            "${subLinkModel.SubValue.toString()}",
            overflow: TextOverflow.ellipsis,
            maxLines: 3,
            softWrap: false,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        )),
        DataCell(Text("${subLinkModel.ParentSubProperty.toString()}",
            overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(subLinkModel.AddEditMode == 3
                  ? Icons.thumb_up
                  : subLinkModel.AddEditMode == 2
                      ? Icons.edit
                      : Icons.add),
              onPressed: () async {
                // providerAddEditBufferProvider.setViewSubLinkModelAddEdit(
                //     0,
                //     new SubLinkModel.fromMapID(
                //         '', SubLinkModel.staticToJsonID()));
                // await new Future.delayed(new Duration(milliseconds: 500), () {
                //   providerAddEditBufferProvider.setViewSubLinkModelAddEdit(  2, subLinkModel);
                // });

                AddEditSubLinkFun(subLinkModel, index);
              },
            ),
          ],
        )),
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            subLinkModel.isBusyForDelete == true
                //&& subLinkModel.id == subLinkModel.id
                ? SizedBox(width:50,child: Center(child: CircularProgressIndicator()))
                : IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: new Text("Alert!!"),
                            content: new Text("هل انت متاكد"),
                            actions: <Widget>[
                              new ElevatedButton(
                                style: Styles.styleBtn,
                                child: new Text("نعم"),
                                onPressed: () async {
                                  if (subLinkModel.AddEditMode != 1) {
                                    MDbBasicInfoFun basicInfo =
                                        new MDbBasicInfoFun();
                                    bool f = await basicInfo.deleteDocFun(
                                        SubLinkModel.staticNameCollection(),
                                        subLinkModel.id.toString(),
                                        myUsersApp_Provider.userApp.token
                                            .toString(),
                                        [],
                                        context);
                                    if (f == true) {
                                      // providerAddEditBufferProvider.deleteSubLinkModel(ParentMainSubLinkModel);
                                      // Future.delayed(Duration(milliseconds: 500),(){
                                      subLinkModel.id = '';
                                      subLinkModel.AddEditMode = 1;

                                      lSubLinkModel[index] = subLinkModel;
                                      // providerAddEditBufferProvider.setMax_SubLinkModel( lSubLinkModel.last.Index!+1 );
                                      setState(() {});

                                      // });
                                    } else {
                                      showSnackBar(
                                        context,
                                        'حدث خطاء عند الحذف',
                                      );
                                    }
                                  } else {
                                    showSnackBar(
                                      context,
                                      'لايمكن حذف علاقة لم تبنا',
                                    );
                                  }

                                  Navigator.of(context).pop();
                                },
                              ),
                              new ElevatedButton(
                                style: Styles.styleBtn,
                                child: new Text("الغاء"),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
          ],
        ))
      ],
    );
  }
}

String ChkSelectItemID(List<String> lldO, String? IDITem) {
  if (IDITem == null || IDITem.isEmpty) return 'select';

  // String rtid ='select';
  bool itshere = false;
  lldO.forEach((elementId) {
    if (elementId == IDITem) {
      itshere = true;
    }
  });

  if (itshere == true) return IDITem;

  return 'select';
}

@immutable
class User {
  const User({
    required this.email,
    required this.name,
  });

  final String email;
  final String name;

  @override
  String toString() {
    return '$name, $email';
  }

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is User && other.name == name && other.email == email;
  }

  @override
  int get hashCode => Object.hash(email, name);
}

class AutocompleteBasicUserExample extends StatelessWidget {
  const AutocompleteBasicUserExample({super.key});

  static const List<User> _userOptions = <User>[
    User(name: 'Alice', email: 'alice@example.com'),
    User(name: 'Bob', email: 'bob@example.com'),
    User(name: 'Charlie', email: 'charlie123@gmail.com'),
  ];

  static String _displayStringForOption(User option) => option.name;

  @override
  Widget build(BuildContext context) {
    return Autocomplete<User>(
      displayStringForOption: _displayStringForOption,
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text == '') {
          return const Iterable<User>.empty();
        }
        return _userOptions.where((User option) {
          return option
              .toString()
              .contains(textEditingValue.text.toLowerCase());
        });
      },
      onSelected: (User selection) {
        debugPrint('You just selected ${_displayStringForOption(selection)}');
      },
    );
  }
}
