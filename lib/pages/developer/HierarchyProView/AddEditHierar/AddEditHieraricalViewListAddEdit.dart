


import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/HierarchyPropertyModel.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:juhacar/responsive.dart';
import 'package:juhacar/styles.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart' as filePiker;
import 'dart:typed_data';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;
import 'package:nanoid/nanoid.dart';
/// PlutoGrid Example
//
/// For more examples, go to the demo web link on the github below.
class AddEditHieraricalViewList extends StatefulWidget {
  const AddEditHieraricalViewList({Key? key}) : super(key: key);

  @override
  State<AddEditHieraricalViewList> createState() => _AddEditHieraricalViewListState();
}

class _AddEditHieraricalViewListState extends State<AddEditHieraricalViewList> {
 
  // int AddEditMode = 0;

  bool isNotHaveImage = false;
  var task;

  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  late MyUsersApp_Provider myUsersApp_Provider;
  late  GeneralProvider_provider providerAddEditBufferProvider ;

  // GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
  // GlobalKey<ScaffoldMessengerState>();
  // late CenterNotification centerNotificationKey;
  Widget IconButtonDeleteDataListByIndexWid (PlutoColumnRendererContext rendererContext){
    return
      IconButton(
        icon: const Icon(
          Icons.remove_circle_outlined,
        ),
        onPressed: () {



          // print( rendererContext.row.cells['Index']?.value);
          // DeleteDataListByIndex(rendererContext.row.cells['Index']?.value);
          // rendererContext.stateManager.removeRows([rendererContext.row]);
          //
          //
          if(beginLoad==false){
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: new Text("Alert!!"),
                  content: new Text("هل انت متاكد"),
                  actions: <Widget>[
                    new   ElevatedButton(
                      style: Styles.styleBtn,
                      child: new Text("نعم"),
                      onPressed: () async {
                        Navigator.of(context).pop();
                        DeleteDataListByIndex(rendererContext.row.cells['Index']?.value);
                      },
                    ),
                    new   ElevatedButton(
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
          }




        },
        iconSize: 18,
        color: Colors.red,
        padding: const EdgeInsets.all(0),
      );
  }
  Widget IconButtonAddDataListByIndexWid (PlutoColumnRendererContext rendererContext){
    return

      IconButton(
      icon: const Icon(
      Icons.add_circle,
    ),
        onPressed: () {


          if(beginLoad==false){
            addNewRowWithIndex(rendererContext.row.cells['Index']?.value,rendererContext);

          }
        },
    iconSize: 18,
    color: Colors.green,
    padding: const EdgeInsets.all(0),
      );
    /*
       onPressed: () {
          rendererContext.stateManager.insertRows(
            rendererContext.rowIdx,
            [rendererContext.stateManager.getNewRow()],
          );
        },
     */
  }


  Widget IconButtonUploadDataListByIndexWid (BuildContext context,PlutoColumnRendererContext rendererContext){
   //print(lHierarchyPropertyModel.firstWhere((element) => element.Index==Index).AddEditMode);

    // print(rendererContext.rowIdx);
    // print(rendererContext.row.cells['Index']?.value);
    return

      imageViewWidChange(context,rendererContext.row.cells['Index']?.value);
    // Container(
    //   height: 64,
    //   width: 64,
    //   child: Icon( Icons.image, ),
    // );

      // IconButton(
      //   icon: const Icon(
      //     Icons.image,
      //   ),
      //   onPressed: () {
      //     if(beginLoad==false){
      //       MypickImage(context,rendererContext.row.cells['Index']?.value);
      //     }
      //   },
      //   iconSize: 18,
      //   color: Colors.green,
      //   padding: const EdgeInsets.all(0),
      // );

  }



  @override
  void initState() {
    super.initState();
    //centerNotificationKey = CenterNotification( scaffoldKey: scaffoldMessengerKey);

    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    providerAddEditBufferProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    // AddEditMode = 2;
    getDataListAValue();

  }


  @override
  void dispose() {
    lHierarchyPropertyModel.clear();

    super.dispose();
  }

  bool checkReadOnly(PlutoRow row, PlutoCell cell) {
    return row.cells['status']!.value != 'created';
  }
  void handleOnRowChecked(PlutoGridOnRowCheckedEvent event) {
    if (event.isRow) {
      // or event.isAll
      // print('Toggled A Row.');
      // print(event.row?.cells['Index']?.value);
      // print(event.isChecked);
      //checkForDelete
      lHierarchyPropertyModel.forEach((element) {
        if(event.row?.cells['Index']?.value==element.Index){
          element.checkForDelete = event.isChecked??false;
        }
      });
    } else {
      // print('Toggled All Rows.');
      // print(stateManager.checkedRows.length);
      lHierarchyPropertyModel.forEach((element) {
        // if(event.row?.cells['Index']?.value==element.Index){
          element.checkForDelete = event.isChecked??false;
        // }
      });

    }
    lHierarchyPropertyModel.forEach((element) {print(element.Index.toString() + element.checkForDelete.toString());});
  }
  // final List<PlutoColumn> columns = <PlutoColumn>[
  //   PlutoColumn(
  //     title: 'Select',
  //     field: 'SelectedIndex',
  //     type: PlutoColumnType.text(),
  //     enableRowDrag: true,
  //     enableRowChecked: true,
  //   ),
  //   PlutoColumn(
  //     title: 'Index',
  //     field: 'Index',
  //     type: PlutoColumnType.text(),
  //     readOnly: true,
  //     // checkReadOnly: checkReadOnly,
  //     titleSpan: const TextSpan(children: [
  //       WidgetSpan(
  //           child: Icon(
  //             Icons.lock_outlined,
  //             size: 17,
  //           )),
  //       TextSpan(text: 'Index'),
  //     ]),
  //   ),
  //   PlutoColumn(
  //     title: 'Value Desc',
  //     field: 'EnTitle',
  //     type: PlutoColumnType.text(),
  //     enableEditingMode: true,
  //   ),
  //   PlutoColumn(
  //     title: 'Action',
  //     field: 'action',
  //     type: PlutoColumnType.text(),
  //     enableRowDrag: false,
  //     enableRowChecked: false,
  //     frozen: PlutoColumnFrozen.end,
  //     width: 120,
  //     minWidth: 120,
  //     renderer: (rendererContext) {
  //       return Row(
  //         children: [
  //           IconButton(
  //             icon: const Icon(
  //               Icons.add_circle,
  //             ),
  //             onPressed: () {
  //               rendererContext.stateManager.insertRows(
  //                 rendererContext.rowIdx,
  //                 [rendererContext.stateManager.getNewRow()],
  //               );
  //             },
  //             iconSize: 18,
  //             color: Colors.green,
  //             padding: const EdgeInsets.all(0),
  //           ),
  //           IconButtonWid(rendererContext)
  //
  //         ],
  //       );
  //     },
  //   ),
  //   PlutoColumn(
  //     title: 'Status',
  //     field: 'status',
  //     type: PlutoColumnType.select(<String>[
  //       'new',
  //       'edit',
  //       'saved',
  //     ]),
  //     enableEditingMode: false,
  //     frozen: PlutoColumnFrozen.end,
  //     width: 120,
  //     minWidth: 120,
  //     titleSpan: const TextSpan(children: [
  //       WidgetSpan(
  //           child: Icon(
  //             Icons.lock,
  //             size: 17,
  //           )),
  //       TextSpan(text: 'Status'),
  //     ]),
  //     renderer: (rendererContext) {
  //       Color textColor = Colors.black;
  //
  //       if (rendererContext.cell.value == 'saved') {
  //         textColor = Colors.green;
  //       } else if (rendererContext.cell.value == 'edit') {
  //         textColor = Colors.orangeAccent;
  //       } else if (rendererContext.cell.value == 'new') {
  //         textColor = Colors.blue;
  //       }
  //
  //       return Text(
  //         rendererContext.cell.value.toString(),
  //         style: TextStyle(
  //           color: textColor,
  //           fontWeight: FontWeight.bold,
  //         ),
  //       );
  //     },
  //   ),
  //
  // ];
  final List<PlutoColumnGroup> columnGroups = [];
  List<PlutoRow> rows = [];

  /// columnGroups that can group columns can be omitted.
  // final List<PlutoColumnGroup> columnGroups = [
  //   PlutoColumnGroup(title: '#', fields: ['Index'], expandedColumn: true),
  //   PlutoColumnGroup(title: 'Pro', fields: ['name', 'age']),
  //   PlutoColumnGroup(title: 'Status', children: [
  //     PlutoColumnGroup(title: 'A', fields: ['role'], expandedColumn: true),
  //     PlutoColumnGroup(title: 'Etc.', fields: ['joined', 'working_time']),
  //   ]),
  // ];

  /// [PlutoGridStateManager] has many methods and properties to dynamically manipulate the grid.
  /// You can manipulate the grid dynamically at runtime by passing this through the [onLoaded] callback.
  late final PlutoGridStateManager stateManager;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(15),
        height: MediaQuery.of(context).size.height - 200,
        width: MediaQuery.of(context).size.width - (Responsive.isDesktop(context)==true?228:0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child:
              SizedBox(
                height: 60,
                child:
                    Row(children: [
                      Padding(   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton.icon(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.white38,
                              padding: EdgeInsets.symmetric(
                                horizontal: defaultPadding * 1.5,
                                vertical: defaultPadding /
                                    (Responsive.isMobile(context) ? 2 : 1),
                              ),
                            ),
                            onPressed: () async {
                              if (beginLoad == false) {

                                // providerAddEditBufferProvider.setViewHierarchyPropertyModelAddEdit(0, HierarchyPropertyModel.fromMap(HierarchyPropertyModel.staticToJsonID()));
                                getDataListAValue();
                              }
                            },
                            icon: beginLoad == false
                                ? Icon(Icons.refresh)
                                : Icon(Icons.lock_clock),
                            label: beginLoad == false
                                ? Text("اعادة تحميل الصفحة",style: TextStyle(fontSize: 16,))
                                : Text("جاري التحميل",style: TextStyle(fontSize: 16,))
                        ),
                      ),

                      Padding(   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton.icon(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.white54,
                              padding: EdgeInsets.symmetric(
                                horizontal: defaultPadding * 1.5,
                                vertical: defaultPadding /
                                    (Responsive.isMobile(context) ? 2 : 1),
                              ),
                            ),
                            onPressed: () async {
                              if (beginLoad == false) {



                                //print(lHierarchyPropertyModel.length);

                                await Future.delayed(Duration(seconds: 1),(){
                                  providerAddEditBufferProvider.setViewHierarchyPropertyModelAddEdit(1, HierarchyPropertyModel.fromMap(HierarchyPropertyModel.staticToJsonID()));

                                });


                              }
                            },
                            icon: beginLoad == false
                                ? Icon(Icons.view_agenda)
                                : Icon(Icons.lock_clock),
                            label: beginLoad == false
                                ? Text("معاينة التسلسل الهرمي",style: TextStyle(fontSize: 16,))
                                : Text("جاري التحميل",style: TextStyle(fontSize: 16,))
                        ),
                      ),
                      

                    ],)

              ),
            ),
            Expanded(
              child:

              PlutoGrid(
                mode: PlutoGridMode.normal,
                columns: <PlutoColumn>[
                  PlutoColumn(
                    title: 'Select',
                    field: 'SelectedIndex',
                    type: PlutoColumnType.text(),
                    enableRowDrag: true,
                    enableRowChecked: true,
                  ),
                  PlutoColumn(
                    title: 'Index',
                    field: 'Index',
                    type: PlutoColumnType.text(),
                    readOnly: true,
                    // checkReadOnly: checkReadOnly,
                    titleSpan: const TextSpan(children: [
                      WidgetSpan(
                          child: Icon(
                            Icons.lock_outlined,
                            size: 17,
                          )),
                      TextSpan(text: 'Index'),
                    ]),
                  ),
                  PlutoColumn(
                    title: 'H-Index',
                    field: 'HIndex',
                    type: PlutoColumnType.text(),
                    enableEditingMode: true,
                  ),
                  PlutoColumn(
                    title: 'Value Desc',
                    field: 'EnTitle',
                    type: PlutoColumnType.text(),
                    enableEditingMode: true,
                  ),
                  PlutoColumn(
                    title: 'Value Desc Ar',
                    field: 'ArTitle',
                    type: PlutoColumnType.text(),
                    enableEditingMode: true,
                  ),
                  PlutoColumn(
                    title: 'Value Desc Kr',
                    field: 'KrTitle',
                    type: PlutoColumnType.text(),
                    enableEditingMode: true,
                  ),
                  // PlutoColumn(
                  //   title: 'Value Desc',
                  //   field: 'EnTitle',
                  //   type: PlutoColumnType.text(),
                  //   enableEditingMode: true,
                  // ),

                  PlutoColumn(
                    title: 'Action',
                    field: 'action',
                    type: PlutoColumnType.text(),
                    enableRowDrag: false,
                    enableRowChecked: false,
                    frozen: PlutoColumnFrozen.end,
                    width: 180,

                    minWidth: 180,
                    renderer: (rendererContext) {
                      return Row(
                        children: [

                          // imageProfileChange(context,rendererContext),
                          IconButtonUploadDataListByIndexWid(context,rendererContext),
                          IconButtonAddDataListByIndexWid(rendererContext),
                          IconButtonDeleteDataListByIndexWid(rendererContext)

                        ],
                      );
                    },
                  ),
                  PlutoColumn(
                    title: 'Status',
                    field: 'status',
                    type: PlutoColumnType.select(<String>[
                      'new',
                      'edit',
                      'saved',
                    ]),
                    enableEditingMode: false,
                    frozen: PlutoColumnFrozen.end,
                    width: 120,
                    minWidth: 120,
                    titleSpan: const TextSpan(children: [
                      WidgetSpan(
                          child: Icon(
                            Icons.lock,
                            size: 17,
                          )),
                      TextSpan(text: 'Status'),
                    ]),
                    renderer: (rendererContext) {
                      Color textColor = Colors.black;

                      if (rendererContext.cell.value == 'saved') {
                        textColor = Colors.green;
                      } else if (rendererContext.cell.value == 'edit') {
                        textColor = Colors.orangeAccent;
                      } else if (rendererContext.cell.value == 'new') {
                        textColor = Colors.blue;
                      }

                      return Text(
                        rendererContext.cell.value.toString(),
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),

                ],
                rows: rows,
                columnGroups: columnGroups,
                // columnGroups: columnGroups,
                onLoaded: (PlutoGridOnLoadedEvent event) {
                  event.stateManager.setSelectingMode(PlutoGridSelectingMode.cell);
                  stateManager = event.stateManager;
                  stateManager.setShowColumnFilter(false);
                },
                onChanged: (PlutoGridOnChangedEvent event) {


                  lHierarchyPropertyModel.forEach((element) {

                    if(event.row.cells['Index']?.value==element.Index && element.AddEditMode==3){
                      element.checkForUpdate = true;//event.isChecked??false;
                      element.AddEditMode=2;
                      event.row.cells['status'] = PlutoCell(value:  'edit');
                      print(event);
                      print(event.row.cells['Index']?.value);

                      // elementRos.cells['status']= PlutoCell(value:  'saved');
                    }
                  });
                },
                onRowChecked: handleOnRowChecked,
                configuration: PlutoGridConfiguration(),
                // // Add the footer widget
                // footer: Container(
                //   alignment: Alignment.center,
                //   child: ElevatedButton(
                //     onPressed: () {
                //       // Handle button press
                //       // For example, you can perform an action here
                //       print('Button pressed');
                //     },
                //     child: Text('Footer Button'),
                //   ),
                // ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton.icon(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: EdgeInsets.symmetric(
                              horizontal: defaultPadding * 1.5,
                              vertical: defaultPadding /
                                  (Responsive.isMobile(context) ? 2 : 1),
                            ),
                          ),
                          onPressed: () async {
                            if (beginLoad == false) {

                              addNewRow(1);
                            }
                          },
                          icon: beginLoad == false
                              ? Icon(Icons.add)
                              : Icon(Icons.lock_clock),
                          label: beginLoad == false
                              ? Text("اضافة جديد",style: TextStyle(fontSize: 16,))
                              : Text("جاري التحميل",style: TextStyle(fontSize: 16,))
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton.icon(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.symmetric(
                              horizontal: defaultPadding * 1.5,
                              vertical: defaultPadding /
                                  (Responsive.isMobile(context) ? 2 : 1),
                            ),
                          ),
                          onPressed: () async {
                            if (beginLoad == false) {
                              SaveDataList(lHierarchyPropertyModel);
                            }
                          },
                          icon: beginLoad == false
                              ? Icon(Icons.save)
                              : Icon(Icons.lock_clock),
                          label: beginLoad == false
                              ? Text("حفظ",style: TextStyle(fontSize: 16,))
                              : Text("جاري التحميل",style: TextStyle(fontSize: 16,))
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton.icon(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              horizontal: defaultPadding * 1.5,
                              vertical: defaultPadding /
                                  (Responsive.isMobile(context) ? 2 : 1),
                            ),
                          ),
                          onPressed: () async {
                                if(beginLoad==false) {
                                  uploadAndReadFileCSVFun();
                                }
                          },
                          icon: beginLoad == false
                              ? Icon(Icons.table_rows_rounded,color: Colors.black54)
                              : Icon(Icons.lock_clock,color: Colors.black54),
                          label: beginLoad == false
                              ? Text("رفع ملف اكسل",style: TextStyle(fontSize: 16,color: Colors.black54),)
                              : Text("جاري التحميل",style: TextStyle(fontSize: 16,color: Colors.black54),)
                        ),
                      ),


                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton.icon(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            padding: EdgeInsets.symmetric(
                              horizontal: defaultPadding * 1.5,
                              vertical: defaultPadding /
                                  (Responsive.isMobile(context) ? 2 : 1),
                            ),
                          ),
                          onPressed: () async {
                            if(beginLoad==false){
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: new Text("Alert!!"),
                                    content: new Text("هل انت متاكد"),
                                    actions: <Widget>[
                                      new   ElevatedButton(
                                        style: Styles.styleBtn,
                                        child: new Text("نعم"),
                                        onPressed: () async {
                                          Navigator.of(context).pop();
                                         DeleteDataList();
                                        },
                                      ),
                                      new   ElevatedButton(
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
                            }


                          },
                          icon: beginLoad == false
                              ? Icon(Icons.delete_forever)
                              : Icon(Icons.lock_clock),
                          label: beginLoad == false
                              ? Text("حذف",style: TextStyle(fontSize: 18,))
                              : Text("جاري التحميل",style: TextStyle(fontSize: 18,))
                        ),
                      ),



                    ],
                  )),
            ),
          ],
        ));
  }

  bool beginLoad = false;
  List<HierarchyPropertyModel> lHierarchyPropertyModel = [];
  List<SearchDynModel>? textExpr =  [];
  getDataListAValue() async {

    print(' getDataFuture()');
    beginLoad = true;
    textExpr =  [];
    lHierarchyPropertyModel.clear();

    setState(() {

    });
    try {
      final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

      // SearchDynModel sdm =   addToTextExpr(
      //   nameF:   'parentPropertyID',
      //   typeF: 'string',
      //   haveRange: false,
      //   opr1: '=',
      //   valueF1: '',//aTitlePropertyForAllAppModel.id,
      //   opr2: '',
      //   valueF2: '',
      // );
      // setState(() {
      //   textExpr!.removeWhere((element) => element.nameF == 'parentPropertyID');
      //   textExpr!.add(sdm);
      // });
      //List<HierarchyPropertyModel>? lHierarchyPropertyModeltmp = await dataBaseProvider() .getHierarchyPropertyModelServiceFutureList( myUsersApp_Provider.userApp.token.toString(), 0, 200, '', textExpr);

      final mres = await dataBaseProvider().getHierarchyPropertyModelServiceFutureListDynSerch('\"Index\" ASC ', 0, 2000, '', textExpr, myUsersApp_Provider.userApp.token.toString());
      List<HierarchyPropertyModel>? lHierarchyPropertyModeltmp  = mres["lu"];

      //lHierarchyPropertyModel = (await dataBaseProvider().getHierarchyPropertyModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<HierarchyPropertyModel>();
      if (lHierarchyPropertyModeltmp != null) {
        // lHierarchyPropertyModel = lHierarchyPropertyModeltmp;
        print(lHierarchyPropertyModel.length);
        lHierarchyPropertyModeltmp.sort((a, b) => a.Index!.compareTo(b.Index!));
        lHierarchyPropertyModeltmp.forEach((element) {
          element.AddEditMode = 3;
        });
        //

        providerAddEditBufferProvider.setMax_HierarchyPropertyModel(1);
        lHierarchyPropertyModel = [];
        providerAddEditBufferProvider.setListHierarchyPropertyModel(lHierarchyPropertyModeltmp);
        buildRowPultoGrid(lHierarchyPropertyModeltmp);
      } else {
        lHierarchyPropertyModel = [];
        buildRowPultoGrid([]);
        providerAddEditBufferProvider.setMax_HierarchyPropertyModel(1);
      }

      beginLoad = false;
      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }
//   ResortHier(){
//     int i =0;
//     int l1=0;//1000
//     int l2=0;//1000
//     int l3=0;//1000
//     int MaxHI1 = 1000000000;
//     int TopUpMax1=0;
//     int MaxHI2 = 1000000;
//     int TopUpMax2=0;
//     int maxHI3 = 1000;
//     int TopUpMax3=0;
//     lHierarchyPropertyModel.forEach((element) {
//       int hi= int.parse(element.HIndex.toString().trim());
//
//       switch (hi){
//         case 1:{
//           l1+=1;
//           l2=0;//1000
//
//           int l1hi = l1*MaxHI2;
//           element.HIndex= (MaxHI1+l1hi).toString();
//           TopUpMax1=MaxHI1+l1hi;
//           break;
//         }
//         case 2:{
//           l2+=1;
//           l3=0;//1000
//           int l2hi = l2*maxHI3;
//           element.HIndex= (TopUpMax1+l2hi).toString();
//           TopUpMax2=TopUpMax1+l2hi;
//           break;
//         }
//         case 3:{
//           l3+=1;
//           element.HIndex= (TopUpMax2+l3).toString();
//           TopUpMax3=TopUpMax2+l3;
//           break;
//         }
//         default:
//           print('choose a different number!');
//       }
//     });
//
//     print('l1 = $l1');
//     print('l2 = $l2');
//     print('l3 = $l3');
//     stateManager.rows.forEach((element) {
//
//       lHierarchyPropertyModel.forEach((elementAV) async {
//         if(elementAV.Index == element.toJson()['Index']){
//           elementAV.AddEditMode=2 ;
//           element.cells['status'] = PlutoCell(value:  'edit');
//           element.cells['HIndex']!.value = elementAV.HIndex;
//         }
// //stateManager.rows
//       });
//     });
//     setState(() {
//
//     });
//
//   }

  buildRowPultoGrid(    List<HierarchyPropertyModel> lHierarchyPropertyModelloc) {
    final int lastIndex = stateManager.refColumns.originalList.length;
    if(lHierarchyPropertyModelloc.length == 0 && lHierarchyPropertyModel.length==0){
      stateManager.rows.clear();
      return;
    }
    lHierarchyPropertyModelloc.forEach((element) {
      // stateManager.appendNewRows();
      stateManager.appendRows([
        PlutoRow(
          checked: false,
          cells: {
            'SelectedIndex':PlutoCell(value: false),
            'Index': PlutoCell(value: element.Index),
            'HIndex': PlutoCell(value: element.HIndex),
            'EnTitle': PlutoCell(value: element.EnTitle),
            'ArTitle': PlutoCell(value: element.ArTitle),
            'KrTitle': PlutoCell(value: element.KrTitle),
            'status': PlutoCell(value: element.AddEditMode==1?'new':'saved'),
            'action': PlutoCell(value: ''),
          },


        )
      ]);

      lHierarchyPropertyModel.add(element);
      // rows.add(PlutoRow(
      //   cells: {
      //     'Index': PlutoCell(value: element.Index),
      //     'EnTitle': PlutoCell(value: element.EnTitle),
      //   },
      // ));
    });


    if (lHierarchyPropertyModelloc.length > 0) {

      providerAddEditBufferProvider.setMax_HierarchyPropertyModel(lHierarchyPropertyModel.last.Index! + 1);
    }else{
      providerAddEditBufferProvider.setMax_HierarchyPropertyModel(1);
    }
// 'HIndex': PlutoCell(value: element.HIndex),
    columnGroups.addAll([
      PlutoColumnGroup(title: 'Properties', fields: ['index','HIndex', 'EnTitle', 'ArTitle', 'KrTitle']),
      PlutoColumnGroup(
        title: 'Status',
        fields: ['status'],
        expandedColumn: true,
      ),
    ]);

    setState(() {});
    /*
     final List<PlutoRow> rows = [ ];
    PlutoRow(
      cells: {
        'Index': PlutoCell(value: 'Index'),
        'EnTitle': PlutoCell(value: 'EnTitle'),
      },
    ),

     */
  }

  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();

  SaveDataList(   List<HierarchyPropertyModel>  lHierarchyPropertyModelloc) async {
    try {
      beginLoad = true;

      setState(() {});

      stateManager.rows.forEach((element) {

        lHierarchyPropertyModelloc.forEach((elementAV) async {
          if(elementAV.Index == element.toJson()['Index']){
            elementAV.HIndex = element.toJson()['HIndex'];
            elementAV.EnTitle = element.toJson()['EnTitle'];
            elementAV.ArTitle = element.toJson()['ArTitle'];
            elementAV.KrTitle = element.toJson()['KrTitle'];
            elementAV.FT = elementAV.EnTitle.toString() + " " +elementAV.ArTitle.toString() + " " +elementAV.KrTitle.toString() ;
            //beginLoad = true;
          }
//stateManager.rows
        });
      });


      int StepSave=0;
      for(int i=0;i<=12;++i){
        print(StepSave);
        await Future.delayed(const Duration(seconds: 3), ()  {

          StepSave+=100;

        });
        print(StepSave);
        lHierarchyPropertyModelloc.forEach((element) async {
          if(element.AddEditMode == 1  && element.Index! <=StepSave) {

            element.AddEditMode =3;
            String id = await basicInfo.addAnyDocWithRetFun(
                HierarchyPropertyModel.staticNameCollection(),
                element.toJson(),
                myUsersApp_Provider.userApp.token.toString(),
                [],
                context,
                2
            );
            element.id =id;

            stateManager.rows.forEach((elementRos) {
              if(element.Index == elementRos.toJson()['Index']){
                print(elementRos.toJson()['status']);
                elementRos.cells['status'] = PlutoCell(value:  'saved');
              }
            });
            setState(() {});
            // stateManager.rows.
          } else
          if(element.AddEditMode ==2   && element.Index! <=StepSave){

            element.checkForUpdate=false;
            element.AddEditMode =3;
            await basicInfo.updateDocFun(
                HierarchyPropertyModel.staticNameCollection(),
                element.id.toString(),
                element.toJson(),
                myUsersApp_Provider.userApp.token.toString(),
                context,
                2
            );
            element.checkForUpdate=false;
            stateManager.rows.forEach((elementRos) {
              if(element.Index == elementRos.toJson()['Index']){
                print(elementRos.toJson()['status']);
                elementRos.cells['status'] = PlutoCell(value:  'saved');
              }
            });
            setState(() {});
          }
        });
      }

      beginLoad = false;

      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }

  DeleteDataList(   ) async {
    try {


      beginLoad = true;
      setState(() {});

      print(lHierarchyPropertyModel.length);
      lHierarchyPropertyModel.forEach((element) async {
        if(element.checkForDelete==true){


          if (element.AddEditMode == 1) {
            //stateManager.rows.where((elementSt) => elementSt.toJson()['Index']==element.Index)
            // stateManager.rows.removeWhere((elementSt) => elementSt.toJson()['Index']==element.Index);
            // lHierarchyPropertyModel.removeWhere((elementInd) => elementInd.Index==element.Index);
          } else {
            await basicInfo.deleteDocFun(
                HierarchyPropertyModel.staticNameCollection(),
                element.id.toString(),
                myUsersApp_Provider.userApp.token.toString(),
                [],
                context,
              2
            );
            // stateManager.removeRows(stateManager.rows.where((elementSt) => elementSt.toJson()['Index']==element.Index).toList());
            // lHierarchyPropertyModel.removeWhere((elementInd) => elementInd.Index==element.Index);
          }

        }

      });
      List<HierarchyPropertyModel> lHierarchyPropertyModelloc =    lHierarchyPropertyModel.where((element)  =>element.checkForDelete==true).toList();

      lHierarchyPropertyModelloc.forEach((element) {
        print('please check 2');
        print(element.Index.toString() + "  " +element.checkForDelete.toString());
        print(stateManager.rows.firstWhere((elementSt) => elementSt.toJson()['Index']==element.Index).toJson()['Index']);
        stateManager.removeRows(stateManager.rows.where((elementSt) => elementSt.toJson()['Index']==element.Index).toList());

        print('please check');
      });

      lHierarchyPropertyModel.removeWhere((element)  =>element.checkForDelete==true);
      print(lHierarchyPropertyModel.length);
      lHierarchyPropertyModel.forEach((element) {print(element.Index.toString() + element.checkForDelete.toString());});
      if(lHierarchyPropertyModel.length==0){
        providerAddEditBufferProvider.setMax_HierarchyPropertyModel(1);
      }else{
        providerAddEditBufferProvider.setMax_HierarchyPropertyModel(lHierarchyPropertyModel.last.Index! + 1);
      }
      beginLoad = false;
      setState(() {});

    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      setState(() {});
    }
  }

  DeleteDataListByIndex(  int indexForDelete ) async {
    try {


      beginLoad = true;
      setState(() {});

      print(lHierarchyPropertyModel.length);
      lHierarchyPropertyModel.forEach((element) async {
        if(element.Index==indexForDelete){


          if (element.AddEditMode == 1) {

          } else {
            await basicInfo.deleteDocFun(
                HierarchyPropertyModel.staticNameCollection(),
                element.id.toString(),
                myUsersApp_Provider.userApp.token.toString(),
                [],
                context,
                2
            );
          }

        }

      });
      List<HierarchyPropertyModel> lHierarchyPropertyModelloc =    lHierarchyPropertyModel.where((element)  =>element.Index==indexForDelete).toList();

      lHierarchyPropertyModelloc.forEach((element) {
        stateManager.removeRows(stateManager.rows.where((elementSt) => elementSt.toJson()['Index']==element.Index).toList());
      });

      lHierarchyPropertyModel.removeWhere((element)  =>element.Index==indexForDelete);
      if(lHierarchyPropertyModel.length==0){
        providerAddEditBufferProvider.setMax_HierarchyPropertyModel(1);
      }else{
        providerAddEditBufferProvider.setMax_HierarchyPropertyModel(lHierarchyPropertyModel.last.Index! + 1);
      }
      beginLoad = false;
      setState(() {});

    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      setState(() {});
    }
  }

  String csvFilePath = '';
  List<String> csvData = [];

  void uploadCSVFile(File csvFile) {
    setState(() {
      csvFilePath = csvFile.path;
    });

    readCSVFile(csvFilePath);
  }

  void readCSVFile(String csvFilePath) async {
    final File csvFile = File(csvFilePath);
    final lines = await csvFile.readAsLines();//


      csvData = lines;


      // int k=1;
    csvData.forEach((element) {
      List<String> contentLine =  element.split(',');
      print(contentLine[1]??'null');
      if(contentLine[1].isNotEmpty){
        HierarchyPropertyModel hierarchyPropertyModel = new HierarchyPropertyModel.fromMapID(  '', HierarchyPropertyModel.staticToJsonID());

        hierarchyPropertyModel.Index = providerAddEditBufferProvider.Max_HierarchyPropertyModel;
        hierarchyPropertyModel.AddEditMode = 1;
        hierarchyPropertyModel.EnTitle = contentLine[0]??'null';
        hierarchyPropertyModel.ArTitle = contentLine[1]??'null';
        hierarchyPropertyModel.KrTitle = contentLine[2]??'null';
        hierarchyPropertyModel.HIndex =contentLine[3]??'null';
        hierarchyPropertyModel.LCD = DateTime.now();



        buildRowPultoGrid([hierarchyPropertyModel]);
      }


    });



    beginLoad =false;
    setState(() {});
  }



  uploadAndReadFileCSVFun() async {

     csvFilePath = '';
     csvData = [];
     beginLoad = true;
     setState(() {});
     try{
       final directory = await getApplicationDocumentsDirectory();
       final file = await filePiker.FilePicker.platform.pickFiles(
         type: filePiker.FileType.custom,
         allowedExtensions: ['csv'],
       );

       if (file != null) {
         final File csvFile = File(file.files.single.path.toString());
         uploadCSVFile(csvFile);
       }else{
         csvFilePath = '';
         csvData = [];
         beginLoad = false;
         setState(() {});
       }
     }catch(exp){
       csvFilePath = '';
       csvData = [];
       beginLoad = false;
       setState(() {});
     }

  }

  int km=1000;
  void addNewRow(int i) {
    print('hay hay');
    List<HierarchyPropertyModel> LHierarchyPropertyModeltmpLoc=[];
    if(i>1){

      for(int j=0;j<i;++j){
        HierarchyPropertyModel hierarchyPropertyModel = new HierarchyPropertyModel.fromMapID(  '', HierarchyPropertyModel.staticToJsonID());

        hierarchyPropertyModel.Index =j+1;
        hierarchyPropertyModel.EnTitle = j==0?  (1000).toString()  :   (5000*j).toString()  ;
        hierarchyPropertyModel.ArTitle = j==0?  (1000).toString()  :   (5000*j).toString()  ;
        hierarchyPropertyModel.KrTitle = j==0?  (1000).toString()  :   (5000*j).toString()  ;
        hierarchyPropertyModel.AddEditMode = 1;
        hierarchyPropertyModel.OtherVal = '';
        hierarchyPropertyModel.LCD = DateTime.now();
        LHierarchyPropertyModeltmpLoc.add(hierarchyPropertyModel);
      }
      HierarchyPropertyModel hierarchyPropertyModel = new HierarchyPropertyModel.fromMapID(  '', HierarchyPropertyModel.staticToJsonID());
      hierarchyPropertyModel.Index =41;

      hierarchyPropertyModel.EnTitle = (200000).toString()  ;
      hierarchyPropertyModel.ArTitle = (200000).toString()  ;
      hierarchyPropertyModel.KrTitle = (200000).toString()  ;
      hierarchyPropertyModel.AddEditMode = 1;
      hierarchyPropertyModel.OtherVal = '';
      hierarchyPropertyModel.LCD = DateTime.now();
      LHierarchyPropertyModeltmpLoc.add(hierarchyPropertyModel);
      HierarchyPropertyModel hierarchyPropertyModel2 = new HierarchyPropertyModel.fromMapID(  '', HierarchyPropertyModel.staticToJsonID());
      hierarchyPropertyModel2.Index =41;

      hierarchyPropertyModel.EnTitle = (200000).toString()  ;
      hierarchyPropertyModel.ArTitle = (200000).toString()  ;
      hierarchyPropertyModel.KrTitle = (200000).toString()  ;
      hierarchyPropertyModel2.AddEditMode = 1;
      LHierarchyPropertyModeltmpLoc.add(hierarchyPropertyModel2);
    }else{
      HierarchyPropertyModel hierarchyPropertyModel = new HierarchyPropertyModel.fromMapID(  '', HierarchyPropertyModel.staticToJsonID());

      hierarchyPropertyModel.Index =providerAddEditBufferProvider.Max_HierarchyPropertyModel;
      hierarchyPropertyModel.AddEditMode = 1;
      hierarchyPropertyModel.HIndex =providerAddEditBufferProvider.Max_HierarchyPropertyModel.toString();
      hierarchyPropertyModel.LCD = DateTime.now();
      LHierarchyPropertyModeltmpLoc.add(hierarchyPropertyModel);
    }

    buildRowPultoGrid(LHierarchyPropertyModeltmpLoc);
  }
  void addNewRowWithIndex(int i,PlutoColumnRendererContext rendererContext) {
    print('hay hay');
    print(i);
      HierarchyPropertyModel hierarchyPropertyModel = new HierarchyPropertyModel.fromMapID(  '', HierarchyPropertyModel.staticToJsonID());

    hierarchyPropertyModel.AddEditMode = 1;
    hierarchyPropertyModel.Index  = i+1;
    hierarchyPropertyModel.EnTitle = (i+1).toString();
    hierarchyPropertyModel.ArTitle = '';
    hierarchyPropertyModel.KrTitle = '';
    hierarchyPropertyModel.HIndex  = (i+1).toString();
    hierarchyPropertyModel.LCD = DateTime.now();


    lHierarchyPropertyModel.forEach((element) {
      if(element.Index! >i){
        element.AddEditMode=2;


        stateManager.rows.forEach((elementRos) {
          if(element.Index == elementRos.toJson()['Index']){
            if(elementRos.cells['status']!.value.toString()=='new'){
            }else{
               elementRos.cells['status'] = PlutoCell(value:  'edit');
            }
          }
        });
        element.Index  =element.Index! +1;
      }
    });
    stateManager.rows.forEach((elementRos) {
      if(elementRos.toJson()['Index'] >i){
          elementRos.cells['Index']!.value =  elementRos.cells['Index']!.value  +1;
      }
    });
    rendererContext.stateManager.insertRows(
      rendererContext.rowIdx+1,
      [  PlutoRow(
        checked: false,
        cells: {
          'SelectedIndex':PlutoCell(value: false),
          'Index': PlutoCell(value: hierarchyPropertyModel.Index),
          'HIndex': PlutoCell(value: hierarchyPropertyModel.HIndex),
          'EnTitle': PlutoCell(value: hierarchyPropertyModel.EnTitle),
          'ArTitle': PlutoCell(value: hierarchyPropertyModel.ArTitle),
          'KrTitle': PlutoCell(value: hierarchyPropertyModel.KrTitle),
          'status': PlutoCell(value: hierarchyPropertyModel.AddEditMode==1?'new':'saved'),
          'action': PlutoCell(value: ''),
        },


      )],
    );
    lHierarchyPropertyModel.insert(rendererContext.rowIdx+1,hierarchyPropertyModel);
    if (lHierarchyPropertyModel.length > 0) {
      providerAddEditBufferProvider.setMax_HierarchyPropertyModel(lHierarchyPropertyModel.last.Index! + 1);
    }else{
      providerAddEditBufferProvider.setMax_HierarchyPropertyModel(1);
    }
    columnGroups.addAll([
      PlutoColumnGroup(title: 'Properties', fields: ['index', 'HIndex','EnTitle', 'ArTitle', 'KrTitle']),
      PlutoColumnGroup(
        title: 'Status',
        fields: ['status'],
        expandedColumn: true,
      ),
    ]);
    setState(() {});
  }



  Widget imageViewWidChange(BuildContext context, int Index) {
    return GestureDetector(
      onTap: () async {
        editInfo==true?
        showSnackBar(context, 'توجد عملية تحديث غير منتهية')
            :
        MypickImage(context,Index);
      },
      child:
      Container(
        alignment: Alignment.center,
        height: 64,
        width: 64,
        child:
        editInfo==true?
        CircleAvatar(
          backgroundColor: Colors.white,
          radius: 40,
          child:

          CircleAvatar(
            backgroundColor: Colors.grey,
            radius: 39,


            backgroundImage: Image.asset("assets/loader.gif").image,
          )
          ,
        )

            :
        CircleAvatar(
          backgroundColor: Colors.white,
          radius: 40,
          child:


          CircleAvatar(
            backgroundColor: Colors.grey,
            radius: 39,


            backgroundImage:

            lHierarchyPropertyModel.firstWhere((element) => element.Index==Index).AddEditMode==1?
            _photo != null?
            Image.file( _photo!).image
                :
            Image.asset("assets/icons/gallery.png").image
                :
            lHierarchyPropertyModel.firstWhere((element) => element.Index==Index).ImagePath!=null ?
            Image.network(
              '${firebaseUploadPublicUrl(lHierarchyPropertyModel.firstWhere((element) => element.Index==Index).ImagePath!['filename'].toString())}',
              loadingBuilder: (BuildContext context, Widget child,
                  ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
              fit: BoxFit.fitHeight,
              errorBuilder: (context, exception, stackTrack) => Icon(
                Icons.error,
                size: 32,
              ),
              height: 114,
              width: 114,
              // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
              headers: {
                'Content-Type': 'application/json; charset=UTF-8',
                'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
              },



            ).image
                :
            Image.asset("assets/icons/gallery.png").image,
          )

          ,
        )

      ),
    );
  }


  File? _photo;
  final picker = ImagePicker();
  //IconButtonUploadDataListByIndexWid
  Future MypickImage(BuildContext context, int Index) async {
    print('up up');
    print(Index);
    //aValuePropertyForEditImage =
       // lHierarchyPropertyModel.firstWhere((element) => element.Index==Index);
    final ImagePicker _picker = ImagePicker();
    final pickedFile=
    await picker.pickImage(source: ImageSource.gallery);
    // final pickedFile = await picker.getImage(source: ImageSource.camera);

    setState(() {
      if (pickedFile != null) {
        _photo = File(pickedFile.path);
        if(lHierarchyPropertyModel.firstWhere((element) => element.Index==Index).AddEditMode==1){
          print('ready for add');
        }else{
          uploadFile(context,Index);
        }

      } else {
        print('No image selected.');
      }
    });
    //.buffer.asUint8List()
    //   uploadImageToFirebase(context);
    //
  }

  bool editInfo = false;
  Future uploadFile(BuildContext context,int Index) async {
    if (_photo == null) return;

    print('we in');
    setState(() {
      editInfo=true;
    });

    String Filename = pathF.basename(_photo!.path);

    var FileMIME = lookupMimeType(
        Filename); //_photo.absolute;// await controller1.getFileMIME(event);
    var FileSize = await _photo!.length();
    var FileData = await _photo!.readAsBytes();
    var FileUrl = _photo!.path;
    var custom_length_id = nanoid(10);

    // print(FileMIME);
    // print(FileSize);
    // // print(FileData);
    // print(FileUrl);
    // print(custom_length_id);
    var fileType = FileMIME!.split('/')[0];
    myimage.Image? image = await myimage.decodeImage(FileData);
    myimage.Image thumbnail = myimage.copyResize( image!, width: 128, height: 128);

//// Encode the thumbnail as a JPEG file
    List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

    MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
    String headerB64 = uint8ListTob64(FileData);
    String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);
    Filename = (custom_length_id + Filename);
    if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
      // if(mounted){}
      //  aValuePropertyForEditImage.ImagePath
      bool retAvatar =   await mDbBasicInfoFun.setReplaceOnceImageFun(
          HierarchyPropertyModel.staticNameCollection(),
          lHierarchyPropertyModel.firstWhere((element) => element.Index==Index).id.toString(),
          // {"urlImageAvatar": Filename},
          {'ImagePath':
                        { "filename": Filename,
                          "mime": FileMIME,
                          "filesize": FileSize,
                        }
            },
          myUsersApp_Provider.userApp.token.toString(),
          'ImagePath',
          { "blop": headerB64,
            "blopthumbnail": thumbnailDataU8HeaderB64,
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          },

          context
      );

      print(retAvatar);
      if(retAvatar==true){

        lHierarchyPropertyModel.firstWhere((element) => element.Index==Index).ImagePath = { "filename": Filename,
          "mime": FileMIME,
          "filesize": FileSize,
        };

      }
      setState(() {
        editInfo=false;
      });
    }

  }

}


