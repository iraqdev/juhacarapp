import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/MainTableFeedback.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';

import 'DetailsAnyItemPage.dart';

class FullSearchForFeedBackPage extends StatefulWidget {
  @override
  _FullSearchForFeedBackPageState createState() =>
      _FullSearchForFeedBackPageState();
}

class _FullSearchForFeedBackPageState extends State<FullSearchForFeedBackPage> {
  int? selectedIndex; // Keeps track of the expanded tile index
  final List<bool> _isExpanded =
      List.generate(10, (_) => false); // Expansion state
  int indexSelect = 0;
  late MyUsersApp_Provider userProvider;
  List<MainTableFeedback> lMainTableFeedback = [];
  String token = '';
  String StringIndex = '0';
  TextEditingController _StringIndexController = new TextEditingController();
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = userProvider.userApp.token.toString();
    // Add a listener to the TextEditingController
    _StringIndexController.addListener(() {
      setState(() {
        StringIndex = _StringIndexController.text; // Update StringIndex
      });
    });
    getDataAllBubble(userProvider.userApp.token.toString(), 0, 200,
        getSearchQuery(StringIndex));
  }

  List<SearchDynModel> getSearchQuery(String NumberIndexCore) {
    List<SearchDynModel> textExprTmp = [];

    if (NumberIndexCore.isNotEmpty) {
      int? numberIndex = int.parse(replaceHindiToArabicNumber(NumberIndexCore));

      SearchDynModel sdm = numberIndex > 0
          ? addToTextExpr(
              nameF: MainTableFeedback.IndexFN(),
              typeF: 'number',
              haveRange: false,
              opr1: '=',
              valueF1: numberIndex.toString(),
              opr2: '',
              valueF2: '',
            )
          : addToTextExpr(
              nameF: MainTableFeedback
                  .hasProcessedFN(), //هذا شي صحيح لان كل الكورات اخزنها بقيمة ستور ايدي سواء ستور ايدي او يوزر ايدي
              typeF: 'number',
              haveRange: false,
              opr1: '=',
              valueF1: 0,
              opr2: '',
              valueF2: '',
            );
      textExprTmp.clear();
      textExprTmp.add(sdm);
      print(sdm.toJsonID());
    } else {
      SearchDynModel sdm = addToTextExpr(
        nameF: MainTableFeedback
            .hasProcessedFN(), //هذا شي صحيح لان كل الكورات اخزنها بقيمة ستور ايدي سواء ستور ايدي او يوزر ايدي
        typeF: 'number',
        haveRange: false,
        opr1: '=',
        valueF1: 0,
        opr2: '',
        valueF2: '',
      );

      textExprTmp
          .clear(); //.removeWhere((element) => element.nameF ==  CoreMainModel.DepartmentIdFN());
      textExprTmp.add(sdm);
    }

    return textExprTmp;
  }

  /// API for testing Bubble
  bool getDataF = false;
  Future<void> getDataAllBubble(
      String token, int page, int limit, List<SearchDynModel>? textExpr) async {
    try {
      setState(() {
        getDataF = true;
      });
      List<MainTableFeedback> lt = [];
      final mres = await dataBaseProvider()
          .getMainTableFeedbackServiceFutureListDynNextPrev(
              '\"Index\" DESC ', page, limit, '', textExpr, token, []);

      List<MainTableFeedback>? lMainTableFeedbacktmp = mres["lu"];
      if (lMainTableFeedbacktmp!.length > 0) {
        print('lMainTableFeedbacktmp');
        print(lMainTableFeedbacktmp.length);
        lt = lMainTableFeedbacktmp;

        lt.forEach((element) {
          element.AddEditMode = 1;
        });

        lMainTableFeedback = lt;
      } else {
        lMainTableFeedback = lt;
        print('lMainTableFeedbacktmp');
        print(lMainTableFeedbacktmp.length);
      }
    } catch (exp) {
      lMainTableFeedback = [];
    } finally {
      getDataF = false;

      setState(() {});
    }
  }

  FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _StringIndexController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        height: MediaQuery.of(context).size.height - 100,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'متابعة البلاغات',
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
            // Search Bar
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _StringIndexController,
                        focusNode: _focusNode,
                        keyboardType: TextInputType.number, // Numeric keyboard
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter
                              .digitsOnly, // Allow digits only
                        ],
                        decoration: InputDecoration(
                          hintText: 'البحث عن رقم المنشور',
                          border: OutlineInputBorder(),
                          // suffixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                    // A Spacer for demonstration purposes
                    SizedBox(
                      width: 3,
                    ),
                    // Custom "Done" Button above the keyboard
                    if (FocusScope.of(context).hasFocus)
                      CupertinoButton(
                        child: getDataF == true
                            ? SizedBox(
                                width: 30, child: CircularProgressIndicator())
                            : Text('Seach'),
                        onPressed: getDataF == true
                            ? null
                            : () {
                                print('sc');
                                // Dismiss the keyboard
                                _focusNode.unfocus();
                                print(
                                    'Submitted: ${_StringIndexController.text}');
                                getDataAllBubble(
                                    userProvider.userApp.token.toString(),
                                    0,
                                    200,
                                    getSearchQuery(StringIndex));
                              },
                      ),
                  ],
                )),

            // List of Reports
            Expanded(
              child: ListView.builder(
                itemCount:
                    lMainTableFeedback.length, // Replace with your data count
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.all(8.0),
                    child: ExpansionTile(
                      title: Text(
                          'رقم المنشور: ${lMainTableFeedback[index].Index.toString()}'),
                      subtitle: Text(
                          'عدد البلاغات: ${lMainTableFeedback[index].TotalFeedbackCount.toString()}'),
                      onExpansionChanged: (bool expanded) {
                        print(expanded);
                        if (expanded == true &&
                            lMainTableFeedback[index].AddEditMode == 1) {
                          getDataCoreOFfeedBack(lMainTableFeedback[index]);
                        }
                      },
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              lMainTableFeedback[index].AddEditMode == 1
                                  ? SizedBox(
                                      width: 200,
                                      child: Row(
                                        children: [
                                          Text('جاري جلب البيانات'),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          CircularProgressIndicator()
                                        ],
                                      ),
                                    )
                                  : lMainTableFeedback[index]
                                          .coreMainModel!
                                          .Title
                                          .toString()
                                          .isNotEmpty
                                      ? DetailsAnyItemPage(
                                          key: ValueKey(lMainTableFeedback[
                                                  index]
                                              .coreMainModel!
                                              .DateUpdate!
                                              .millisecondsSinceEpoch
                                              .toString()), //DateTime.now().millisecondsSinceEpoch),

                                          coreMainModel:
                                              lMainTableFeedback[index]
                                                  .coreMainModel!,
                                          index: index,

                                          token: token.toString(),
                                          // Ensure imagePath is valid

                                          gSpecialLocalDataProvider:
                                              gSpecialLocalDataProvider,
                                          titleValueProperty:
                                              CentralGetCOREWithTypeFilter()
                                                  .getValueInfoForTitle(
                                                      context,
                                                      lMainTableFeedback[index]
                                                          .coreMainModel!
                                                          .CoreOrAsk
                                                          .toString(),
                                                      lMainTableFeedback[index]
                                                          .coreMainModel!,
                                                      gSpecialLocalDataProvider),
                                          titleDepartment:
                                              CentralGetCOREWithTypeFilter()
                                                  .getDepartmentForTitle(
                                                      context,
                                                      lMainTableFeedback[index]
                                                          .coreMainModel!,
                                                      gSpecialLocalDataProvider),
                                          titleCategory:
                                              CentralGetCOREWithTypeFilter()
                                                  .getCategoriesForTitle(
                                                      context,
                                                      lMainTableFeedback[index]
                                                          .coreMainModel!,
                                                      gSpecialLocalDataProvider),
                                        )
                                      : Text('العنوان غير متوفر'),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      _showChangeCoreToreject(
                                          context, lMainTableFeedback[index]);
                                    },
                                    child: Text('إخفاء المنشور'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      _showDeleteDialog(
                                          context, lMainTableFeedback[index]);
                                    },
                                    child: Text('حذف البلاغ'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Pagination (if needed)
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: List.generate(5, (index) {
            //     return IconButton(
            //       icon: Text('${index + 1}'),
            //       onPressed: () {
            //         // Handle pagination
            //       },
            //     );
            //   }),
            // ),
          ],
        ),
      ),
    );
  }

  getDataCoreOFfeedBack(MainTableFeedback mainTableFeedback) async {
    CoreMainModel coreMainModelToSet =
        new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());

    try {
      setState(() {
        mainTableFeedback.checkForDelete = true;
      });

      CoreMainModel? coreMainModelRet = await dataBaseProvider()
          .getCoreMainModelServiceFutureOnceByHisID(
              token, mainTableFeedback.ID_Core_Feeded.toString());

      if (coreMainModelRet != null) {
        if (coreMainModelRet.id.toString().isNotEmpty) {
          coreMainModelToSet =
              new CoreMainModel.fromMap(coreMainModelRet.toJsonID());
        }
      } else {
        coreMainModelToSet =
            new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
      }
    } catch (exp) {
      coreMainModelToSet =
          new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
    } finally {
      mainTableFeedback.checkForDelete = false;
      mainTableFeedback.AddEditMode = 2;
      coreMainModelToSet.AddEditMode = 2;
      coreMainModelToSet.ListMedia!.forEach((action) {
        action.AddEditMode = 2;
      });
      mainTableFeedback.coreMainModel = coreMainModelToSet;

      setState(() {});
    }
  }

  void _showDeleteDialog(
      BuildContext context, MainTableFeedback mainTableFeedback) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('حذف العنصر'),
            content: Text('هل أنت متأكد من عملية الحذف؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('إلغاء'),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  removeFeedBack(mainTableFeedback);
                },
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }

  MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();

  Future<void> removeFeedBack(MainTableFeedback mainTableFeedback) async {
    List<String> lImagePath = [];
    // lBubbleItemMode.removeAt(index);
    // if(bubbleItemModel.FullMedia !=null && bubbleItemModel.FullMedia!.filename.toString().isNotEmpty){
    //   lImagePath.add(bubbleItemModel.FullMedia!.filename.toString());
    // }
    bool IsRemove = await mDbBasicInfoFun.deleteDocFun(
        MainTableFeedback.staticNameCollection(),
        mainTableFeedback.id.toString(),
        token.toString(),
        lImagePath,
        context);
    if (IsRemove == true) {
      lMainTableFeedback.remove(mainTableFeedback);
      setState(() {});
    }
  }

  void _showChangeCoreToreject(
      BuildContext context, MainTableFeedback mainTableFeedback) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('حذف العنصر'),
            content: Text('هل أنت متأكد من عملية الحذف؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('إلغاء'),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  upDateCoreAndMainFeedBack(mainTableFeedback);
                },
                child: Text('اخفاء المنشور',
                    style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> upDateCoreAndMainFeedBack(
      MainTableFeedback mainTableFeedback) async {
    // dataB.AcceptRejectPending( context, providerG.coreMainModel.id.toString(), myUsersApp_Provider.userApp.token.toString(),'reject','المنشور لا يتناسب مع خصوصية التطبيق');
    //'reject','المنشور لا يتناسب مع خصوصية التطبيق'
    await mDbBasicInfoFun.updateDocFun(
        CoreMainModel.staticNameCollection(),
        mainTableFeedback.coreMainModel!.id.toString(),
        {
          'ActionBackOffice': 'reject',
          'ActionBOMessage': 'المنشور لا يتناسب مع خصوصية التطبيق'
        },
        token.toString(),
        context);
    await mDbBasicInfoFun.updateDocFun(
        MainTableFeedback.staticNameCollection(),
        mainTableFeedback.id.toString(),
        {MainTableFeedback.hasProcessedFN(): 1},
        token.toString(),
        context);
    AuthService loginStore = new AuthService();
    String msg = """
المنشور ذو العنوان "${mainTableFeedback.coreMainModel!.Title.toString()}" تم حظره من قبل إدارة التطبيق لعدة بلاغات عليه، وبعد التحقق من محتواه نراه غير مناسب.
""";

    await loginStore.sendMessageByPhoneNum(context, token.toString(), msg,
        mainTableFeedback.coreMainModel!.Phone_Contact.toString());
    lMainTableFeedback.remove(mainTableFeedback);
    setState(() {});
  }
}
