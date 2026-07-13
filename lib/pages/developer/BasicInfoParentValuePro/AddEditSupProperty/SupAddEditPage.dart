import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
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
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;
import 'package:nanoid/nanoid.dart';
import 'package:flutter/services.dart';

import 'ClipboardExample.dart';

/// PlutoGrid Example
//
/// For more examples, go to the demo web link on the github below.
class ListSubAddEditPage extends StatefulWidget {
  const ListSubAddEditPage({Key? key}) : super(key: key);

  @override
  State<ListSubAddEditPage> createState() => _ListSubAddEditPageState();
}

class _ListSubAddEditPageState extends State<ListSubAddEditPage> {
  late ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel;

  int AddEditMode = 0;

  bool isNotHaveImage = false;
  var task;

  bool beginSave = false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider providerAddEditBufferProvider;

  // GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
  // GlobalKey<ScaffoldMessengerState>();
  // late CenterNotification centerNotificationKey;
  Widget IconButtonDeleteDataListByIndexWid(
      PlutoColumnRendererContext rendererContext) {
    return IconButton(
      icon: const Icon(
        Icons.remove_circle_outlined,
      ),
      onPressed: () {
        // print( rendererContext.row.cells['Index']?.value);
        // DeleteDataListByIndex(rendererContext.row.cells['Index']?.value);
        // rendererContext.stateManager.removeRows([rendererContext.row]);
        //
        //
        if (beginLoad == false) {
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
                      Navigator.of(context).pop();
                      DeleteDataListByIndex(
                          rendererContext.row.cells['Index']?.value);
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
        }
      },
      iconSize: 18,
      color: Colors.red,
      padding: const EdgeInsets.all(0),
    );
  }

  Widget IconButtonAddDataListByIndexWid(
      PlutoColumnRendererContext rendererContext) {
    return IconButton(
      icon: const Icon(
        Icons.add_circle,
      ),
      onPressed: () {
        if (beginLoad == false) {
          addNewRowWithIndex(
              rendererContext.row.cells['Index']?.value, rendererContext);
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

  Widget IconButtonUploadDataListByIndexWid(
      BuildContext context, PlutoColumnRendererContext rendererContext) {
    //print(lAValuePropertyForAllAppModel.firstWhere((element) => element.Index==Index).AddEditMode);

    // print(rendererContext.rowIdx);
    // print(rendererContext.row.cells['Index']?.value);
    return imageViewWidChange(
        context, rendererContext.row.cells['Index']?.value);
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

    final provider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    aTitlePropertyForAllAppModel = provider.aTitlePropertyForAllAppModel;
    providerAddEditBufferProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    AddEditMode = 2;
    getDataListAValue();
  }

  @override
  void dispose() {
    lAValuePropertyForAllAppModel.clear();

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
      lAValuePropertyForAllAppModel.forEach((element) {
        if (event.row?.cells['Index']?.value == element.Index) {
          element.checkForDelete = event.isChecked ?? false;
        }
      });
    } else {
      // print('Toggled All Rows.');
      // print(stateManager.checkedRows.length);
      lAValuePropertyForAllAppModel.forEach((element) {
        // if(event.row?.cells['Index']?.value==element.Index){
        element.checkForDelete = event.isChecked ?? false;
        // }
      });
    }
    lAValuePropertyForAllAppModel.forEach((element) {
      print(element.Index.toString() + element.checkForDelete.toString());
    });
  }

  final List<PlutoColumnGroup> columnGroups = [];
  List<PlutoRow> rows = [];

  /// [PlutoGridStateManager] has many methods and properties to dynamically manipulate the grid.
  /// You can manipulate the grid dynamically at runtime by passing this through the [onLoaded] callback.
  late final PlutoGridStateManager stateManager;

  bool viweModeSort = false;
  bool HaveReorder = false;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(15),
        height: MediaQuery.of(context).size.height - 200,
        width: MediaQuery.of(context).size.width -
            (Responsive.isDesktop(context) == true ? 228 : 0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(
                height: 60,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 40,
                    child: CircleAvatar(
                        backgroundColor: Colors.black54,
                        radius: 39,
                        //  backgroundImage: aTitlePropertyForAllAppModel.ATitlePropertyLogo != null
                        child: aTitlePropertyForAllAppModel
                                    .ATitlePropertyLogo !=
                                null
                            ? ClipOval(
                                child: Image.network(
                                '${firebaseUploadPublicUrl(aTitlePropertyForAllAppModel.ATitlePropertyLogo!['filename'].toString())}',
                                loadingBuilder: (BuildContext context,
                                    Widget child,
                                    ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                    ),
                                  );
                                },
                                fit: BoxFit.fill,
                                errorBuilder:
                                    (context, exception, stackTrack) => Icon(
                                  Icons.error,
                                  size: 32,
                                ),
                                height: 40,
                                width: 40,
                                // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                headers: {
                                  'Content-Type':
                                      'application/json; charset=UTF-8',
                                  'x-auth-token': myUsersApp_Provider
                                      .userApp.token
                                      .toString(),
                                },
                              ))
                            : Image.asset("assets/icons/gallery.png")),
                  ),
                  title: Text(
                    aTitlePropertyForAllAppModel.ATitleProperty.toString(),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  trailing: Padding(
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
                            providerAddEditBufferProvider
                                .setViewATitlePropertyForAllAppModelAddEdit(
                                    0,
                                    ATitlePropertyForAllAppModel.fromMap(
                                        ATitlePropertyForAllAppModel
                                            .staticToJsonID()));
                          }
                        },
                        icon: beginLoad == false
                            ? Icon(Icons.arrow_back_ios_sharp)
                            : Icon(Icons.refresh),
                        label: beginLoad == false
                            ? Text("رجوع للصفحة السابقة",
                                style: TextStyle(
                                  fontSize: 16,
                                ))
                            : Text("جاري التحميل",
                                style: TextStyle(
                                  fontSize: 16,
                                ))),
                  ),
                ),
              ),
            ),
            Expanded(
              child: viweModeSort == false
                  ? PlutoGrid(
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
                          title: 'Value Desc',
                          field: 'AValueDescp',
                          type: PlutoColumnType.text(),
                          enableEditingMode: true,
                        ),
                        PlutoColumn(
                          title: 'Value Desc Ar',
                          field: 'AValueDescpAr',
                          type: PlutoColumnType.text(),
                          enableEditingMode: true,
                        ),
                        PlutoColumn(
                          title: 'keyword AVlaue',
                          field: 'keywordAVlaue',
                          type: PlutoColumnType.text(),
                          enableEditingMode: true,
                        ),
                        // PlutoColumn(
                        //   title: 'Value Desc Kr',
                        //   field: 'AValueDescpKr',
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
                                IconButtonUploadDataListByIndexWid(
                                    context, rendererContext),
                                IconButtonAddDataListByIndexWid(
                                    rendererContext),
                                IconButtonDeleteDataListByIndexWid(
                                    rendererContext)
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
                        try {
                          event.stateManager
                              .setSelectingMode(PlutoGridSelectingMode.cell);
                          stateManager = event.stateManager;
                          stateManager.setShowColumnFilter(false);
                        } catch (exp) {
                          print(exp.toString());
                        }
                      },
                      onChanged: (PlutoGridOnChangedEvent event) {
                        lAValuePropertyForAllAppModel.forEach((element) {
                          if (event.row.cells['Index']?.value ==
                                  element.Index &&
                              element.AddEditMode != 1) {
                            element.checkForUpdate =
                                true; //event.isChecked??false;
                            element.AddEditMode = 2;
                            event.row.cells['status'] =
                                PlutoCell(value: 'edit');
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
                    )
                  : ReorderableListView(
                      children: [
                        for (int i = 0;
                            i < lAValuePropertyForAllAppModel.length;
                            i++)
                          ListTile(
                            key: ValueKey(lAValuePropertyForAllAppModel[i]
                                .id
                                .toString()), // Key to identify each item
                            title: Text(lAValuePropertyForAllAppModel[i]
                                .AValueDescpAr
                                .toString()),
                            trailing: Icon(Icons.drag_handle),
                          ),
                      ],
                      onReorder: (oldIndex, newIndex) {
                        setState(() {
                          HaveReorder = true;
                          if (newIndex > oldIndex) {
                            newIndex -= 1;
                          }
                          // int indOld=lAValuePropertyForAllAppModel[oldIndex].Index!;
                          // int indNew=lAValuePropertyForAllAppModel[newIndex].Index!;
                          // lAValuePropertyForAllAppModel[oldIndex].Index = indNew;
                          // lAValuePropertyForAllAppModel[newIndex].Index = indOld;

                          final item =
                              lAValuePropertyForAllAppModel.removeAt(oldIndex);
                          lAValuePropertyForAllAppModel.insert(newIndex, item);
                        });
                      },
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
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                                : Icon(Icons.refresh),
                            label: beginLoad == false
                                ? Text("اضافة جديد",
                                    style: TextStyle(
                                      fontSize: 16,
                                    ))
                                : Text("جاري التحميل",
                                    style: TextStyle(
                                      fontSize: 16,
                                    ))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                                SaveDataList(lAValuePropertyForAllAppModel);
                              }
                            },
                            icon: beginLoad == false
                                ? Icon(Icons.save)
                                : Icon(Icons.refresh),
                            label: beginLoad == false
                                ? Text("حفظ",
                                    style: TextStyle(
                                      fontSize: 16,
                                    ))
                                : Text("جاري التحميل",
                                    style: TextStyle(
                                      fontSize: 16,
                                    ))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                              if (beginLoad == false) {
                                uploadAndReadFileCSVFun();
                              }
                            },
                            icon: beginLoad == false
                                ? Icon(Icons.file_present_sharp,
                                    color: Colors.black54)
                                : Icon(Icons.refresh, color: Colors.black54),
                            label: beginLoad == false
                                ? Text(
                                    "رفع ملف اكسل",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black54),
                                  )
                                : Text(
                                    "جاري التحميل",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black54),
                                  )),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                              if (beginLoad == false) {
                                setState(() {
                                  viweModeSort = !viweModeSort;
                                });
                                if (viweModeSort == true) {
                                  HaveReorder =
                                      false; //اذا كان انتقال جديد يصفر المؤشر
                                }
                                if (viweModeSort == false) {
                                  if (HaveReorder == true) {
                                    int jj = 1;
                                    lAValuePropertyForAllAppModel
                                        .forEach((action) async {
                                      print(action.Index.toString() +
                                          " : " +
                                          action.AValueDescpAr.toString());
                                      action.Index = jj;
                                      jj++;
                                      await basicInfo.updateDocFun(
                                          AValuePropertyForAllAppModel
                                              .staticNameCollection(),
                                          action.id.toString(),
                                          action.toJson(),
                                          myUsersApp_Provider.userApp.token
                                              .toString(),
                                          context,
                                          2);
                                    });

                                    providerAddEditBufferProvider
                                        .setViewATitlePropertyForAllAppModelAddEdit(
                                            0,
                                            ATitlePropertyForAllAppModel
                                                .fromMap(
                                                    ATitlePropertyForAllAppModel
                                                        .staticToJsonID()));
                                    // Future.delayed(Duration(milliseconds: 500),(){
                                    //   // providerAddEditBufferProvider.setViewATitlePropertyForAllAppModelAddEdit(0, ATitlePropertyForAllAppModel.fromMap(ATitlePropertyForAllAppModel.staticToJsonID()));
                                    //   //aTitlePropertyForAllAppModel
                                    //   AValuePropertyForAllAppModel aValuePropertyForAllAppModel= new AValuePropertyForAllAppModel.fromMapID('', AValuePropertyForAllAppModel.staticToJsonID());
                                    //   aValuePropertyForAllAppModel.parentPropertyID = aTitlePropertyForAllAppModel.id;
                                    //
                                    //   final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                                    //   aValuePropertyForAllAppModel.Index = providerAddEditBufferProvider.Max_AValuePropertyForAllAppModel;
                                    //
                                    //   providerAddEditBufferProvider.setViewATitleWithValuePropertyForAllAppModelAddEdit(3, aTitlePropertyForAllAppModel,aValuePropertyForAllAppModel);
                                    //
                                    // });
                                    //

                                    // getDataListAValue();
                                    // getDataListAValue();
                                  }
                                  // getDataListAValue();
                                  // buildRowPultoGrid(lAValuePropertyForAllAppModel);
                                  //يجب ان تكون هناك عملية حفظ للتغيير واعادة جلب واعادة عرض
                                }

                                // uploadAndReadFileCSVFun();
                              }
                            },
                            icon: beginLoad == false
                                ? Icon(Icons.table_rows_rounded,
                                    color: Colors.black54)
                                : Icon(Icons.refresh, color: Colors.black54),
                            label: beginLoad == false
                                ? Text(
                                    "اعادة ترتيب",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black54),
                                  )
                                : Text(
                                    "جاري التحميل",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black54),
                                  )),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                              // await  readClipboard();
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => ClipboardExample(),
                                ),
                              );
                            },
                            icon: beginLoad == false
                                ? Icon(Icons.table_rows_rounded,
                                    color: Colors.black54)
                                : Icon(Icons.refresh, color: Colors.black54),
                            label: beginLoad == false
                                ? Text(
                                    "Copy/Paste",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black54),
                                  )
                                : Text(
                                    "جاري التحميل",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black54),
                                  )),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                              if (beginLoad == false) {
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
                                            Navigator.of(context).pop();
                                            DeleteDataList();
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
                              }
                            },
                            icon: beginLoad == false
                                ? Icon(Icons.delete_forever)
                                : Icon(Icons.refresh),
                            label: beginLoad == false
                                ? Text("حذف",
                                    style: TextStyle(
                                      fontSize: 18,
                                    ))
                                : Text("جاري التحميل",
                                    style: TextStyle(
                                      fontSize: 18,
                                    ))),
                      ),
                    ],
                  )),
            ),
          ],
        ));
  }

  bool beginLoad = false;
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];
  List<SearchDynModel>? textExpr = [];
  getDataListAValue() async {
    print(' getDataFuture()');
    setState(() {
      beginLoad = true;
      textExpr = [];
    });
    try {
      final myUsersApp_Provider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);

      SearchDynModel sdm = addToTextExpr(
        nameF: 'parentPropertyID',
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: aTitlePropertyForAllAppModel.id,
        opr2: '',
        valueF2: '',
      );
      setState(() {
        textExpr!.removeWhere((element) => element.nameF == 'parentPropertyID');
        textExpr!.add(sdm);
      });
      //List<AValuePropertyForAllAppModel>? lAValuePropertyForAllAppModeltmp = await dataBaseProvider() .getAValuePropertyForAllAppModelServiceFutureList( myUsersApp_Provider.userApp.token.toString(), 0, 200, '', textExpr);
      final mres = await dataBaseProvider()
          .getAValuePropertyForAllAppModelServiceFutureListDynSerch(
              '\"Index\" ASC ',
              0,
              2000,
              '',
              textExpr,
              myUsersApp_Provider.userApp.token.toString());
      List<AValuePropertyForAllAppModel>? lAValuePropertyForAllAppModeltmp =
          mres["lu"];

      //lAValuePropertyForAllAppModel = (await dataBaseProvider().getAValuePropertyForAllAppModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<AValuePropertyForAllAppModel>();
      if (lAValuePropertyForAllAppModeltmp != null) {
        // lAValuePropertyForAllAppModel = lAValuePropertyForAllAppModeltmp;
        print(lAValuePropertyForAllAppModel.length);
        lAValuePropertyForAllAppModeltmp
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        lAValuePropertyForAllAppModeltmp.forEach((element) {
          element.AddEditMode = 3;
        });
        //

        providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(1);
        lAValuePropertyForAllAppModel = [];
        buildRowPultoGrid(lAValuePropertyForAllAppModeltmp);
      } else {
        lAValuePropertyForAllAppModel = [];
        buildRowPultoGrid([]);
        providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(1);
      }

      beginLoad = false;
      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }

  buildRowPultoGrid(
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelloc) {
    final int lastIndex = stateManager.refColumns.originalList.length;
    lAValuePropertyForAllAppModelloc.forEach((element) {
      // stateManager.appendNewRows();
      stateManager.appendRows([
        PlutoRow(
          checked: false,
          cells: {
            'SelectedIndex': PlutoCell(value: false),
            'Index': PlutoCell(value: element.Index),
            'AValueDescp': PlutoCell(value: element.AValueDescp),
            'AValueDescpAr': PlutoCell(value: element.AValueDescpAr),
            'keywordAVlaue': PlutoCell(value: element.keywordAVlaue),

            // 'AValueDescpKr': PlutoCell(value: element.AValueDescpKr),
            'status': PlutoCell(
                value: element.AddEditMode == 1
                    ? 'new'
                    : element.AddEditMode == 2
                        ? 'edit'
                        : 'saved'),
            'action': PlutoCell(value: ''),
          },
        )
      ]);

      lAValuePropertyForAllAppModel.add(element);
      // rows.add(PlutoRow(
      //   cells: {
      //     'Index': PlutoCell(value: element.Index),
      //     'AValueDescp': PlutoCell(value: element.AValueDescp),
      //   },
      // ));
    });
    if (lAValuePropertyForAllAppModelloc.length > 0) {
      providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(
          lAValuePropertyForAllAppModel.last.Index! + 1);
    } else {
      providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(1);
    }

    columnGroups.addAll([
      PlutoColumnGroup(title: 'Properties', fields: [
        'index',
        'AValueDescp',
        'AValueDescpAr',
        'keywordAVlaue'
        // 'AValueDescpKr'
      ]),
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
        'AValueDescp': PlutoCell(value: 'AValueDescp'),
      },
    ),

     */
  }

  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();

  SaveDataList(
      List<AValuePropertyForAllAppModel>
          lAValuePropertyForAllAppModelloc) async {
    try {
      beginLoad = true;

      setState(() {});

      stateManager.rows.forEach((element) {
        lAValuePropertyForAllAppModelloc.forEach((elementAV) async {
          if (elementAV.Index == element.toJson()['Index']) {
            elementAV.AValueDescp = element.toJson()['AValueDescp'];
            elementAV.AValueDescpAr = element.toJson()['AValueDescpAr'];
            elementAV.keywordAVlaue = element.toJson()['keywordAVlaue'];
            // elementAV.AValueDescpKr = element.toJson()['AValueDescpKr'];
            elementAV.AValueDescpFT = elementAV.AValueDescp.toString() +
                " " +
                elementAV.AValueDescpAr.toString() +
                " " +
                elementAV.AValueDescpKr.toString() +
                " " +
                elementAV.keywordAVlaue.toString();
            //beginLoad = true;
          }
//stateManager.rows
        });
      });
      lAValuePropertyForAllAppModelloc.forEach((element) async {
        if (element.AddEditMode == 1) {
          element.AValueDescpKr = element.AValueDescpAr;
          String id = await basicInfo.addAnyDocWithRetFun(
              AValuePropertyForAllAppModel.staticNameCollection(),
              element.toJson(),
              myUsersApp_Provider.userApp.token.toString(),
              [],
              context,
              2);
          element.id = id;
          element.AddEditMode = 3;

          stateManager.rows.forEach((elementRos) {
            if (element.Index == elementRos.toJson()['Index']) {
              print(elementRos.toJson()['status']);
              elementRos.cells['status'] = PlutoCell(value: 'saved');
            }
          });
          setState(() {});
          // stateManager.rows.
        } else if (element.AddEditMode == 2) {
          element.checkForUpdate = false;
          element.AddEditMode = 3;

          element.AValueDescpKr = element.AValueDescpAr;
          await basicInfo.updateDocFun(
              AValuePropertyForAllAppModel.staticNameCollection(),
              element.id.toString(),
              element.toJson(),
              myUsersApp_Provider.userApp.token.toString(),
              context,
              2);
          element.checkForUpdate = false;
          stateManager.rows.forEach((elementRos) {
            if (element.Index == elementRos.toJson()['Index']) {
              print(elementRos.toJson()['status']);
              elementRos.cells['status'] = PlutoCell(value: 'saved');
            }
          });
          setState(() {});
        }
      });
      beginLoad = false;

      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }

  DeleteDataList() async {
    try {
      beginLoad = true;
      setState(() {});

      print(lAValuePropertyForAllAppModel.length);
      lAValuePropertyForAllAppModel.forEach((element) async {
        if (element.checkForDelete == true) {
          if (element.AddEditMode == 1) {
            //stateManager.rows.where((elementSt) => elementSt.toJson()['Index']==element.Index)
            // stateManager.rows.removeWhere((elementSt) => elementSt.toJson()['Index']==element.Index);
            // lAValuePropertyForAllAppModel.removeWhere((elementInd) => elementInd.Index==element.Index);
          } else {
            await basicInfo.deleteDocFun(
                AValuePropertyForAllAppModel.staticNameCollection(),
                element.id.toString(),
                myUsersApp_Provider.userApp.token.toString(),
                [],
                context,
                2);
            // stateManager.removeRows(stateManager.rows.where((elementSt) => elementSt.toJson()['Index']==element.Index).toList());
            // lAValuePropertyForAllAppModel.removeWhere((elementInd) => elementInd.Index==element.Index);
          }
        }
      });
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelloc =
          lAValuePropertyForAllAppModel
              .where((element) => element.checkForDelete == true)
              .toList();

      lAValuePropertyForAllAppModelloc.forEach((element) {
        print('please check 2');
        print(element.Index.toString() +
            "  " +
            element.checkForDelete.toString());
        print(stateManager.rows
            .firstWhere(
                (elementSt) => elementSt.toJson()['Index'] == element.Index)
            .toJson()['Index']);
        stateManager.removeRows(stateManager.rows
            .where((elementSt) => elementSt.toJson()['Index'] == element.Index)
            .toList());

        print('please check');
      });

      lAValuePropertyForAllAppModel
          .removeWhere((element) => element.checkForDelete == true);
      print(lAValuePropertyForAllAppModel.length);
      lAValuePropertyForAllAppModel.forEach((element) {
        print(element.Index.toString() + element.checkForDelete.toString());
      });
      if (lAValuePropertyForAllAppModel.length == 0) {
        providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(1);
      } else {
        providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(
            lAValuePropertyForAllAppModel.last.Index! + 1);
      }
      beginLoad = false;
      setState(() {});
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      setState(() {});
    }
  }

  DeleteDataListByIndex(int indexForDelete) async {
    try {
      beginLoad = true;
      setState(() {});

      print(lAValuePropertyForAllAppModel.length);
      lAValuePropertyForAllAppModel.forEach((element) async {
        if (element.Index == indexForDelete) {
          if (element.AddEditMode == 1) {
          } else {
            await basicInfo.deleteDocFun(
                AValuePropertyForAllAppModel.staticNameCollection(),
                element.id.toString(),
                myUsersApp_Provider.userApp.token.toString(),
                [],
                context,
                2);
          }
        }
      });
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelloc =
          lAValuePropertyForAllAppModel
              .where((element) => element.Index == indexForDelete)
              .toList();

      lAValuePropertyForAllAppModelloc.forEach((element) {
        stateManager.removeRows(stateManager.rows
            .where((elementSt) => elementSt.toJson()['Index'] == element.Index)
            .toList());
      });

      lAValuePropertyForAllAppModel
          .removeWhere((element) => element.Index == indexForDelete);
      if (lAValuePropertyForAllAppModel.length == 0) {
        providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(1);
      } else {
        providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(
            lAValuePropertyForAllAppModel.last.Index! + 1);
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
    final lines = await csvFile.readAsLines(); //

    csvData = lines;

    int k = 1;
    csvData.forEach((element) {
      bool itsHere = false;
      List<String> contentLine = element.split(',');
      // print(contentLine[0]);
      if (contentLine[0].isNotEmpty) {
        lAValuePropertyForAllAppModel.forEach((actionTest) {
          if (actionTest.AValueDescp.toString().toLowerCase() ==
              contentLine[0].toLowerCase()) {
            print('k : $k');
            k++;
            itsHere = true;
          }
        });
        if (itsHere == false) {
          AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
              new AValuePropertyForAllAppModel.fromMapID(
                  '', AValuePropertyForAllAppModel.staticToJsonID());
          aValuePropertyForAllAppModel.Index =
              providerAddEditBufferProvider.Max_AValuePropertyForAllAppModel;
          aValuePropertyForAllAppModel.parentPropertyID =
              aTitlePropertyForAllAppModel.id;
          aValuePropertyForAllAppModel.AddEditMode = 1;
          aValuePropertyForAllAppModel.AValueDescp = contentLine[0].toString();
          aValuePropertyForAllAppModel.AValueDescpAr =
              contentLine[1].toString();
          aValuePropertyForAllAppModel.AValueDescpKr =
              contentLine[2].toString();

          aValuePropertyForAllAppModel.keywordAVlaue =
              contentLine[0].toString() + contentLine[1].toString();

          // aValuePropertyForAllAppModel.OtherVal =contentLine[3]??'null';
          aValuePropertyForAllAppModel.LCD = DateTime.now();
          buildRowPultoGrid([aValuePropertyForAllAppModel]);
        }
      }
    });

    beginLoad = false;
    setState(() {});
  }

  uploadAndReadFileCSVFun() async {
    csvFilePath = '';
    csvData = [];
    beginLoad = true;
    setState(() {});
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = await filePiker.FilePicker.platform.pickFiles(
        type: filePiker.FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (file != null) {
        final File csvFile = File(file.files.single.path.toString());
        uploadCSVFile(csvFile);
      } else {
        csvFilePath = '';
        csvData = [];
        beginLoad = false;
        setState(() {});
      }
    } catch (exp) {
      csvFilePath = '';
      csvData = [];
      beginLoad = false;
      setState(() {});
    }
  }

  List<List<String>>? tableData;

  Future<void> readClipboard() async {
    try {
      tableData = null;
      final clipboardData = await Clipboard.getData('text/plain');
      if (clipboardData != null && clipboardData.text != null) {
        // Split rows and columns
        final rows = clipboardData.text!.trim().split('\n');
        final data = rows.map((row) => row.split('\t')).toList();

        tableData = data; // Store the table data

        //new to build it
        int k = 1;
        tableData!.forEach((element) {
          bool itsHere = false;
          List<String> contentLine = element;
          // print(contentLine[0]);
          if (contentLine[1].isNotEmpty) {
            lAValuePropertyForAllAppModel.forEach((actionTest) {
              if (actionTest.AValueDescp.toString().toLowerCase() ==
                  contentLine[1].toLowerCase()) {
                print('k : $k');
                k++;
                itsHere = true;
              }
            });
            if (itsHere == false) {
              AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
                  new AValuePropertyForAllAppModel.fromMapID(
                      '', AValuePropertyForAllAppModel.staticToJsonID());
              aValuePropertyForAllAppModel.Index = providerAddEditBufferProvider
                  .Max_AValuePropertyForAllAppModel;
              aValuePropertyForAllAppModel.parentPropertyID =
                  aTitlePropertyForAllAppModel.id;
              aValuePropertyForAllAppModel.AddEditMode = 1;
              aValuePropertyForAllAppModel.AValueDescp =
                  contentLine[1].toString();
              aValuePropertyForAllAppModel.AValueDescpAr =
                  contentLine[0].toString();
              aValuePropertyForAllAppModel.AValueDescpKr =
                  contentLine[0].toString();

              aValuePropertyForAllAppModel.keywordAVlaue =
                  contentLine[0].toString() + ' ' + contentLine[1].toString();

              // aValuePropertyForAllAppModel.OtherVal =contentLine[3]??'null';
              aValuePropertyForAllAppModel.LCD = DateTime.now();
              buildRowPultoGrid([aValuePropertyForAllAppModel]);
            }
          }
        });

        beginLoad = false;
        setState(() {});
        //end new
      }
    } catch (e) {
      print("Error reading clipboard: $e");
    }
  }

  int km = 1000;
  void addNewRow(int i) {
    print('hay hay');
    List<AValuePropertyForAllAppModel> LAValuePropertyForAllAppModeltmpLoc = [];
    if (i > 1) {
      for (int j = 0; j < i; ++j) {
        AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
            new AValuePropertyForAllAppModel.fromMapID(
                '', AValuePropertyForAllAppModel.staticToJsonID());

        aValuePropertyForAllAppModel.Index = j + 1;
        aValuePropertyForAllAppModel.parentPropertyID =
            aTitlePropertyForAllAppModel.id;
        aValuePropertyForAllAppModel.AValueDescp =
            j == 0 ? (1000).toString() : (5000 * j).toString();
        aValuePropertyForAllAppModel.AValueDescpAr =
            j == 0 ? (1000).toString() : (5000 * j).toString();
        aValuePropertyForAllAppModel.keywordAVlaue =
            j == 0 ? (1000).toString() : (5000 * j).toString();

        aValuePropertyForAllAppModel.AValueDescpKr =
            j == 0 ? (1000).toString() : (5000 * j).toString();
        aValuePropertyForAllAppModel.AddEditMode = 1;
        aValuePropertyForAllAppModel.OtherVal = '';
        aValuePropertyForAllAppModel.LCD = DateTime.now();
        LAValuePropertyForAllAppModeltmpLoc.add(aValuePropertyForAllAppModel);
      }
      AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
          new AValuePropertyForAllAppModel.fromMapID(
              '', AValuePropertyForAllAppModel.staticToJsonID());
      aValuePropertyForAllAppModel.Index = 41;
      aValuePropertyForAllAppModel.parentPropertyID =
          aTitlePropertyForAllAppModel.id;

      aValuePropertyForAllAppModel.AValueDescp = (200000).toString();
      aValuePropertyForAllAppModel.AValueDescpAr = (200000).toString();
      aValuePropertyForAllAppModel.keywordAVlaue = (200000).toString();
      aValuePropertyForAllAppModel.AValueDescpKr = (200000).toString();
      aValuePropertyForAllAppModel.AddEditMode = 1;
      aValuePropertyForAllAppModel.OtherVal = '';
      aValuePropertyForAllAppModel.LCD = DateTime.now();
      LAValuePropertyForAllAppModeltmpLoc.add(aValuePropertyForAllAppModel);
      AValuePropertyForAllAppModel aValuePropertyForAllAppModel2 =
          new AValuePropertyForAllAppModel.fromMapID(
              '', AValuePropertyForAllAppModel.staticToJsonID());
      aValuePropertyForAllAppModel2.Index = 41;
      aValuePropertyForAllAppModel2.parentPropertyID =
          aTitlePropertyForAllAppModel.id;

      aValuePropertyForAllAppModel.AValueDescp = (200000).toString();
      aValuePropertyForAllAppModel.AValueDescpAr = (200000).toString();
      aValuePropertyForAllAppModel.keywordAVlaue = (200000).toString();
      aValuePropertyForAllAppModel.AValueDescpKr = (200000).toString();
      aValuePropertyForAllAppModel2.AddEditMode = 1;
      LAValuePropertyForAllAppModeltmpLoc.add(aValuePropertyForAllAppModel2);
    } else {
      AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
          new AValuePropertyForAllAppModel.fromMapID(
              '', AValuePropertyForAllAppModel.staticToJsonID());

      aValuePropertyForAllAppModel.Index =
          providerAddEditBufferProvider.Max_AValuePropertyForAllAppModel;
      aValuePropertyForAllAppModel.parentPropertyID =
          aTitlePropertyForAllAppModel.id;
      aValuePropertyForAllAppModel.AddEditMode = 1;
      aValuePropertyForAllAppModel.OtherVal = '';
      aValuePropertyForAllAppModel.LCD = DateTime.now();
      LAValuePropertyForAllAppModeltmpLoc.add(aValuePropertyForAllAppModel);
    }

    buildRowPultoGrid(LAValuePropertyForAllAppModeltmpLoc);
  }

  void addNewRowWithIndex(int i, PlutoColumnRendererContext rendererContext) {
    print('hay hay');
    print(i);
    AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
        new AValuePropertyForAllAppModel.fromMapID(
            '', AValuePropertyForAllAppModel.staticToJsonID());

    aValuePropertyForAllAppModel.parentPropertyID =
        aTitlePropertyForAllAppModel.id;
    aValuePropertyForAllAppModel.AddEditMode = 1;
    aValuePropertyForAllAppModel.Index = i + 1;
    aValuePropertyForAllAppModel.AValueDescp = '';
    aValuePropertyForAllAppModel.AValueDescpAr = '';
    aValuePropertyForAllAppModel.keywordAVlaue = '';
    aValuePropertyForAllAppModel.AValueDescpKr = '';
    aValuePropertyForAllAppModel.OtherVal = '';
    aValuePropertyForAllAppModel.LCD = DateTime.now();

    lAValuePropertyForAllAppModel.forEach((element) {
      if (element.Index! > i) {
        element.AddEditMode = 2;

        stateManager.rows.forEach((elementRos) {
          if (element.Index == elementRos.toJson()['Index']) {
            if (elementRos.cells['status']!.value.toString() == 'new') {
            } else {
              elementRos.cells['status'] = PlutoCell(value: 'edit');
            }
          }
        });
        element.Index = element.Index! + 1;
      }
    });
    stateManager.rows.forEach((elementRos) {
      if (elementRos.toJson()['Index'] > i) {
        elementRos.cells['Index']!.value = elementRos.cells['Index']!.value + 1;
      }
    });
    rendererContext.stateManager.insertRows(
      rendererContext.rowIdx + 1,
      [
        PlutoRow(
          checked: false,
          cells: {
            'SelectedIndex': PlutoCell(value: false),
            'Index': PlutoCell(value: aValuePropertyForAllAppModel.Index),
            'AValueDescp':
                PlutoCell(value: aValuePropertyForAllAppModel.AValueDescp),
            'AValueDescpAr':
                PlutoCell(value: aValuePropertyForAllAppModel.AValueDescpAr),
            'keywordAVlaue':
                PlutoCell(value: aValuePropertyForAllAppModel.keywordAVlaue),

            // 'AValueDescpKr': PlutoCell(value: aValuePropertyForAllAppModel.AValueDescpKr),
            'status': PlutoCell(
                value: aValuePropertyForAllAppModel.AddEditMode == 1
                    ? 'new'
                    : aValuePropertyForAllAppModel.AddEditMode == 2
                        ? 'edit'
                        : 'saved'),
            'action': PlutoCell(value: ''),
          },
        )
      ],
    );
    lAValuePropertyForAllAppModel.insert(
        rendererContext.rowIdx + 1, aValuePropertyForAllAppModel);
    if (lAValuePropertyForAllAppModel.length > 0) {
      providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(
          lAValuePropertyForAllAppModel.last.Index! + 1);
    } else {
      providerAddEditBufferProvider.setMax_AValuePropertyForAllAppModel(1);
    }
    // aValuePropertyForAllAppModel.keywordAVlaue = '';
    columnGroups.addAll([
      PlutoColumnGroup(title: 'Properties', fields: [
        'index',
        'AValueDescp',
        'AValueDescpAr',
        'keywordAVlaue'
        // 'keywordAVlaue'
      ]),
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
        editInfo == true
            ? showSnackBar(context, 'توجد عملية تحديث غير منتهية')
            : MypickImage(context, Index);
      },
      child: Container(
          alignment: Alignment.center,
          height: 64,
          width: 64,
          child: editInfo == true
              ? CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 40,
                  child: CircleAvatar(
                    backgroundColor: Colors.grey,
                    radius: 39,
                    backgroundImage: Image.asset("assets/loader.gif").image,
                  ),
                )
              : CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 40,
                  child: CircleAvatar(
                    backgroundColor: Color(0xFF282828),
                    radius: 39,

                    // backgroundImage:

                    child: ClipOval(
                        child: lAValuePropertyForAllAppModel
                                    .firstWhere(
                                        (element) => element.Index == Index)
                                    .AddEditMode ==
                                1
                            ? _photo != null
                                ? Image.file(_photo!)
                                : Image.asset("assets/icons/gallery.png")
                            : lAValuePropertyForAllAppModel
                                        .firstWhere(
                                            (element) => element.Index == Index)
                                        .AValueLogo !=
                                    null
                                ? Image.network(
                                    '${firebaseUploadPublicUrl(lAValuePropertyForAllAppModel.firstWhere((element) => element.Index == Index).AValueLogo!['filename'].toString())}',
                                    loadingBuilder: (BuildContext context,
                                        Widget child,
                                        ImageChunkEvent? loadingProgress) {
                                      if (loadingProgress == null) {
                                        return child;
                                      }
                                      return Center(
                                        child: CircularProgressIndicator(
                                          value: loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                    fit: BoxFit.scaleDown,
                                    errorBuilder:
                                        (context, exception, stackTrack) =>
                                            Icon(
                                      Icons.error,
                                      size: 32,
                                    ),
                                    height: 40,
                                    width: 40,
                                    // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                    headers: {
                                      'Content-Type':
                                          'application/json; charset=UTF-8',
                                      'x-auth-token': myUsersApp_Provider
                                          .userApp.token
                                          .toString(),
                                    },
                                  )
                                : Image.asset("assets/icons/gallery.png")),
                  ),
                )),
    );
  }

  File? _photo;
  final picker = ImagePicker();
  //IconButtonUploadDataListByIndexWid
  Future MypickImage(BuildContext context, int Index) async {
    print('up up');
    print(Index);
    //aValuePropertyForEditImage =
    // lAValuePropertyForAllAppModel.firstWhere((element) => element.Index==Index);
    final ImagePicker _picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    // final pickedFile = await picker.getImage(source: ImageSource.camera);

    setState(() {
      if (pickedFile != null) {
        _photo = File(pickedFile.path);
        if (lAValuePropertyForAllAppModel
                .firstWhere((element) => element.Index == Index)
                .AddEditMode ==
            1) {
          print('ready for add');
        } else {
          uploadFile(context, Index);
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
  Future uploadFile(BuildContext context, int Index) async {
    if (_photo == null) return;

    print('we in');
    setState(() {
      editInfo = true;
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
    myimage.Image thumbnail =
        myimage.copyResize(image!, width: 128, height: 128);

//// Encode the thumbnail as a JPEG file
    List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

    MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
    String headerB64 = uint8ListTob64(FileData);
    String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);
    Filename = (custom_length_id + Filename);
    if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
      // if(mounted){}
      //  aValuePropertyForEditImage.AValueLogo
      bool retAvatar = await mDbBasicInfoFun.setReplaceOnceImageFun(
          AValuePropertyForAllAppModel.staticNameCollection(),
          lAValuePropertyForAllAppModel
              .firstWhere((element) => element.Index == Index)
              .id
              .toString(),
          // {"urlImageAvatar": Filename},
          {
            'AValueLogo': {
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
            }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'AValueLogo',
          {
            "blop": headerB64,
            "blopthumbnail": thumbnailDataU8HeaderB64,
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          },
          context);

      print(retAvatar);
      if (retAvatar == true) {
        lAValuePropertyForAllAppModel
            .firstWhere((element) => element.Index == Index)
            .AValueLogo = {
          "filename": Filename,
          "mime": FileMIME,
          "filesize": FileSize,
        };
      }
      setState(() {
        editInfo = false;
      });
    }
  }
}
