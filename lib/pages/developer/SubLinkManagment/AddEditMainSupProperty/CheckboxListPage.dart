import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';

class CheckboxListPage extends StatefulWidget {
  final SubLinkModel subLinkModelForInheritance;
  final VoidCallback onPopCallback; // Function to call on pop

  const CheckboxListPage({
    super.key,
    required this.subLinkModelForInheritance,
    required this.onPopCallback,
  });
  @override
  _CheckboxListPageState createState() => _CheckboxListPageState();
}

class _CheckboxListPageState extends State<CheckboxListPage> {
  late MyUsersApp_Provider myUsersApp_Provider;
  bool beginLoadSubLink = false;
  bool beginLoadAValue = false;

  List<SubLinkModel> lSubLinkModelAll = [];
  List<SubLinkModel> lSubLinkModelOther = [];
  List<SubLinkModel> lSubLinkModelForThisPropertyCurrent = [];
  List<SubLinkModel> lSubLinkModelForThisPropertyAdded = [];
  List<SubLinkModel> lSubLinkModelForThisPropertyRemove = [];
  List<SubLinkModel> lSubLinkModelForThisPropertyMixAll = [];

  int getMaxIndex() {
    if (lSubLinkModelForThisPropertyMixAll.isEmpty) {
      return 1; // Return null if the list is empty
    }

    return lSubLinkModelForThisPropertyMixAll
        .map((model) =>
            model.Index ??
            0) // Map to a list of Index values, defaulting to 0 if null
        .reduce((max, current) =>
            max > current ? max : current); // Find the maximum value
  }

  SubLinkModel subLinkModelFormData =
      SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID());
  // List<SearchDynModel>? textExpr = [];
  getDatalSubLinkModel(String IdParentSubProperty) async {
    print(' getDataFuture()');
    setState(() {
      beginLoadSubLink = true;
      // textExpr = [];
    });
    List<SearchDynModel>? textExprTmp = [];
    try {
      SearchDynModel sdm = addToTextExpr(
        nameF: 'IdParentSubProperty',
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: IdParentSubProperty,
        opr2: '',
        valueF2: '',
      );
      setState(() {
        textExprTmp
            .removeWhere((element) => element.nameF == 'IdParentSubProperty');
        textExprTmp.add(sdm);
      });

      final mres =
          await dataBaseProvider().getSubLinkModelServiceFutureListDynSerch(
              '\"Index\" ASC ',
              0,
              2000,
              '',
              textExprTmp, //textExpr,
              myUsersApp_Provider.userApp.token.toString());
      List<SubLinkModel>? lSubLinkModeltmp = mres["lu"];
      if (lSubLinkModeltmp!.length > 0) {
        lSubLinkModeltmp.sort((a, b) => a.Index!.compareTo(b.Index!));
        lSubLinkModeltmp.forEach((element) {
          element.AddEditMode = 3;
          lSubLinkModelAll.add(element);
        });
        lSubLinkModelOther.clear();
        lSubLinkModelForThisPropertyCurrent.clear();
        lSubLinkModelForThisPropertyMixAll.clear();

        lSubLinkModelForThisPropertyAdded.clear();
        lSubLinkModelForThisPropertyRemove.clear();

        lSubLinkModelAll.forEach((actionForThisProperty) {
          if (widget.subLinkModelForInheritance.IdMainValue.toString() ==
              actionForThisProperty.IdMainValue.toString()) {
            lSubLinkModelForThisPropertyCurrent.add(actionForThisProperty);
            lSubLinkModelForThisPropertyMixAll.add(
                new SubLinkModel.fromMap(actionForThisProperty.toJsonID()));
          } else {
            lSubLinkModelOther.add(actionForThisProperty);
          }
        });

        lSubLinkModelForThisPropertyMixAll.forEach((actionNew) {
          ListAValuePropertySubForAllAppModelBasic.forEach((testActionNew) {
            if (testActionNew.id.toString().trim() ==
                actionNew.IdSubValue.toString().trim()) {
              testActionNew.AddEditMode = 4;
            }
          });
        });
        //ListAValuePropertySubForAllAppModelBasic
      } else {
        lSubLinkModelAll.clear();
      }

      beginLoadSubLink = false;
      setState(() {});
    } catch (exp) {
      beginLoadSubLink = false;
      setState(() {});
    }
  }

  List<AValuePropertyForAllAppModel> ListAValuePropertySubForAllAppModelBasic =
      [];

  getDataListAllAValue() async {
    print(' getDataFuture()');
    setState(() {
      beginLoadAValue = true;
      // textExpr =  [];
    });
    try {
      List<SearchDynModel>? textExprAva = [];
      SearchDynModel sdm = addToTextExpr(
        nameF: 'parentPropertyID',
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1:
            widget.subLinkModelForInheritance.IdParentSubProperty.toString(),
        opr2: '',
        valueF2: '',
      );
      textExprAva.removeWhere((element) => element.nameF == 'parentPropertyID');
      textExprAva.add(sdm);

      final mres = await dataBaseProvider()
          .getAValuePropertyForAllAppModelServiceFutureListDynSerch(
              '\"Index\" ASC ',
              0,
              2000,
              '',
              textExprAva,
              myUsersApp_Provider.userApp.token.toString());
      List<AValuePropertyForAllAppModel>? lAValuePropertyForAllAppModeltmp =
          mres["lu"];

      //lAValuePropertyForAllAppModel = (await dataBaseProvider().getAValuePropertyForAllAppModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<AValuePropertyForAllAppModel>();
      if (lAValuePropertyForAllAppModeltmp != null) {
        lAValuePropertyForAllAppModeltmp
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        lAValuePropertyForAllAppModeltmp.forEach((element) {
          element.AddEditMode = 3;
        });
        // lAValuePropertyForAllAppModel = lAValuePropertyForAllAppModeltmp;
        ListAValuePropertySubForAllAppModelBasic = lAValuePropertyForAllAppModeltmp
            .toList(); //lAValuePropertyForAllAppModel.where((test)=>test.parentPropertyID.toString().trim()==widget.subLinkModelForInheritance.IdParentSubProperty.toString().trim()).toList();
      } else {
        ListAValuePropertySubForAllAppModelBasic = [];
      }

      beginLoadAValue = false;
      setState(() {});
    } catch (exp) {
      beginLoadAValue = false;
      setState(() {});
    } finally {
      print('lAValuePropertyForAllAppModel length');
      print(ListAValuePropertySubForAllAppModelBasic.length);
      if (ListAValuePropertySubForAllAppModelBasic.isNotEmpty) {
        filteredList = ListAValuePropertySubForAllAppModelBasic;
        getDatalSubLinkModel(widget
            .subLinkModelForInheritance.IdParentSubProperty
            .toString()
            .trim());
      } else {
        filteredList = [];
      }
    }
  }

  // // Sample data for the list
  // final List<Map<String, dynamic>> _items = [
  //   {'text': 'Option 1', 'isChecked': false},
  //   {'text': 'Option 1', 'isChecked': false},
  // ];

  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    getDataListAllAValue();
  }

  void _showConfirmationDialog(
      String title, String content, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                onConfirm(); // Execute the confirmation action
              },
              child: Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  Widget RowSubValue(List<SubLinkModel> minSubAValuePropertyForAllAppModeltmp) {
    List<Widget> lw = [];

    minSubAValuePropertyForAllAppModeltmp.forEach((elementMainSub) {
      lw.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Container(
            decoration: BoxDecoration(
              // color: secondaryColor,
              color: Colors.grey.shade300,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Center(
                  child: Text(
                elementMainSub.MainValue.toString(),
                style: TextStyle(color: Colors.black),
              )),
            ),
          ),
        ),
      );
    });
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ListView.builder(
          itemCount: lw.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return lw[index];
          }),
    );
  }

  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();
  bool beginSaveToServer = false;
  Future<void> AddReomvetoServer() async {
    //lSubLinkModelForThisPropertyAdded
    // lSubLinkModelForThisPropertyRemove
    lSubLinkModelForThisPropertyAdded.forEach((actionAdd) async {
      await basicInfoFun.addAnyDocFun(
          SubLinkModel.staticNameCollection(),
          actionAdd.toJson(),
          myUsersApp_Provider.userApp.token.toString(),
          [],
          context,
          2);
    });
    lSubLinkModelForThisPropertyRemove.forEach((actionRemove) async {
      await basicInfoFun.deleteDocFun(
          SubLinkModel.staticNameCollection(),
          actionRemove.id.toString(),
          myUsersApp_Provider.userApp.token.toString(),
          [],
          context,
          2);
    });
    if (lSubLinkModelForThisPropertyRemove.length > 0 ||
        lSubLinkModelForThisPropertyAdded.length > 0) {
      widget.onPopCallback();
    } else {
      Navigator.of(context).pop();
    }
  }

  // Declare a TextEditingController for the search functionality
  final TextEditingController _searchController = TextEditingController();

  // This list will hold the filtered results
  List<AValuePropertyForAllAppModel> filteredList = [];
  // filteredList = ListAValuePropertySubForAllAppModelBasic;
// Function to filter the list based on the search query
  void _filterList(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredList = ListAValuePropertySubForAllAppModelBasic;
      } else {
        filteredList = ListAValuePropertySubForAllAppModelBasic.where((item) =>
            item.AValueDescpAr.toString()
                .toLowerCase()
                .contains(query.toLowerCase())).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('واجهة ربط الصفات الابناء بالاباء'),
        leading: IconButton(
          onPressed: beginSaveToServer == false
              ? () {
                  _showConfirmationDialog(
                    'Confirm Back',
                    'Are you sure you want to go back without saving?',
                    () {
                      Navigator.of(context).pop(); // Navigate back
                    },
                  );
                }
              : null,
          icon: Icon(Icons.arrow_back),
        ),
        actions: [
          ElevatedButton(
            onPressed: beginSaveToServer == false
                ? () {
                    _showConfirmationDialog(
                      'Confirm Save and Exit',
                      'Are you sure you want to save and exit?',
                      () {
                        // // Perform save operation here
                        //     print('length');
                        //     print(ListAValuePropertySubForAllAppModelBasic.where((test)=>test.AddEditMode==4).toList().length);
                        // Navigator.of(context).pop(); // Navigate back after saving
                        AddReomvetoServer();
                      },
                    );
                  }
                : null,
            child: Text('Save and Cancel'),
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'ماهو ${widget.subLinkModelForInheritance.ParentSubProperty.toString()} المرتبط مع ${widget.subLinkModelForInheritance.ParentMasterProperty}  ${widget.subLinkModelForInheritance.MainValue.toString()}',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  beginLoadSubLink == true || beginLoadAValue == true
                      ? CircularProgressIndicator()
                      : SizedBox.shrink()
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SizedBox(
                height: 60,
                child: ListView.builder(
                  itemCount: lSubLinkModelForThisPropertyMixAll.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final item = lSubLinkModelForThisPropertyMixAll[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: GestureDetector(
                        onTap: beginSaveToServer == false
                            ? () {
                                // Implement the logic to remove the item from the list
                                print("Remove item: ${item.SubValue}");
                                // Example: remove from list and update UI
                                setState(() {
                                  ListAValuePropertySubForAllAppModelBasic
                                      .forEach((testIdItem) {
                                    if (testIdItem.id ==
                                        item.IdSubValue.toString().trim()) {
                                      testIdItem.AddEditMode = 3;
                                    }
                                  });

                                  if (item.id.toString().isNotEmpty) {
                                    lSubLinkModelForThisPropertyRemove
                                        .add(item);
                                  } else {
                                    lSubLinkModelForThisPropertyMixAll
                                        .remove(item);
                                    lSubLinkModelForThisPropertyAdded
                                        .remove(item);
                                  }

                                  // Assuming itemList is your list of items
                                });
                              }
                            : null,
                        child: Container(
                          decoration: BoxDecoration(
                            color: lSubLinkModelForThisPropertyRemove
                                    .firstWhere(
                                        (testColor) =>
                                            testColor.IdSubValue.toString()
                                                .trim() ==
                                            item.IdSubValue.toString().trim(),
                                        orElse: () => new SubLinkModel.fromMap(
                                            SubLinkModel.staticToJsonID()))
                                    .IdSubValue
                                    .toString()
                                    .isNotEmpty
                                ? Colors.red.shade300
                                : lSubLinkModelForThisPropertyAdded
                                        .firstWhere(
                                            (testColor) =>
                                                testColor.IdSubValue.toString()
                                                    .trim() ==
                                                item.IdSubValue.toString()
                                                    .trim(),
                                            orElse: () => new SubLinkModel
                                                .fromMap(
                                                SubLinkModel.staticToJsonID()))
                                        .IdSubValue
                                        .toString()
                                        .isNotEmpty
                                    ? Colors.green.shade300
                                    : Colors.orange.shade300,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 6.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  item.SubValue.toString(),
                                  style: TextStyle(color: Colors.white),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.close, // Close icon
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _searchController,
                onChanged: _filterList,
                decoration: InputDecoration(
                  labelText: 'ابحث عن خاصية',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredList.length,
                itemBuilder: (context, index) {
                  final item = filteredList[index];
                  bool isEven = index % 2 == 0;
                  return Container(
                    margin:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isEven
                            ? Colors.blue
                            : Colors.green, // Border color changes
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8), // Rounded corners
                      // color: isEven ? Colors.blue.shade50 : Colors.green.shade50, // Background color changes
                    ),
                    child: ListTile(
                      leading: Checkbox(
                        value: item.AddEditMode == 4,
                        onChanged: beginSaveToServer == false
                            ? (bool? value) {
                                print(value);
                                print(item.AValueDescpAr.toString());

                                // ListAValuePropertySubForAllAppModelBasic.forEach((testIdItem){
                                //   if(testIdItem.id==item.IdSubValue.toString().trim()){
                                //     testIdItem.AddEditMode=3;
                                //   }
                                // });

                                if (value == true) {
                                  SubLinkModel testIdItem =
                                      lSubLinkModelForThisPropertyMixAll
                                          .firstWhere(
                                              (testIdItem) =>
                                                  testIdItem
                                                      .IdSubValue ==
                                                  item.id.toString().trim(),
                                              orElse: () => SubLinkModel
                                                  .fromMap(SubLinkModel
                                                      .staticToJsonID()));
                                  if (testIdItem.id.toString().isNotEmpty) {
                                    lSubLinkModelForThisPropertyRemove
                                        .remove(testIdItem);
                                  } else {
                                    SubLinkModel subLinkModelTmpForAdd =
                                        new SubLinkModel.fromMap(
                                            SubLinkModel.staticToJsonID());

                                    subLinkModelTmpForAdd.AddEditMode = 1;
                                    subLinkModelTmpForAdd.Index =
                                        getMaxIndex() + 1;
                                    subLinkModelTmpForAdd.ParentMasterProperty =
                                        widget.subLinkModelForInheritance
                                            .ParentMasterProperty
                                            .toString(); //ParentMainATitlePropertyForAllAppModel.ATitlePropertyValAr.toString();
                                    subLinkModelTmpForAdd
                                            .IdParentMasterProperty =
                                        widget.subLinkModelForInheritance
                                            .IdParentMasterProperty
                                            .toString();
                                    subLinkModelTmpForAdd.ParentSubProperty = widget
                                        .subLinkModelForInheritance
                                        .ParentSubProperty
                                        .toString(); //ParentSubATitlePropertyForAllAppModel.ATitlePropertyValAr.toString();
                                    subLinkModelTmpForAdd.IdParentSubProperty =
                                        widget.subLinkModelForInheritance
                                            .IdParentSubProperty
                                            .toString();
                                    subLinkModelTmpForAdd.IdParentMainSubLink =
                                        widget.subLinkModelForInheritance
                                            .IdParentMainSubLink
                                            .toString();
                                    subLinkModelTmpForAdd.IdMainValue = widget
                                        .subLinkModelForInheritance.IdMainValue
                                        .toString();
                                    subLinkModelTmpForAdd.MainValue = widget
                                        .subLinkModelForInheritance.MainValue
                                        .toString();
                                    //
                                    // subLinkModel.IdMainSubLink = MainAValuePropertyForAllAppModel.id.toString() + element.id.toString();
                                    //
                                    subLinkModelTmpForAdd.IdSubValue = item.id;
                                    subLinkModelTmpForAdd.SubValue =
                                        item.AValueDescpAr;
                                    subLinkModelTmpForAdd.IdMainSubLink =
                                        subLinkModelTmpForAdd.IdMainValue
                                                .toString() +
                                            subLinkModelTmpForAdd.IdSubValue
                                                .toString();
                                    subLinkModelTmpForAdd.LCD = DateTime.now();
                                    lSubLinkModelForThisPropertyAdded
                                        .add(subLinkModelTmpForAdd);
                                    lSubLinkModelForThisPropertyMixAll
                                        .add(subLinkModelTmpForAdd);
                                  }

                                  item.AddEditMode = 4;
                                  setState(() {});
                                } else {
                                  // lSubLinkModelForThisPropertyNew.forEach((testIdItem){
                                  //   if(testIdItem.IdSubValue==item.id.toString().trim()){
                                  //     lSubLinkModelForThisPropertyNew.remove(testIdItem);
                                  //   }
                                  // });
                                  SubLinkModel testIdItem =
                                      lSubLinkModelForThisPropertyMixAll
                                          .firstWhere((testIdItem) =>
                                              testIdItem.IdSubValue ==
                                              item.id.toString().trim());
                                  if (testIdItem.id.toString().isNotEmpty) {
                                    lSubLinkModelForThisPropertyRemove
                                        .add(testIdItem);
                                  } else {
                                    lSubLinkModelForThisPropertyMixAll
                                        .remove(testIdItem);
                                    lSubLinkModelForThisPropertyAdded
                                        .remove(testIdItem);
                                  }

                                  item.AddEditMode = 3;
                                  setState(() {});
                                }
                              }
                            : null,
                      ),
                      title: Text(item.AValueDescpAr.toString()),
                      trailing: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                            width: 300,
                            child: RowSubValue(lSubLinkModelOther
                                .where((element) =>
                                    element.IdSubValue ==
                                    filteredList[index].id)
                                .toList())),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
