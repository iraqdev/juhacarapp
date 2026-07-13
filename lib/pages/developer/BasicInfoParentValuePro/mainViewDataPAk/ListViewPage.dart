import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/styles.dart';

import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';

class ListViewDataATitlePropertyForAllAppModelPage extends StatefulWidget {
  const ListViewDataATitlePropertyForAllAppModelPage({Key? key})
      : super(key: key);

  @override
  _ListViewDataATitlePropertyForAllAppModelPageState createState() =>
      _ListViewDataATitlePropertyForAllAppModelPageState();
}

class _ListViewDataATitlePropertyForAllAppModelPageState
    extends State<ListViewDataATitlePropertyForAllAppModelPage> {
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];

  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);

    getDataFuture();
  }

  bool beginLoad = false;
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
                  200,
                  '',
                  null);
      //lATitlePropertyForAllAppModel = (await dataBaseProvider().getATitlePropertyForAllAppModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<ATitlePropertyForAllAppModel>();
      if (lATitlePropertyForAllAppModeltmp != null) {
        lATitlePropertyForAllAppModel = lATitlePropertyForAllAppModeltmp;
        print(lATitlePropertyForAllAppModel.length);
        lATitlePropertyForAllAppModel
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        providerAddEditBufferProvider.setMax_ATitlePropertyForAllAppModel(
            lATitlePropertyForAllAppModel.last.Index! + 1);
      } else {
        lATitlePropertyForAllAppModel = [];
        providerAddEditBufferProvider.setMax_ATitlePropertyForAllAppModel(1);
      }

      beginLoad = false;
      setState(() {});
    } catch (exp) {
      beginLoad = false;
      setState(() {});
    }
  }

  @override
  void dispose() {
    lATitlePropertyForAllAppModel = [];
    super.dispose();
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

                    lATitlePropertyForAllAppModel.forEach((element) async {
                      await basicInfo.updateDocFun(
                          ATitlePropertyForAllAppModel.staticNameCollection(),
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
                  label: Text("حفظ"),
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
                    // providerAddEditBufferProvider.setViewATitlePropertyForAllAppModelAddEdit(0,new ATitlePropertyForAllAppModel.fromMapID('', ATitlePropertyForAllAppModel.staticToJsonID()));
                    // await new Future.delayed(new Duration(milliseconds: 500), ()
                    // {
                    final myUsersApp_Provider =
                        Provider.of<MyUsersApp_Provider>(context,
                            listen: false);

                    ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel =
                        new ATitlePropertyForAllAppModel.fromMapID(
                            '', ATitlePropertyForAllAppModel.staticToJsonID());

                    aTitlePropertyForAllAppModel.ATitlePropertyTypeValue =
                        'select';

                    aTitlePropertyForAllAppModel.ATitlePropertyTypeInput =
                        'select';

                    aTitlePropertyForAllAppModel.ATitlePropertyTypeFillter =
                        'select';

                    final providerAddEditBufferProvider =
                        Provider.of<GeneralProvider_provider>(context,
                            listen: false);
                    aTitlePropertyForAllAppModel.Index =
                        providerAddEditBufferProvider
                            .Max_ATitlePropertyForAllAppModel;

                    // beginSave=true;

                    // aTitlePropertyForAllAppModel.id = docRef.id;

                    //beginSave=false;

                    providerAddEditBufferProvider
                        .setViewATitlePropertyForAllAppModelAddEdit(
                            1, aTitlePropertyForAllAppModel);

                    // });
                  },
                  icon: Icon(Icons.add),
                  label: Text("اضافة جديد"),
                ),
              ),
            ],
          ),
          SizedBox(height: defaultPadding),
          beginLoad == false
              ? lATitlePropertyForAllAppModel.length > 0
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
                              "Title property",
                              textAlign: TextAlign.center,
                            )),
                          ),
                          // DataColumn(
                          //   label: Expanded(child:Text("Property Logo",textAlign: TextAlign.center,)),
                          // ),
                          // DataColumn(
                          //   label: Expanded(child:Text("Type Inpute",textAlign: TextAlign.center,)),
                          // ),

                          DataColumn(
                            label: Expanded(
                                child: Text(
                              "Edit",
                              textAlign: TextAlign.center,
                            )),
                          ),
                          DataColumn(
                            label: Expanded(
                                child: Text("Delete",
                                    textAlign: TextAlign.center)),
                          ),
                          DataColumn(
                            label: Expanded(
                                child: Text("Add list",
                                    textAlign: TextAlign.center)),
                          ),
                        ],
                        rows: List.generate(
                          lATitlePropertyForAllAppModel.length,
                          (index) => allUserDataRow(
                              lATitlePropertyForAllAppModel[index],
                              providerAddEditBufferProvider,
                              context,
                              index),
                        ),
                      ),
                    )
                  : Text('NoData')
              : CircularProgressIndicator()
        ],
      ),
    );
  }

  bool beginSave = false;
  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();
  DataRow allUserDataRow(
      ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel,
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
                          // lATitlePropertyForAllAppModel[index].Index =lATitlePropertyForAllAppModel[index].Index! - 1;
                        } else {
                          lATitlePropertyForAllAppModel[index].Index =
                              lATitlePropertyForAllAppModel[index].Index! - 1;
                          lATitlePropertyForAllAppModel[index - 1].Index =
                              lATitlePropertyForAllAppModel[index].Index! + 1;
                          lATitlePropertyForAllAppModel
                              .sort((a, b) => a.Index!.compareTo(b.Index!));
                          // beginSave=true;
                          // setState(() {
                          //
                          // });
                          // print('beginEdit');
                          //
                          // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
                          //
                          // await basicInfo.updateDocFun(ATitlePropertyForAllAppModel.staticNameCollection(),lATitlePropertyForAllAppModel[index].id.toString(),
                          //     {'Index':lATitlePropertyForAllAppModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
                          //
                          // await basicInfo.updateDocFun(ATitlePropertyForAllAppModel.staticNameCollection(),lATitlePropertyForAllAppModel[index-1].id.toString(),
                          //     {'Index':lATitlePropertyForAllAppModel[index-1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
                          //
                          // beginSave=false;
                          setState(() {});
                        }
                      },
                      icon: Icon(Icons.arrow_upward_sharp))
                  : SizedBox(
                      width: 50,
                      child: Center(child: CircularProgressIndicator())),
              Text(aTitlePropertyForAllAppModel.Index.toString(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  softWrap: false),
              beginSave == false
                  ? IconButton(
                      onPressed: () async {
                        if (index ==
                            (lATitlePropertyForAllAppModel.length - 1)) {
                          // lATitlePropertyForAllAppModel[index].Index =lATitlePropertyForAllAppModel[index].Index! + 1;
                        } else {
                          lATitlePropertyForAllAppModel[index].Index =
                              lATitlePropertyForAllAppModel[index].Index! + 1;
                          lATitlePropertyForAllAppModel[index + 1].Index =
                              lATitlePropertyForAllAppModel[index].Index! - 1;
                          lATitlePropertyForAllAppModel
                              .sort((a, b) => a.Index!.compareTo(b.Index!));
                          // beginSave=true;
                          // setState(() {
                          //
                          // });
                          // print('beginEdit');
                          //
                          // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
                          //
                          // await basicInfo.updateDocFun(ATitlePropertyForAllAppModel.staticNameCollection(),lATitlePropertyForAllAppModel[index].id.toString(),
                          //     {'Index':lATitlePropertyForAllAppModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
                          //
                          // await basicInfo.updateDocFun(ATitlePropertyForAllAppModel.staticNameCollection(),lATitlePropertyForAllAppModel[index+1].id.toString(),
                          //     {'Index':lATitlePropertyForAllAppModel[index+1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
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
        DataCell(Text(
            "${aTitlePropertyForAllAppModel.ATitleProperty.toString()}\n${aTitlePropertyForAllAppModel.ATitlePropertyDeclareName.toString()}",
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            softWrap: false)),
        // DataCell(
        //   CircleAvatar(
        //     backgroundColor: Colors.white,
        //     radius: 40,
        //     child:
        //
        //
        //     CircleAvatar(
        //       backgroundColor: Colors.grey,
        //       radius: 39,
        //
        //
        //       backgroundImage:
        //
        //       aTitlePropertyForAllAppModel.ATitlePropertyLogo!=null ?
        //       Image.network(
        //         '${firebaseUploadPublicUrl(aTitlePropertyForAllAppModel.ATitlePropertyLogo!['filename'].toString())}',
        //         loadingBuilder: (BuildContext context, Widget child,
        //             ImageChunkEvent? loadingProgress) {
        //           if (loadingProgress == null) {
        //             return child;
        //           }
        //           return Center(
        //             child: CircularProgressIndicator(
        //               value: loadingProgress.expectedTotalBytes != null
        //                   ? loadingProgress.cumulativeBytesLoaded /
        //                   loadingProgress.expectedTotalBytes!
        //                   : null,
        //             ),
        //           );
        //         },
        //         fit: BoxFit.fitHeight,
        //         errorBuilder: (context, exception, stackTrack) => Icon(
        //           Icons.error,
        //           size: 32,
        //         ),
        //         height: 114,
        //         width: 114,
        //         // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
        //         headers: {
        //           'Content-Type': 'application/json; charset=UTF-8',
        //           'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
        //         },
        //
        //
        //
        //       ).image
        //           :
        //       Image.asset("assets/icons/gallery.png").image,
        //     )
        //
        //     ,
        //   )
        //
        //   ,
        // ),
        // DataCell(
        //     Text("${aTitlePropertyForAllAppModel.ATitlePropertyTypeValue.toString()}\n${aTitlePropertyForAllAppModel.ATitlePropertyTypeInput.toString()}\n${aTitlePropertyForAllAppModel.ATitlePropertyTypeFillter.toString()}",
        //         overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)),
        //
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () async {
                providerAddEditBufferProvider
                    .setViewATitlePropertyForAllAppModelAddEdit(
                        0,
                        new ATitlePropertyForAllAppModel.fromMapID(
                            '', ATitlePropertyForAllAppModel.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {
                  providerAddEditBufferProvider
                      .setViewATitlePropertyForAllAppModelAddEdit(
                          2, aTitlePropertyForAllAppModel);
                });
              },
            ),
          ],
        )),
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            providerAddEditBufferProvider
                            .aTitlePropertyForAllAppModel.isBusyForDelete ==
                        true &&
                    providerAddEditBufferProvider
                            .aTitlePropertyForAllAppModel.id ==
                        aTitlePropertyForAllAppModel.id
                ? SizedBox(
                    width: 50,
                    child: Center(child: CircularProgressIndicator()))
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
                                  MDbBasicInfoFun basicInfo =
                                      new MDbBasicInfoFun();
                                  bool f = await basicInfo.deleteDocFun(
                                      ATitlePropertyForAllAppModel
                                          .staticNameCollection(),
                                      aTitlePropertyForAllAppModel.id
                                          .toString(),
                                      myUsersApp_Provider.userApp.token
                                          .toString(),
                                      [],
                                      context);
                                  if (f == true) {
                                    // providerAddEditBufferProvider.deleteATitlePropertyForAllAppModel(aTitlePropertyForAllAppModel);
                                    // Future.delayed(Duration(milliseconds: 500),(){
                                    lATitlePropertyForAllAppModel
                                        .removeAt(index);
                                    providerAddEditBufferProvider
                                        .setMax_ATitlePropertyForAllAppModel(
                                            lATitlePropertyForAllAppModel
                                                    .last.Index! +
                                                1);
                                    setState(() {});

                                    // });
                                  } else {
                                    showSnackBar(
                                      context,
                                      'Model select is empty',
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
        )),
        DataCell(
          ElevatedButton.icon(
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: defaultPadding * 1.5,
                vertical:
                    defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
              ),
            ),
            onPressed: () async {
              AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
                  new AValuePropertyForAllAppModel.fromMapID(
                      '', AValuePropertyForAllAppModel.staticToJsonID());
              aValuePropertyForAllAppModel.parentPropertyID =
                  aTitlePropertyForAllAppModel.id;

              final providerAddEditBufferProvider =
                  Provider.of<GeneralProvider_provider>(context, listen: false);
              aValuePropertyForAllAppModel.Index = providerAddEditBufferProvider
                  .Max_AValuePropertyForAllAppModel;

              providerAddEditBufferProvider
                  .setViewATitleWithValuePropertyForAllAppModelAddEdit(
                      3,
                      aTitlePropertyForAllAppModel,
                      aValuePropertyForAllAppModel);
            },
            icon: Icon(Icons.add),
            label: Text("اضافة مواصفات"),
          ),
        )
      ],
    );
  }
}
