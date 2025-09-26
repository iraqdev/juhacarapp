import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/model/generateMOd/AnyListModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:juhacar/widgets/MyAdvanceWidget/SelectListAnyWid.dart';
import 'package:juhacar/widgets/builderSchemaDetailesForm/bottomsheetFromAnyWhere.dart';
import 'package:provider/provider.dart';

class MainAddEditSettingSchemaModelPage extends StatefulWidget {
  const MainAddEditSettingSchemaModelPage({Key? key}) : super(key: key);

  @override
  State<MainAddEditSettingSchemaModelPage> createState() =>
      _MainAddEditSettingSchemaModelPageState();
}

class _MainAddEditSettingSchemaModelPageState
    extends State<MainAddEditSettingSchemaModelPage> {
  late SettingSchemaModel settingSchemaModelFormData;

  int AddEditMode = 0;

  bool beginSave = false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  List<SettingSchemaDetailsModel> lSettingSchemaDetailsModel = [];

  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModelAll = [];
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModelSelected = [];
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelAll = [];
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelSelected = [];
  List<SubLinkModel> lSubLinkModel = [];
  Map<String, List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =
      {};
  List<SettingDepartmentModel> lSettingDepartmentModel = [];
  late SettingDepartmentModel settingDepartmentModel;
  // List<SettingCategoriesModel> lSettingCategoriesModel =[];
  // late SettingCategoriesModel settingCategoriesModel ;
  List<SettingOperationModel> lSettingOperationModel = [];
  List<SettingSchemaDetailsModel> ListSettingSchemaDetailsModel = [];
  List<SearchDynModel>? textExpr = [];
  late MyUsersApp_Provider myUsersApp_Provider;
  String token = '';
  late GSpecialLocalDataProvider GPD;
  List<CompoModel> lddSingleOrMultiOrLock = [];
  List<CompoModel> lddRequiredOrOptional = [];
  @override
  void initState() {
    super.initState();

    lddSingleOrMultiOrLock = [CompoModel('select', "select")];
    lddSingleOrMultiOrLock.add(CompoModel('Single', 'Single'));
    lddSingleOrMultiOrLock.add(CompoModel('Multi', 'Multi'));
    lddSingleOrMultiOrLock.add(CompoModel('Lock', 'Lock'));

    lddRequiredOrOptional = [CompoModel('select', "select")];
    lddRequiredOrOptional.add(CompoModel('Required', 'Required'));
    lddRequiredOrOptional.add(CompoModel('Optional', 'Optional'));

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    final provider =
        Provider.of<GeneralProvider_provider>(context, listen: false);

    token = myUsersApp_Provider.userApp.token.toString();
    settingSchemaModelFormData = provider.settingSchemaModel;
    AddEditMode = provider.viewSettingSchemaModelAddEdit;
    GPD = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    lATitlePropertyForAllAppModelAll =
        GPD.LATitlePropertyForAllAppModel.toList();
    lATitlePropertyForAllAppModelAll
        .sort((a, b) => a.Index!.compareTo(b.Index!));
    lAValuePropertyForAllAppModelAll =
        GPD.LAValuePropertyForAllAppModel.toList();
    lAValuePropertyForAllAppModelAll
        .sort((a, b) => a.Index!.compareTo(b.Index!));

    lSubLinkModel = GPD.LSubLinkModel.toList();
    lSubLinkModel.sort((a, b) => a.Index!.compareTo(b.Index!));
    mapListAValuePropertyForAll = GPD.MapListAValuePropertyForAll;
    lSettingDepartmentModel = GPD.ListSettingDepartmentModel.toList();
    lSettingDepartmentModel.sort((a, b) => a.Index!.compareTo(b.Index!));
    // lSettingCategoriesModel          = GPD.ListSettingCategoriesModel.toList();
    // lSettingCategoriesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
    lSettingOperationModel = GPD.ListSettingOperationModel.toList();
    lSettingOperationModel.sort((a, b) => a.Index!.compareTo(b.Index!));

    // settingCategoriesModel = lSettingCategoriesModel.firstWhere((elementC) => elementC.Categories == settingSchemaModelFormData.CategurayId);
    settingDepartmentModel = lSettingDepartmentModel.firstWhere((element) =>
        element.Department.toString() ==
        settingSchemaModelFormData.DepartmentId);
    if (settingSchemaModelFormData.SchemaDetails != null) {
      settingSchemaModelFormData.SchemaDetails!.forEach((element) {
        ListSettingSchemaDetailsModel.add(element);
      });
    } else {
      ListSettingSchemaDetailsModel = [];
    }
  }

  // var _textController = TextEditingController();
  // String StringFilter ='';
  bool beginLoad = false;

  @override
  void dispose() {
    lATitlePropertyForAllAppModelAll.clear();
    lAValuePropertyForAllAppModelAll.clear();
    lSubLinkModel.clear();
    lSettingDepartmentModel.clear();
    // lSettingCategoriesModel.clear();
    lSettingOperationModel.clear();
    print(GPD.ListSettingCategoriesModel.length);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      // <-- Add this widget. (Don't forget to close it!)
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
      key: _key, // <-- Add this line
      child: Container(
        alignment: Alignment.center,
        child: Column(
          children: <Widget>[
            SizedBox(
              height: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  rowAction(),
                  const VerticalDivider(
                    width: 20,
                  ),
                  ButnAddSchemaDietails(context),
                  const VerticalDivider(
                    width: 20,
                  ),
                  MainTitle(context),
                ],
              ),
            ),

            //ListSettingSchemaDetailsModel

            SizedBox(height: defaultPadding),
            beginLoad == false
                ? ListSettingSchemaDetailsModel.length > 0
                    ? SizedBox(
                        width: double.infinity,
                        child: DataTable(
                          border: TableBorder.all(
                              color: Colors.black,
                              width: 1,
                              style: BorderStyle.solid,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20))),
                          headingTextStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 18),
                          headingRowHeight: 65,
                          headingRowColor: WidgetStateColor.resolveWith(
                              (states) => Colors.blue),
                          horizontalMargin: 10,
                          dataRowHeight: 65,
                          columnSpacing: defaultPadding,
                          columns: [
                            DataColumn(
                              label: Expanded(
                                  child: Text(
                                "Index",
                                textAlign: TextAlign.center,
                              )),
                            ),
                            DataColumn(
                              label: Expanded(
                                  child: Text(
                                "TitleProperty",
                                textAlign: TextAlign.center,
                              )),
                            ),
                            DataColumn(
                              label: Expanded(
                                  child: Text(
                                "RequiredOrOptional",
                                textAlign: TextAlign.center,
                              )),
                            ),
                            DataColumn(
                              label: Expanded(
                                  child: Text(
                                "SingleOrMultiOrLock",
                                textAlign: TextAlign.center,
                              )),
                            ),
                            DataColumn(
                              label: Expanded(
                                  child: Text(
                                "SelectedValueIfLock",
                                textAlign: TextAlign.center,
                              )),
                            ),
                            DataColumn(
                              label: Expanded(
                                  child: Text("Delete",
                                      textAlign: TextAlign.center)),
                            ),
                          ],
                          rows: List.generate(
                            ListSettingSchemaDetailsModel.length,
                            (index) => allUserDataRow(
                                ListSettingSchemaDetailsModel[index],
                                context,
                                index),
                          ),
                        ),
                      )
                    : Text('NoData')
                : CircularProgressIndicator()
            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child: _buildTypeAheadField,
            // ),

            // SizedBox(height: defaultPadding),
            // beginSave==true
            //     ?Image.asset('assets/loader.gif')
            //     :
            // rowAction()
          ],
        ),
      ),
    );
  }

  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();
  DataRow allUserDataRow(
      SettingSchemaDetailsModel settingSchemaDetailsModel, context, int index) {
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
                          // lSettingSchemaModel[index].Index =lSettingSchemaModel[index].Index! - 1;
                        } else {
                          ListSettingSchemaDetailsModel[index].Index =
                              ListSettingSchemaDetailsModel[index].Index! - 1;
                          ListSettingSchemaDetailsModel[index - 1].Index =
                              ListSettingSchemaDetailsModel[index].Index! + 1;
                          ListSettingSchemaDetailsModel.sort(
                              (a, b) => a.Index!.compareTo(b.Index!));

                          setState(() {});
                        }
                      },
                      icon: Icon(Icons.arrow_upward_sharp))
                  : SizedBox(
                      width: 50,
                      child: Center(child: CircularProgressIndicator())),
              Text(settingSchemaDetailsModel.Index.toString(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  softWrap: false),
              beginSave == false
                  ? IconButton(
                      onPressed: () async {
                        if (index ==
                            (ListSettingSchemaDetailsModel.length - 1)) {
                          // lSettingSchemaModel[index].Index =lSettingSchemaModel[index].Index! + 1;
                        } else {
                          ListSettingSchemaDetailsModel[index].Index =
                              ListSettingSchemaDetailsModel[index].Index! + 1;
                          ListSettingSchemaDetailsModel[index + 1].Index =
                              ListSettingSchemaDetailsModel[index].Index! - 1;
                          ListSettingSchemaDetailsModel.sort(
                              (a, b) => a.Index!.compareTo(b.Index!));
                          // beginSave=true;
                          // setState(() {
                          //
                          // });
                          // print('beginEdit');
                          //
                          // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
                          //
                          // await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),ListSettingSchemaDetailsModel[index].id.toString(),
                          //     {'Index':ListSettingSchemaDetailsModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
                          //
                          // await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),ListSettingSchemaDetailsModel[index+1].id.toString(),
                          //     {'Index':ListSettingSchemaDetailsModel[index+1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
                          //
                          // beginSave=false;
                          setState(() {});
                        }
                      },
                      icon: Icon(Icons.arrow_downward_outlined))
                  : SizedBox(
                      width: 50,
                      child: Center(child: CircularProgressIndicator())),
            ],
          ),
        )),
        /*
          List<CompoModel> lddSingleOrMultiOrLock =[];
  List<CompoModel> lddRequiredOrOptional =[];

  _showMyDialogProperty
_showMyDialogsingleOrMulti
_showMyDialogRequredOrOption
_showMyDialogValueSelectIfLuck
         */
        DataCell(InkWell(
          onTap: () {
            //SelectListAnyWid
            List<AnyListModel> listAnyListModel = [];

            lATitlePropertyForAllAppModelAll.forEach((TitlePropert) {
              bool isSelect = false;
              ListSettingSchemaDetailsModel.forEach((SchemaDetailsSelect) {
                if ((SchemaDetailsSelect.TitleProperty.toString() ==
                        TitlePropert.ATitlePropertyDeclareName.toString()) &&
                    ListSettingSchemaDetailsModel[index].TitleProperty !=
                        SchemaDetailsSelect.TitleProperty) {
                  isSelect = true;
                }
              });
              if (isSelect == false) {
                AnyListModel anyListModel =
                    new AnyListModel.fromMap(AnyListModel.staticToJsonID());
                anyListModel.ImageInfo = TitlePropert.ATitlePropertyLogo;
                anyListModel.id =
                    TitlePropert.ATitlePropertyDeclareName.toString();
                anyListModel.Index = TitlePropert.Index;
                anyListModel.NameVal = TitlePropert.ATitlePropertyValAr;
                anyListModel.FilterVal =
                    TitlePropert.ATitlePropertyValAr.toString() +
                        " " +
                        TitlePropert.ATitlePropertyValEn.toString() +
                        " " +
                        TitlePropert.ATitlePropertyValKr.toString();
                listAnyListModel.add(anyListModel);
              }
            });

            displayBottemSheetFromANyWhere(
              context,
              'Title Property',
              SelectListAnyWid(
                haveImage: true,
                token: token,
                selectVal: settingSchemaDetailsModel.TitleProperty.toString(),
                ListAnyListModel: listAnyListModel,
                onselectAnyList: (AnyListModel anyListModelSelect) {
                  settingSchemaDetailsModel.TitleProperty =
                      anyListModelSelect.id;
                  Navigator.pop(context);
                  setState(() {});
                },
              ),
            );
          },
          child: Row(
            children: [
              //_showMyDialog()
              Text(
                  "${settingSchemaDetailsModel.TitleProperty.toString() != 'select' ? lATitlePropertyForAllAppModelAll.firstWhere((element) => element.ATitlePropertyDeclareName.toString().trim() == settingSchemaDetailsModel.TitleProperty.toString().trim()).ATitlePropertyValAr : 'select'}",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  softWrap: false),
            ],
          ),
        )),
        DataCell(InkWell(
          onTap: () {
            List<AnyListModel> listAnyListModel = [];
            lddRequiredOrOptional.forEach((RequiredOrOptional) {
              AnyListModel anyListModel =
                  new AnyListModel.fromMap(AnyListModel.staticToJsonID());
              anyListModel.id = RequiredOrOptional.id.toString();
              anyListModel.Index = 0;
              anyListModel.NameVal = RequiredOrOptional.name.toString();
              anyListModel.FilterVal = RequiredOrOptional.name.toString();
              listAnyListModel.add(anyListModel);
            });

            displayBottemSheetFromANyWhere(
              context,
              'Required Or Optional',
              SelectListAnyWid(
                haveImage: false,
                token: token,
                selectVal:
                    settingSchemaDetailsModel.RequiredOrOptional.toString(),
                ListAnyListModel: listAnyListModel,
                onselectAnyList: (AnyListModel anyListModelSelect) {
                  settingSchemaDetailsModel.RequiredOrOptional =
                      anyListModelSelect.id;
                  Navigator.pop(context);
                  setState(() {});
                },
              ),
            );
          },
          child: Text(
              "${settingSchemaDetailsModel.RequiredOrOptional.toString() != 'select' ? settingSchemaDetailsModel.RequiredOrOptional.toString() : 'select'}",
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              softWrap: false),
        )),
        DataCell(InkWell(
          onTap: () {
            // _showMyDialogsingleOrMulti( lddSingleOrMultiOrLock,settingSchemaDetailsModel.SingleOrMultiOrLock.toString(),index);
            List<AnyListModel> listAnyListModel = [];
            lddSingleOrMultiOrLock.forEach((RequiredOrOptional) {
              AnyListModel anyListModel =
                  new AnyListModel.fromMap(AnyListModel.staticToJsonID());
              anyListModel.id = RequiredOrOptional.id.toString();
              anyListModel.Index = 0;
              anyListModel.NameVal = RequiredOrOptional.name.toString();
              anyListModel.FilterVal = RequiredOrOptional.name.toString();
              listAnyListModel.add(anyListModel);
            });

            displayBottemSheetFromANyWhere(
              context,
              'Single Or Multi Or Lock',
              SelectListAnyWid(
                haveImage: false,
                token: token,
                selectVal:
                    settingSchemaDetailsModel.SingleOrMultiOrLock.toString(),
                ListAnyListModel: listAnyListModel,
                onselectAnyList: (AnyListModel anyListModelSelect) {
                  settingSchemaDetailsModel.SingleOrMultiOrLock =
                      anyListModelSelect.id;
                  Navigator.pop(context);
                  setState(() {});
                },
              ),
            );
          },
          child: Text(
              "${settingSchemaDetailsModel.SingleOrMultiOrLock.toString() != 'select' ? settingSchemaDetailsModel.SingleOrMultiOrLock.toString() : 'select'}",
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              softWrap: false),
        )),
        DataCell(InkWell(
          onTap: () {
            // _showMyDialogValueSelectIfLuck( lAValuePropertyForAllAppModelAll,settingSchemaDetailsModel.SelectedValueIfLock.toString(),index);

            List<AnyListModel> listAnyListModel = [];
            print('SelectedValueIfLock');
            print(mapListAValuePropertyForAll);
            print(settingSchemaDetailsModel.TitleProperty);
            List<AValuePropertyForAllAppModel>
                LAValuePropertyForAllAppModeltmp = mapListAValuePropertyForAll[
                        settingSchemaDetailsModel.TitleProperty.toString()
                            .trim()]!
                    .toList();
            LAValuePropertyForAllAppModeltmp.forEach(
                (avaluePropertyForAllAppModel) {
              AnyListModel anyListModel =
                  new AnyListModel.fromMap(AnyListModel.staticToJsonID());
              anyListModel.ImageInfo = avaluePropertyForAllAppModel.AValueLogo;
              anyListModel.id = avaluePropertyForAllAppModel.id.toString();
              anyListModel.Index = 0;
              anyListModel.NameVal =
                  avaluePropertyForAllAppModel.AValueDescpAr.toString();
              anyListModel.FilterVal =
                  avaluePropertyForAllAppModel.AValueDescpAr.toString() +
                      " " +
                      avaluePropertyForAllAppModel.AValueDescp.toString() +
                      " " +
                      avaluePropertyForAllAppModel.AValueDescpKr.toString();
              listAnyListModel.add(anyListModel);
            });

            displayBottemSheetFromANyWhere(
              context,
              "${settingSchemaDetailsModel.TitleProperty.toString() != 'select' ? lATitlePropertyForAllAppModelAll.firstWhere((element) => element.ATitlePropertyDeclareName.toString().trim() == settingSchemaDetailsModel.TitleProperty.toString().trim()).ATitlePropertyValAr : 'select'}",
              SelectListAnyWid(
                haveImage: false,
                token: token,
                selectVal:
                    settingSchemaDetailsModel.SelectedValueIfLock.toString(),
                ListAnyListModel: listAnyListModel,
                onselectAnyList: (AnyListModel anyListModelSelect) {
                  settingSchemaDetailsModel.SelectedValueIfLock =
                      anyListModelSelect.id;
                  Navigator.pop(context);
                  setState(() {});
                },
              ),
            );
          },
          child: Text(
              "${settingSchemaDetailsModel.SingleOrMultiOrLock.toString() == 'Lock' ? settingSchemaDetailsModel.SelectedValueIfLock.toString() != 'select' ? lAValuePropertyForAllAppModelAll.firstWhere((element) => element.id.toString() == settingSchemaDetailsModel.SelectedValueIfLock.toString()).AValueDescpAr : 'select' : 'select'}",
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              softWrap: false),
        )),
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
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
                            if (ListSettingSchemaDetailsModel.length == 1) {
                              ListSettingSchemaDetailsModel.clear();
                            } else {
                              ListSettingSchemaDetailsModel.removeAt(index);
                            }

                            setState(() {});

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
        )),
      ],
    );
  }

  List<Widget> getListItemsProPerty(List<ATitlePropertyForAllAppModel> listD,
      String selectValue, int indexSchemaDetails) {
    List<Widget> ListW = [];
    listD.forEach((element) {
      Widget lt = ListTile(
        onTap: () {
          ListSettingSchemaDetailsModel[indexSchemaDetails].TitleProperty =
              element.ATitlePropertyDeclareName.toString();
          setState(() {});
          Navigator.of(context).pop();
        },
        trailing: Icon(Icons.settings),
        title: Text(element.ATitlePropertyValAr.toString()),
        leading: element.ATitlePropertyDeclareName.toString() == selectValue
            ? Icon(
                Icons.circle,
                color: Colors.green,
              )
            : SizedBox(
                width: 5,
              ),
      );
      ListW.add(lt);
    });

    return ListW;
  }

  List<Widget> getListItemsingleOrMulti(
      List<CompoModel> listD, String selectValue, int indexSchemaDetails) {
    /*
    <Widget>[
                Text('This is a demo alert dialog.'),
                Text('Would you like to approve of this message?'),
              ]
     */
    List<Widget> ListW = [];
    listD.forEach((element) {
      Widget lt = ListTile(
        onTap: () {
          ListSettingSchemaDetailsModel[indexSchemaDetails]
              .SingleOrMultiOrLock = element.id.toString();
          setState(() {});
          Navigator.of(context).pop();
        },
        trailing: Icon(Icons.settings),
        title: Text(element.name),
        leading: element.id.toString() == selectValue
            ? Icon(
                Icons.circle,
                color: Colors.green,
              )
            : SizedBox(
                width: 5,
              ),
      );
      ListW.add(lt);
    });

    return ListW;
  }

  List<Widget> getListItemsRequredOrOption(
      List<CompoModel> listD, String selectValue, int indexSchemaDetails) {
    /*
    <Widget>[
                Text('This is a demo alert dialog.'),
                Text('Would you like to approve of this message?'),
              ]
     */
    List<Widget> ListW = [];
    listD.forEach((element) {
      Widget lt = ListTile(
        onTap: () {
          ListSettingSchemaDetailsModel[indexSchemaDetails].RequiredOrOptional =
              element.id.toString();
          setState(() {});
          Navigator.of(context).pop();
        },
        trailing: Icon(Icons.settings),
        title: Text(element.name.toString()),
        leading: element.id.toString() == selectValue
            ? Icon(
                Icons.circle,
                color: Colors.green,
              )
            : SizedBox(
                width: 5,
              ),
      );
      ListW.add(lt);
    });

    return ListW;
  }

  List<Widget> getListItemsValueSelectIfLuck(
      List<AValuePropertyForAllAppModel> listD,
      String selectValue,
      int indexSchemaDetails) {
    /*
    <Widget>[
                Text('This is a demo alert dialog.'),
                Text('Would you like to approve of this message?'),
              ]
     */
    List<Widget> ListW = [];
    listD.forEach((element) {
      Widget lt = ListTile(
        onTap: () {
          ListSettingSchemaDetailsModel[indexSchemaDetails]
              .SelectedValueIfLock = element.id.toString();
          setState(() {});
          Navigator.of(context).pop();
        },
        trailing: Icon(Icons.settings),
        title: Text(element.AValueDescpAr.toString()),
        leading: element.id.toString() == selectValue
            ? Icon(
                Icons.circle,
                color: Colors.green,
              )
            : SizedBox(
                width: 5,
              ),
      );
      ListW.add(lt);
    });

    return ListW;
  }

  Future<void> _showMyDialogProperty(List<ATitlePropertyForAllAppModel> ListD,
      String selectVal, int indexSchemaDetails) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('AlertDialog Title'),
          content: SingleChildScrollView(
            child: ListBody(
              children:
                  getListItemsProPerty(ListD, selectVal, indexSchemaDetails),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('اغلاق'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showMyDialogsingleOrMulti(
      List<CompoModel> ListD, String selectVal, int indexSchemaDetails) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('AlertDialog Title'),
          content: SingleChildScrollView(
            child: ListBody(
              children: getListItemsingleOrMulti(
                  ListD, selectVal, indexSchemaDetails),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('اغلاق'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showMyDialogRequredOrOption(
      List<CompoModel> ListD, String selectVal, int indexSchemaDetails) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('AlertDialog Title'),
          content: SingleChildScrollView(
            child: ListBody(
              children: getListItemsRequredOrOption(
                  ListD, selectVal, indexSchemaDetails),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('اغلاق'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showMyDialogValueSelectIfLuck(
      List<AValuePropertyForAllAppModel> ListD,
      String selectVal,
      int indexSchemaDetails) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('AlertDialog Title'),
          content: SingleChildScrollView(
            child: ListBody(
              children: getListItemsValueSelectIfLuck(
                  ListD, selectVal, indexSchemaDetails),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('اغلاق'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget ButnAddSchemaDietails(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 180,
        height: 60,
        child: ElevatedButton(
          onPressed: () {
            SettingSchemaDetailsModel settingSchemaDetailsModeltmp =
                SettingSchemaDetailsModel.fromMap(
                    SettingSchemaDetailsModel.staticToJsonID());
            settingSchemaDetailsModeltmp.Index =
                ListSettingSchemaDetailsModel.length + 1;

            settingSchemaDetailsModeltmp.TitleProperty = 'select';
            settingSchemaDetailsModeltmp.RequiredOrOptional = 'select';
            settingSchemaDetailsModeltmp.SingleOrMultiOrLock = 'select';
            settingSchemaDetailsModeltmp.SelectedValueIfLock = 'select';

            ListSettingSchemaDetailsModel.add(settingSchemaDetailsModeltmp);
            setState(() {});
          },
          child: Text(
            'Add',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
        ),
      ),
    );
  }

  Widget MainTitle(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SizedBox(
        width: 300,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'القسم : ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${lSettingDepartmentModel.firstWhere((element) => element.Department.toString() == settingSchemaModelFormData.DepartmentId).DepartmentAr}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding-3),
            //   child: Row(mainAxisAlignment: MainAxisAlignment.start,children: [ Text('الفئة : ',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
            //     Text('${
            //        lSettingCategoriesModel.firstWhere((elementC) => elementC.Categories == settingSchemaModelFormData.CategurayId).CategoriesAr}',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),],),
            // ),
            Padding(
              padding: const EdgeInsets.all(3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'المخطط : ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                      child: Text(
                    '${settingSchemaModelFormData.SchemaTitle}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();
  Widget rowAction() {
    return Column(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      Padding(
        padding: const EdgeInsets.all(4.0),
        child: ActionWid(AddEditMode == 1 ? "حفظ" : "حفظ", 1),
      ),
      Padding(
        padding: const EdgeInsets.all(4.0),
        child: ActionWid("الغاء", 2),
      ),
    ]);
  }

  bool flag = false;

  Widget ActionWid(String title, int doCancel) {
    return Container(
      width: 180,
      height: 60,
      // margin: EdgeInsets.only(top: defaultPadding),
      // padding: EdgeInsets.all(defaultPadding),
      // decoration:BoxDecoration(
      //   border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
      //   borderRadius: const BorderRadius.all(
      //     Radius.circular(defaultPadding),
      //   ),
      //
      // ),

      child: ElevatedButton(
        onPressed: () {
          gotoAction(doCancel);
        },
        child: Text(
          title,
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: doCancel == 1
              ? flag
                  ? Colors.greenAccent
                  : Colors.green
              : flag
                  ? Colors.redAccent
                  : Colors.red, // This is what you need!
        ),
      ),
    );
  }

  Future gotoAction(int doCancel) async {
    setState(() {
      flag = !flag;
    });
    print('enter gotoAction');
    if (doCancel == 1) {
      _doRegister();
    } else if (doCancel == 2) {
      final provider =
          Provider.of<GeneralProvider_provider>(context, listen: false);

      provider.setViewSettingSchemaModelAddEdit(
          0,
          new SettingSchemaModel.fromMapID(
              '', SettingSchemaModel.staticToJsonID()));
    }
  }

  Future _doRegister() async {
    final provider =
        Provider.of<GeneralProvider_provider>(context, listen: false);

    if (_key.currentState!.validate()) {
      _key.currentState!.save();

      setState(() {
        beginSave = true;
      });
      print('beginEdit');
      if (ListSettingSchemaDetailsModel.length > 0) {
        settingSchemaModelFormData.SchemaDetails = [];
        ListSettingSchemaDetailsModel.forEach((element) {
          settingSchemaModelFormData.SchemaDetails!.add(element);
        });
      } else {
        settingSchemaModelFormData.SchemaDetails = [];
      }

      await basicInfoFun.updateDocFun(
          SettingSchemaModel.staticNameCollection(),
          settingSchemaModelFormData.id.toString(),
          settingSchemaModelFormData.toJsonWithOutImage(),
          myUsersApp_Provider.userApp.token.toString(),
          context);

      setState(() {
        beginSave = false;
      });
      //toJsonWithOutImage
      provider.setViewSettingSchemaModelAddEdit(
          0,
          new SettingSchemaModel.fromMapID(
              '', SettingSchemaModel.staticToJsonID()));
    }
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

class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}

class TypeAheadModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  TypeAheadModel(this.id, this.name);
}

class PhotoItem {
  final String image;
  final String name;
  final String type;
  PhotoItem(this.image, this.name, this.type);
}
