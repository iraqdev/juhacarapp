import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/MyToFromServer/admin_service.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:juhacar/widgets/sample_paggingwid.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/styles.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:csv/csv.dart';

import 'downloadCsv.dart';
import 'package:uuid/uuid.dart';

var uuid = Uuid();

class ListViewUserManagerPage extends StatefulWidget {
  const ListViewUserManagerPage({Key? key}) : super(key: key);

  @override
  State<ListViewUserManagerPage> createState() =>
      _ListViewUserManagerPageState();
}

class _ListViewUserManagerPageState extends State<ListViewUserManagerPage>
    with WidgetsBindingObserver {
  TextEditingController keywordController = TextEditingController();
  bool searchClear = false;
  int page = 0; //activeStep
  int countDoc = 0;
  int countpage = 0; //(countDoc~/limit)
  int limit = 50;
  String sort = "EmailUser";
  List<SearchDynModel> searchExpr = [];
  void removeFilterKey(String nameF) {
    // setState(() {
    //   searchExpr.remove(key);
    // });
    try {
      searchExpr.removeWhere((element) => element.nameF == nameF);
    } catch (exp) {}
  }

  void updateFilterKey(String nameF, String typeValue, dynamic value) {
    try {
      searchExpr.removeWhere((element) => element.nameF == nameF);

      SearchDynModel sdm = addToTextExpr(
        nameF: nameF,
        typeF: typeValue,
        haveRange: false,
        opr1: '=',
        valueF1: value,
        opr2: '',
        valueF2: '',
      );

      searchExpr.add(sdm);
    } catch (exp) {}
  }

  String Asce = 'ASC';
  List<String> lsort = <String>[
    "NameUser",
    "BirthDayUser",
    "EmailUser",
    "MobileUser",
    "role",
    "online"
  ];
  List<String> lsortDictinory = <String>[
    "NameUser",
    "BirthDayUser",
    "EmailUser",
    "MobileUser",
    "role",
    "online"
  ];

  String OnlineOfline = "All";
  List<String> listOnlineOfline = <String>["All", "Online", "Offline"];
  String lockunlock = "All"; //OnlineOfline="All con";
  List<String> listlockunlock = <String>["All", "Lock", "unlock"];
  //{"isLock":newValue}
  String roleSelect = 'All'; //OnlineOfline="All con";
  List<String> roleList = <String>['All', 'store', 'user'];
  Admin_Services admin_Services = Admin_Services();
  List<UserApp> lUserApp = [];
  late MyUsersApp_Provider myUsersApp_Provider;
  String token = "";
  bool loadf = false;
  late SocketService socketService;
  String _currentRoomId = 'manageBOUsers';
  void _joinRoom(String roomId) {
    socketService.socket.emit('join_room', roomId);
  }

  void _leaveRoom() {
    print('leave_room ' + _currentRoomId);
    socketService.socket.emit('leave_room', _currentRoomId);
  }

  @override
  void initState() {
    super.initState();
    socketService = Provider.of<SocketService>(context, listen: false);
    _currentRoomId = 'manageBOUsers';
    _joinRoom(_currentRoomId);
    socketService.socket.on('TellManager', _listenMessage);
    // socketService.socket.on('user_joined', (userId) => print('User $userId joined room $_currentRoomId'));
    // socketService.socket.on('user_left', (userId) => print('User $userId left room $_currentRoomId'));
    // getMixData(roleSelect,{sort:1},0, limit,keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null );
    getMixData(
        roleSelect,
        '\"$sort\" $Asce',
        page,
        limit,
        keywordController.text.trim().isNotEmpty
            ? keywordController.text.trim()
            : '',
        searchExpr);
// Add listener to the controller
    keywordController.addListener(() {
      // This function will be called whenever the text changes
      print("Text changed: ${keywordController.text}");

      // Perform your desired actions here based on the updated text
    });
  }

  @override
  void dispose() {
    //Romm
    _currentRoomId = 'manageBOUsers';
    //Channel
    socketService.socket.off('TellManager', _listenMessage);

    _leaveRoom();
    WidgetsBinding.instance.removeObserver(this);
    // Clean up the controller when the widget is disposed
    keywordController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      // App is back in the foreground
      _joinRoom(_currentRoomId); // Rejoin the room
      socketService.socket.on('TellManager',
          _listenMessage); // Re-add the listener (if you removed it in paused state)
    } else if (state == AppLifecycleState.paused) {
      // App is in the background
      // Optionally handle pausing the socket or leaving the room
      _leaveRoom(); // Leave the room (if needed to conserve resources)
      socketService.socket.off(
          'TellManager', _listenMessage); // Remove the listener (if needed)
    }
    // You can also handle other lifecycle states like inactive or detached if needed
  }

  Future<void> getMixData(
      String MixRole,
      String MixSortAsce,
      int MixPage,
      int MixLimited,
      String MixSearchText,
      List<SearchDynModel> MixSearchExpr) async {
    if (!mounted) return; // تحقق إذا كانت الويدجت لا تزال موجودة

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();

    setState(() {
      loadf = false; // ابدأ التحميل
    });

    // إضافة/إزالة SearchToken بناءً على keywordController
    if (keywordController.text.trim().isNotEmpty) {
      MixSearchExpr.removeWhere((element) => element.nameF == 'SearchToken');
      SearchDynModel sdm = addToTextExpr(
        nameF: 'SearchToken',
        typeF: 'string',
        haveRange: false,
        opr1: 'SIMILARITY',
        valueF1: keywordController.text.trim(),
        opr2: '',
        valueF2: '',
      );
      MixSearchExpr.add(sdm);
    } else {
      MixSearchExpr.removeWhere((element) => element.nameF == 'SearchToken');
    }

    // استدعاء الدالة المُعدَّلة التي تُرجع Map
    final Map<String, dynamic> result = await admin_Services.getAllUserDyn(
        context,
        UserApp.staticNameCollection(),
        UserApp.fromMap(UserApp.staticToJsonID()), // هل هذا البارامتر ضروري؟
        MixRole,
        MixSortAsce,
        MixPage, // أرسل رقم الصفحة
        MixLimited,
        '', // MixSearchText قد لا يكون ضروريًا مع searchExpr
        MixSearchExpr,
        token);

    if (mounted) {
      // تحقق مرة أخرى قبل تحديث الحالة
      setState(() {
        // تحديث قائمة المستخدمين من الخريطة المُرجعة
        lUserApp = result['lu'] as List<UserApp>? ?? [];

        // تحديث العدد الإجمالي للسجلات
        countDoc = result['countDoc'] as int? ?? 0;

        // --- إعادة حساب عدد الصفحات ---
        if (MixLimited > 0) {
          // تجنب القسمة على صفر
          int tmp = (countDoc % MixLimited) > 0 ? 1 : 0;
          countpage = (countDoc ~/ MixLimited) + tmp;
        } else {
          countpage = 0;
        }
        // --- ---

        // تأكد من أن الصفحة الحالية لا تتجاوز العدد الجديد للصفحات
        if (MixPage >= countpage && countpage > 0) {
          page = countpage - 1; // اضبط للذهاب إلى آخر صفحة متاحة
          // قد تحتاج إلى استدعاء getMixData مرة أخرى إذا تغيرت الصفحة تلقائيًا
          // لكن عادة يكفي تحديث الواجهة
        } else if (countpage == 0) {
          page = 0; // إذا لم تكن هناك نتائج، أعد الصفحة إلى 0
        } else {
          page = MixPage; // حافظ على الصفحة الحالية إذا كانت ضمن النطاق
        }

        loadf = true; // انتهى التحميل

        print(
            'Updated State: countDoc=$countDoc, countpage=$countpage, currentPage=$page, limit=$MixLimited');
      });
    }
  }
  /*

const getuserdyn = async (req, res) => {
  try {
    console.log('getuserdyn called');
    const { collection, page, limit, sort, searchExpr } = req.body; // Removed searchText as it seems handled by searchExpr

    const client = await poolcon.connect();
    try { // Use try...finally to ensure client release
        // 1. بناء وتنفيذ استعلام العد (COUNT)
        // استخدم نفس searchExpr المستخدم لجلب البيانات
        const qsCount = buildQuery('selectcount', collection, '', '', '', '', '', '', '', '', searchExpr, null); // أو 'selectinit'
        console.log("Count Query:", qsCount);
        const clientResCount = await client.query(qsCount);
        // تأكد من الحصول على القيمة العددية الصحيحة
        const resCountDocs = clientResCount.rows.length > 0 ? parseInt(clientResCount.rows[0].count, 10) : 0;
        console.log("Total Matching Docs:", resCountDocs);

        // 2. بناء وتنفيذ استعلام جلب البيانات المحدود (SELECT * with LIMIT/OFFSET)
        // استخدم نفس searchExpr و page و limit
        const qs = buildQuery('select', collection, '', '', '', '', limit, page, sort, '', searchExpr, null);
        console.log("Data Query:", qs);
        const clientRes = await client.query(qs);
        const resDocs = clientRes.rows;
        console.log("Fetched Docs Count:", resDocs.length);


        // 3. إرجاع كل من البيانات والعدد الإجمالي
        res.json({ "resDocs": resDocs, "resCountDocs": resCountDocs }); // <--- أرجع العدد الصحيح هنا

    } catch (e) {
        console.error("Error during query execution in getuserdyn:", e);
        res.status(500).json({ error: e.message });
    } finally {
        await client.release(); // تأكد من تحرير الاتصال دائمًا
        console.log('Client released in getuserdyn');
    }
  } catch (e) {
    console.error("Error connecting to pool in getuserdyn:", e);
    res.status(500).json({ error: e.message });
  }
};
   */
//   Future<void> getMixData(String MixRole,String MixSortAsce,int MixPage ,int MixLimited,String MixSearchText,List<SearchDynModel> MixSearchExpr) async {
//     myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//     loadf=false;
//     token = myUsersApp_Provider.userApp.token.toString();
//     //collection, doc,String sort,int limite,int page ,String searchTerm,
// if(keywordController.text.isNotEmpty){
//   try{
//     MixSearchExpr!.removeWhere((element) => element.nameF == 'SearchToken');
//
//     SearchDynModel sdm =   addToTextExpr(
//       nameF: 'SearchToken',
//       typeF: 'string',
//       haveRange: false,
//       opr1: 'SIMILARITY',
//       valueF1: '${keywordController.text}',
//       opr2: '',
//       valueF2: '',
//     );
//
//     MixSearchExpr!.add(sdm);
//   }catch(exp){
//
//   }
// }
//     Map<String, dynamic> mres  = await admin_Services.getAllUserDyn(
//         context,
//         UserApp.staticNameCollection(),
//         UserApp.fromMap(UserApp.staticToJsonID()),
//         MixRole,
//         MixSortAsce,
//         MixPage,
//         MixLimited,
//         MixSearchText,
//         MixSearchExpr,
//         token);
//     List<UserApp>?  lUserAppf =mres;
//     // ["lu"];
//     // countDoc= mres["countDocs"];
//     // int tmp = countDoc%limit>0?1:0;
//     // countpage= (countDoc~/limit)+tmp;
//     if(  lUserAppf!=null && lUserAppf.isNotEmpty){
//       lUserApp= lUserAppf;
//     }else{
//       lUserApp=[];
//     }
//     loadf=true;
//     setState(() {
//
//     });
//
//   }

  void _listenMessage(dynamic data) {
    try {
      if (data['typeAct'] == 'Add') {
        UserApp msj = UserApp.fromMap(data['DataOpj']);
        setState(() {
          lUserApp.removeAt(lUserApp.length - 1);
          lUserApp.insert(0, msj);
        });
        // msj.anim.forward();
      } else if (data['typeAct'] == 'delete') {
        // UserApp msj =   UserApp.fromMap( data['DataOpj'] );
        setState(() {
          lUserApp
              .removeWhere((element) => element.id.toString() == data['_id']);
        });
        // msj.anim.forward();
      } else if (data['typeAct'] == 'update') {
        String idU = data['id'];
        print(idU);
        setState(() {
          lUserApp.forEach((action) {
            if (action.id == idU) {
              action.online = data['online'];
            }
          });
        });
      }
    } catch (exp) {
      print(exp.toString());
    }
  }

  String getStringID(String? cimalineID) {
    if (cimalineID == null || cimalineID.isEmpty) return 'select';
    return cimalineID;
  }

  bool beginLoad = true;

  Widget get _textSearch {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
            child: Text(
              "كلمة مفتاحية : ",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: TextField(
              controller: keywordController,
              keyboardType: TextInputType.emailAddress,
              maxLines: 1,
              style: TextStyle(fontSize: 12.0, color: Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: Styles.defaultGreyColor.withOpacity(0.2),
                labelStyle: TextStyle(fontSize: 12),
                contentPadding: EdgeInsets.only(left: 9, right: 9),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Styles.defaultGreyColor.withOpacity(0.2),
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Styles.defaultGreyColor.withOpacity(0.2),
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Container(
            padding: EdgeInsets.all(defaultPadding),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                    height: 130,
                    child: SizedBox(
                      width: 300,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 4, 8, 2),
                            child: ElevatedButton.icon(
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.green,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: defaultPadding * 1.5,
                                    vertical: defaultPadding
                                    // defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                                    ),
                              ),
                              onPressed: () async {
                                print(keywordController.text.trim());
                                setState(() {
                                  page = 0;
                                });
                                //getDataSearch
                                await getMixData(
                                    roleSelect,
                                    '\"$sort\" $Asce',
                                    page,
                                    limit,
                                    keywordController.text.trim().isNotEmpty
                                        ? keywordController.text.trim()
                                        : '',
                                    searchExpr);
                              },
                              icon: Icon(Icons.search),
                              label: FittedBox(
                                  child: Text(
                                      "Search     (" + '${lUserApp.length})',
                                      style: TextStyle(color: Colors.white))),
                            ),
                          ),
                          //searchClear==true? :
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
                            child: ElevatedButton.icon(
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.amber,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: defaultPadding * 1.5,
                                    vertical: defaultPadding
                                    // defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                                    ),
                              ),
                              onPressed: () async {
                                print(keywordController.text.trim());
                                setState(() {
                                  page = 0;

                                  OnlineOfline = "All con";
                                  lockunlock = "All";
                                  keywordController.text = "";

                                  // getDatainit( limit,'\"$sort\" $Asce' );
                                  //getMixData(roleSelect,{sort:1},0, limit,keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null );
                                  getMixData(
                                      roleSelect,
                                      '\"$sort\" $Asce',
                                      page,
                                      limit,
                                      keywordController.text.trim().isNotEmpty
                                          ? keywordController.text.trim()
                                          : '',
                                      searchExpr);
                                });
                                //await   getDataSearch('', '\"$sort\" $Asce', page, limit, keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null);
                              },
                              icon: Icon(Icons.clear),
                              label: FittedBox(
                                  child: Text("Clear search",
                                      style: TextStyle(color: Colors.white))),
                            ),
                          ),
                        ],
                      ),
                    )),

                Expanded(
                    child: Row(
                  children: [
                    Container(
                      width: 3,
                      height: 100,
                      decoration: const BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.all(Radius.circular(1)),
                      ),
                    ),
                    Expanded(
                        child: SizedBox(
                      height: 130,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  SizedBox(
                                    width: 220,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: DropdownButton<String>(
                                            isExpanded: true,
                                            value:
                                                lockunlock, //listOnlineOfline
                                            icon: const Icon(
                                                Icons.arrow_downward),
                                            elevation: 16,
                                            style: const TextStyle(
                                                color: Colors.deepPurple),
                                            underline: Container(
                                              height: 2,
                                              color: Colors.deepPurpleAccent,
                                            ),
                                            onChanged: (String? value) {
                                              setState(() {
                                                print(value);
                                                lockunlock = value ?? '';

                                                if (lockunlock.toString() ==
                                                    'All') {
                                                  removeFilterKey('isLock');
                                                } else {
                                                  bool sv = false;
                                                  if (lockunlock == 'Lock') {
                                                    sv = true;
                                                  }
                                                  updateFilterKey(
                                                      'isLock', 'boolean', sv);
                                                }
                                                // updateFilterKey
                                              });
                                            },
                                            items: listlockunlock
                                                .map<DropdownMenuItem<String>>(
                                                    (String value) {
                                              return DropdownMenuItem<String>(
                                                value: value,
                                                child: Text(value.toString()),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Text('حالة القفل'),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: SizedBox(
                                      width: 220,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: DropdownButton<String>(
                                              isExpanded: true,
                                              value:
                                                  OnlineOfline, //listOnlineOfline
                                              icon: const Icon(
                                                  Icons.arrow_downward),
                                              elevation: 16,
                                              style: const TextStyle(
                                                  color: Colors.deepPurple),
                                              underline: Container(
                                                height: 2,
                                                color: Colors.deepPurpleAccent,
                                              ),
                                              onChanged: (String? value) {
                                                setState(() {
                                                  OnlineOfline = value ?? '';
                                                  if (OnlineOfline.toString() ==
                                                      'All') {
                                                    removeFilterKey('online');
                                                  } else {
                                                    bool sv = false;
                                                    if (OnlineOfline ==
                                                        'Online') {
                                                      sv = true;
                                                    }
                                                    updateFilterKey('online',
                                                        'boolean', sv);
                                                  }
                                                });
                                              },
                                              items: listOnlineOfline.map<
                                                      DropdownMenuItem<String>>(
                                                  (String value) {
                                                return DropdownMenuItem<String>(
                                                  value: value,
                                                  child: Text(value.toString()),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0),
                                            child: Text('حالة الاتصال'),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: SizedBox(
                                      width: 220,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: DropdownButton<String>(
                                              isExpanded: true,
                                              value:
                                                  roleSelect, //listOnlineOfline
                                              icon: const Icon(
                                                  Icons.arrow_downward),
                                              elevation: 16,
                                              style: const TextStyle(
                                                  color: Colors.deepPurple),
                                              underline: Container(
                                                height: 2,
                                                color: Colors.deepPurpleAccent,
                                              ),
                                              onChanged: (String? value) {
                                                print(value);
                                                setState(() {
                                                  roleSelect = value ?? '';
                                                });
                                                setState(() {
                                                  roleSelect = value ?? '';
                                                  if (roleSelect.toString() ==
                                                      'All') {
                                                    removeFilterKey('role');
                                                  } else {
                                                    updateFilterKey('role',
                                                        'string', roleSelect);
                                                  }
                                                });
                                              },
                                              items: roleList.map<
                                                      DropdownMenuItem<String>>(
                                                  (String value) {
                                                return DropdownMenuItem<String>(
                                                  value: value,
                                                  child: Text(value.toString()),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0),
                                            child: Text('الصلاحية'),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0),
                                      child: _textSearch,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )),
                    Container(
                      width: 5,
                      height: 100,
                      decoration: const BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.all(Radius.circular(2)),
                      ),
                    ),
                  ],
                )),
                // Padding(
                //   padding: const EdgeInsets.all(8.0),
                //   child: SizedBox(
                //     height: 100,
                //     child: ElevatedButton.icon(
                //       style: TextButton.styleFrom(
                //         padding: EdgeInsets.symmetric(
                //           horizontal: defaultPadding * 1.5,
                //           vertical:
                //           defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                //         ),
                //       ),
                //       onPressed: () async {
                //         providerAddEditBufferProvider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
                //         await new Future.delayed(new Duration(milliseconds: 500), ()
                //         {
                //
                //           providerAddEditBufferProvider.setViewMainAddEdit(1,new UserApp.fromMapID('', UserApp.staticToJsonID()));
                //
                //         });
                //
                //       },
                //       icon: Icon(Icons.add),
                //       label: Text("اضافة جديد",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                //     ),
                //   ),
                // ),

//_BUILDidBranchModel
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Container(
            padding: EdgeInsets.all(defaultPadding),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // SizedBox(
                //     height: 104,
                //     child:
                //     Column(children: [
                //       Padding(
                //         padding: const EdgeInsets.fromLTRB(8,4,8,2),
                //         child: ElevatedButton.icon(
                //           style: TextButton.styleFrom(
                //             backgroundColor: Colors.green,
                //             padding:const EdgeInsets.symmetric(
                //                 horizontal: defaultPadding * 1.5,
                //                 vertical:defaultPadding
                //               // defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                //             ),
                //           ),
                //           onPressed: () async {
                //             // exportToPdfUsers(DateTime.now().toIso8601String());
                //             // providerAddEditBufferProvider.setalluser(lUserApp);
                //             // Navigator.push(
                //             //   context,
                //             //   MaterialPageRoute(builder: (context) => const MyReportGCESADmin()),
                //             // );
                //
                //           },
                //           icon: Icon(Icons.picture_as_pdf_rounded),
                //           label: Text("Export PDF from view     (" + '${lUserApp.length})',style: TextStyle(color: Colors.white)),
                //         ),
                //       ),
                //       //searchClear==true? :
                //       Padding(
                //         padding: const EdgeInsets.fromLTRB(8,8,8,2),
                //         child: ElevatedButton.icon(
                //           style: TextButton.styleFrom(
                //             backgroundColor: Colors.amber,
                //             padding:const EdgeInsets.symmetric(
                //                 horizontal: defaultPadding * 1.5,
                //                 vertical:defaultPadding
                //               // defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                //             ),
                //           ),
                //           onPressed: () async {
                //             setState(() {
                //
                //             });
                //             //await   getDataSearch('', '\"$sort\" $Asce', page, limit, keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null);
                //           },
                //           icon: const Icon(Icons.picture_as_pdf_outlined),
                //           label: Text("Export PDF from ALL       (" + '${countDoc})',style: TextStyle(color: Colors.white)),
                //         ),
                //       ),
                //
                //
                //     ],)
                //
                //
                //
                // ),
                // Container(
                //   width: 5,
                //   height: 100,
                //   decoration: const BoxDecoration(
                //     color: Colors.blueGrey,
                //     borderRadius:   BorderRadius.all(Radius.circular(2)),
                //   ),
                // ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 8, 2),
                  child: ElevatedButton.icon(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          horizontal: defaultPadding * 1.5,
                          vertical: defaultPadding
                          // defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                          ),
                    ),
                    onPressed: () async {
                      List<List<dynamic>>? data = [];
                      data.add(UserApp.staticHeaderToCSV());
                      lUserApp.forEach((element) {
                        data.add(element.toDataToCSV());
                      });
                      //
                      // List<List<dynamic>> data = [
                      //   ["No.", "Name", "Roll No."],
                      //   ["1", 3, 4],
                      //   ["2", 3, 5],
                      //   ["3", 3, 6]
                      // ];
                      String csvdata = const ListToCsvConverter().convert(data);
                      //
                      // // Write the CSV string to a file
                      // final filename = 'data.csv';
                      // final file = File(filename);
                      // await file.writeAsString(csv);

                      // downloadCsvUTF8(csvdata,DateTime.now().toIso8601String());
                    },
                    icon: Icon(Icons.picture_as_pdf_rounded),
                    label: Text(
                        "Export CSV from view     (" + '${lUserApp.length})',
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
                // //searchClear==true? :
                // Padding(
                //   padding: const EdgeInsets.fromLTRB(8,8,8,2),
                //   child: ElevatedButton.icon(
                //     style: TextButton.styleFrom(
                //       backgroundColor: Colors.amber,
                //       padding:const EdgeInsets.symmetric(
                //           horizontal: defaultPadding * 1.5,
                //           vertical:defaultPadding
                //         // defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                //       ),
                //     ),
                //     onPressed: () async {
                //       setState(() {
                //
                //       });
                //       //await   getDataSearch('', '\"$sort\" $Asce', page, limit, keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null);
                //     },
                //     icon: const Icon(Icons.picture_as_pdf_outlined),
                //     label: Text("Export CSV from ALL       (" + '${countDoc})',style: TextStyle(color: Colors.white)),
                //   ),
                // ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
                  child: ElevatedButton.icon(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.amber,
                      padding: const EdgeInsets.symmetric(
                          horizontal: defaultPadding * 1.5,
                          vertical: defaultPadding
                          // defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                          ),
                    ),
                    onPressed: () async {
                      final providerAddEditBufferProvider =
                          Provider.of<ManageUsersAppAddEditBuffer_Provider>(
                              context,
                              listen: false);
                      providerAddEditBufferProvider.setViewMainAddEdit(0,
                          new UserApp.fromMapID('', UserApp.staticToJsonID()));
                      await new Future.delayed(new Duration(milliseconds: 500),
                          () {
                        UserApp userAppForInsert =
                            new UserApp.fromMapID('', UserApp.staticToJsonID());
                        userAppForInsert.role = 'user';

                        providerAddEditBufferProvider.setViewMainAddEdit(
                            1, userAppForInsert);
                      });

                      //await   getDataSearch('', '\"$sort\" $Asce', page, limit, keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null);
                    },
                    icon: Icon(Icons.add),
                    label: Text(
                      "اضافة جديد",
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                // Container(
                //   width: 5,
                //   height: 100,
                //   decoration: const BoxDecoration(
                //     color: Colors.blueGrey,
                //     borderRadius:   BorderRadius.all(Radius.circular(2)),
                //   ),
                // ),
                // SizedBox(
                //     height: 100,
                //     child:
                //     Column(children: const [
                //
                //       Padding(
                //         padding: EdgeInsets.all(8.0),
                //         child: Text('عدد المصرح لهم : 50'),
                //       ),
                //       Padding(
                //         padding: EdgeInsets.all(8.0),
                //         child: Text('عدد المحجوبين : 50'),
                //       ),
                //     ],)
                //
                //
                //
                // ),
                // Container(
                //   width: 5,
                //   height: 100,
                //   decoration: const BoxDecoration(
                //     color: Colors.blueGrey,
                //     borderRadius:   BorderRadius.all(Radius.circular(2)),
                //   ),
                // ),
                // SizedBox(
                //     height: 100,
                //     child:
                //     Column(children: const [
                //       Padding(
                //         padding: EdgeInsets.all(4.0),
                //         child: Text('العدد الكلي : 50'),
                //       ),
                //       Padding(
                //         padding: EdgeInsets.all(4.0),
                //         child: Text('عدد اونلاين : 50'),
                //       ),
                //       Padding(
                //         padding: EdgeInsets.all(4.0),
                //         child: Text('عدد اوفلاين : 50'),
                //       ),
                //
                //     ],)
                //
                //
                //
                // ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Container(
            padding: EdgeInsets.all(defaultPadding),
            decoration: const BoxDecoration(
              color: secondaryColor,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sample_paggingwid(
                    page: page, //activeStep
                    countpage: countpage,
                    countdoc: countDoc,
                    limit: limit,
                    sort: sort,
                    lsort: lsort,
                    lsortDictinory: lsortDictinory,
                    onNext: () {
                      if (page + 1 < countpage) {
                        page = page + 1;
                        setState(() {});
                        //getDataNextPrev
                        // getMixData (roleSelect, '\"$sort\" $Asce', page, limit, '',null);
                        getMixData(
                            roleSelect,
                            '\"$sort\" $Asce',
                            page,
                            limit,
                            keywordController.text.trim().isNotEmpty
                                ? keywordController.text.trim()
                                : '',
                            searchExpr);
                      }
                    },
                    onPrev: () {
                      if (page - 1 > -1) {
                        page = page - 1;
                        setState(() {});
                        //getDataNextPrev
                        //   getMixData (roleSelect, '\"$sort\" $Asce',page , limit, '',null);
                        getMixData(
                            roleSelect,
                            '\"$sort\" $Asce',
                            page,
                            limit,
                            keywordController.text.trim().isNotEmpty
                                ? keywordController.text.trim()
                                : '',
                            searchExpr);
                      }
                    },
                    onChange: (int? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        page = 0;
                        limit = value!;
                      });
                      // getDatainit( limit,'\"$sort\" $Asce' );
                      //getMixData(roleSelect,{sort:1},0, limit,keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null );
                      getMixData(
                          roleSelect,
                          '\"$sort\" $Asce',
                          page,
                          limit,
                          keywordController.text.trim().isNotEmpty
                              ? keywordController.text.trim()
                              : '',
                          searchExpr);
                    },
                    onChangeSort: (String? value) {
                      setState(() {
                        page = 0;
                        sort = value!;
                      });
                      // getDatainit( limit,'\"$sort\" $Asce' );
                      //getMixData(roleSelect,{sort:1},0, limit,keywordController.text.trim().isNotEmpty? keywordController.text.trim():'',null );
                      getMixData(
                          roleSelect,
                          '\"$sort\" $Asce',
                          page,
                          limit,
                          keywordController.text.trim().isNotEmpty
                              ? keywordController.text.trim()
                              : '',
                          searchExpr);
                    },
                    Asce: Asce == 'ASC' ? "تصاعدي" : "تنازلي",
                    onChangeAsce: (String? value) {
                      setState(() {
                        page = 0;
                        print(value);
                        value == "تصاعدي" ? Asce = 'ASC' : Asce = 'DESC';
                      });

                      print(Asce);
                      // getDatainit( limit,'\"$sort\" $Asce' );
                      getMixData(
                          roleSelect,
                          '\"$sort\" $Asce',
                          page,
                          limit,
                          keywordController.text.trim().isNotEmpty
                              ? keywordController.text.trim()
                              : '',
                          searchExpr);
                    }),
                loadf == true
                    ? lUserApp.isNotEmpty
                        ? SizedBox(
                            height: MediaQuery.of(context).size.height * 0.7,
                            child: ListView.separated(
                              itemCount: lUserApp.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 1),
                              itemBuilder: (_, i) => _buildUserRow(lUserApp[i]),
                            ),
                          )
                        : Text('No users')
                    : const CircularProgressIndicator()
              ],
            ),
          ),
        )
      ],
    );
  }

  Future<void> _launchInWebViewWithJavaScript(String url) async {
    if (await canLaunchUrlString(url)) {
      await launchUrlString(
        url,
        // forceSafariVC: true,
        // forceWebView: true,
        // enableJavaScript: true,
      );
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> _makePhoneCall(String url) async {
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void _sendNoti(String uid) {
    if (uid.isNotEmpty) {
      String idtmp = uuid.v4();
      NotificationModel notificationModel = NotificationModel.fromMapID(
          idtmp, NotificationModel.staticToJsonID());
      notificationModel.Index = 0;
      notificationModel.sender_id = myUsersApp_Provider.userApp.id;
      notificationModel.sender_name =
          myUsersApp_Provider.userApp.NameUser.toString();
      notificationModel.sender_image =
          myUsersApp_Provider.userApp.urlImageAvatar!['filename'];
      notificationModel.sender_type = 'admin';
      notificationModel.title = 'مرحباً بك في جحاكار';
      notificationModel.target_url = 'buble';
      notificationModel.status = 'new';
      notificationModel.created_at = DateTime.now().toUtc();
      notificationModel.seen_at = DateTime.now().toUtc();
      notificationModel.expire_at =
          DateTime.now().toUtc().add(Duration(days: 1));
      notificationModel.CoreOrAsk = 'other';
      notificationModel.idObject = '';
      notificationModel.mediaObject = '';
      notificationModel.titleObject = '';
      notificationModel.ActionType = 'noti'; //like view message
      notificationModel.typeMedia = '';
      /*
       'NotiID':idtmp,
       'NotiForReceiver':notificationModel.toJsonID()
       */
      socketService.socket.emit(
          'have_noti',
          //collection,doc,_id,typeAct,typeOpj,sender
          {
            'title': 'مرحباً بك في جحاكار',
            'SenderId': myUsersApp_Provider.userApp.id,
            'SenderName': myUsersApp_Provider.userApp.NameUser.toString(),
            'SenderImageUrl':
                myUsersApp_Provider.userApp.urlImageAvatar!['filename'],
            'ReceiverID': uid,
            'NotiID': idtmp,
            'NotiForReceiver': notificationModel.toJsonID()
          });
    } else {
      throw 'Could not send noti';
    }
  }

  void _confirmResetPassword(UserApp user) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm"),
        content: const Text("Reset this user’s password?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await admin_Services.ResetPasswordUser(user.id!, token, context);
            },
            child: const Text("Reset"),
          ),
        ],
      ),
    );
  }

  void _editUser(UserApp user) async {
    final providerAddEditBufferProvider =
        Provider.of<ManageUsersAppAddEditBuffer_Provider>(context,
            listen: false);
    providerAddEditBufferProvider.setViewMainAddEdit(
        0, UserApp.fromMapID('', UserApp.staticToJsonID()));
    var fresh = await admin_Services.getOnceUser(
        context, UserApp.staticNameCollection(), user.id!, token);
    providerAddEditBufferProvider.setViewMainAddEdit(2, fresh!);
  }

  void _confirmDeleteUser(UserApp user) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm"),
        content: const Text("Delete this user?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await admin_Services.DeleteUser(user.id!, token, context);
              setState(() => lUserApp.remove(user));
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  /// Call this to lock or unlock a user, depending on their current state.
  Future<void> _toggleLockState(UserApp user) async {
    final bool newLockState = !user.isLock!;
    final actionLabel = newLockState ? 'Lock' : 'Unlock';
    final confirmText = newLockState
        ? 'Are you sure you want to LOCK this user?'
        : 'Are you sure you want to UNLOCK this user?';
    final successText =
        newLockState ? 'User has been locked.' : 'User has been unlocked.';

    // 1) Show Confirm Dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('$actionLabel User'),
        content: Text(confirmText),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(actionLabel)),
        ],
      ),
    );
    if (confirmed != true) return;

    // 2) Call your admin service to update
    try {
      // assumes UpdateUserWithOutAvatar returns the updated ID or throws on error
      await admin_Services.UpdateUserWithOutAvatar(
        UserApp.staticNameCollection(),
        user.id!,
        {'isLock': newLockState},
        token,
        context,
      );

      // 3) Locally update and refresh UI
      setState(() {
        user.isLock = newLockState;
      });

      // 4) Show feedback
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(successText)),
      );
    } catch (e) {
      // you might want to show an error snackbar here
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to $actionLabel user: $e')),
      );
    }
  }

  // void _confirmlockUnlockUser(UserApp user) {
  //   showDialog(
  //     context: context,
  //     builder: (_) => AlertDialog(
  //       title: const Text("lock user"),
  //       content: const Text("lock/unlock this user?"),
  //       actions: [
  //         TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
  //         TextButton(
  //           onPressed: () async {
  //             Navigator.pop(context);
  //             await admin_Services.DeleteUser(user.id!, token, context);
  //             setState(() => lUserApp.remove(user));
  //           },
  //           child: const Text("Delete"),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildUserRow(UserApp user) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: defaultPadding,
        vertical: defaultPadding / 2,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // 1. Avatar + Name + Phone
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Flexible(
                    child: user.urlImageAvatar != null
                        ? Image.network(
                            '${firebaseUploadPublicUrl(user.urlImageAvatar!['filename'].toString())}',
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
                            fit: BoxFit.fitHeight,
                            errorBuilder: (context, exception, stackTrack) =>
                                Icon(
                              Icons.error,
                              size: 32,
                            ),
                            height: 32,
                            width: 32,
                            // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                            headers: {
                              'Content-Type': 'application/json; charset=UTF-8',
                              'x-auth-token': token,
                            },
                          )
                        : Image.asset(
                            'assets/juhacarimg/icon128.png',
                            height: 32,
                            width: 32,
                          )),
                Flexible(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: defaultPadding,
                            vertical: defaultPadding / 4),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.NameUser ?? 'No name',
                              //overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            Text(
                              user.EmailUser ?? 'No Email',
                              //overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              // softWrap: false,,
                            ),
                            RichText(
                                //overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                // softWrap: false,,
                                text: TextSpan(children: [
                                  TextSpan(
                                    text: user.MobileUser ?? 'No Mobile',
                                    style: const TextStyle(color: Colors.blue),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        if (kIsWeb == false) {
                                          _makePhoneCall(user.MobileUser!);
                                        }
                                      },
                                  ),
                                ])),
                            // Selectable(organizationModel.websiteOrganization!),
                          ],
                        ))),
              ],
            ),
            // Row(
            //   children: [
            //     ClipOval(
            //       child: user.urlImageAvatar != null
            //           ? Image.network(
            //         '${firebaseUploadPublicUrl(user.urlImageAvatar!['filename'])}',
            //         width: 32,
            //         height: 32,
            //         fit: BoxFit.cover,
            //         headers: {
            //           'Content-Type': 'application/json; charset=UTF-8',
            //           'x-auth-token': token,
            //         },
            //       )
            //           : Image.asset(
            //         'assets/juhacarimg/icon128.png',
            //         width: 32,
            //         height: 32,
            //       ),
            //     ),
            //     const SizedBox(width: 8),
            //     Flexible(
            //       child: Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           Text(
            //             user.NameUser ?? '—',
            //             maxLines: 1,
            //             overflow: TextOverflow.ellipsis,
            //           ),
            //           GestureDetector(
            //             onTap: () {
            //               if (!kIsWeb && user.MobileUser != null) {
            //                 _makePhoneCall(user.MobileUser!);
            //               }
            //             },
            //             child: Text(
            //               user.MobileUser ?? '—',
            //               maxLines: 1,
            //               style: const TextStyle(color: Colors.blue),
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ],
            // ),
          ),

          // 2. Role
          Expanded(
            flex: 1,
            child: Text(
              user.role ?? '—',
              textAlign: TextAlign.center,
            ),
          ),

          // 3. Online status
          Expanded(
            flex: 1,
            child: Center(
              child: Checkbox(
                value: user.online,
                onChanged: (_) {},
              ),
            ),
          ),

          // 4. Lock status
          Expanded(
            flex: 1,
            child: Center(
              child: Checkbox(
                value: user.isLock,
                onChanged: (_) {},
              ),
            ),
          ),

          // 5. Actions menu
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (action) {
              switch (action) {
                case 'reset':
                  _confirmResetPassword(user);
                  break;
                case 'edit':
                  _editUser(user);
                  break;
                case 'noti':
                  _sendNoti(user.id!);
                  break;

                case 'lock':
                  _toggleLockState(user);
                  break;
                case 'delete':
                  _confirmDeleteUser(user);
                  break;
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'reset', child: Text('Reset Password')),
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'noti', child: Text('Send Notification')),
              PopupMenuItem(
                  value: 'lock',
                  child: Text((user.isLock ?? false) ? 'Unlock' : 'Lock')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }

  DataRow allUserDataRow(
      UserApp userApp,
      int index,
      ManageUsersAppAddEditBuffer_Provider providerAddEditBufferProvider,
      context,
      Admin_Services admin_Services,
      String token) {
    bool actionDo = false;
    return DataRow(
      cells: [
        DataCell(
          Row(
            children: [
              Flexible(
                  child: userApp.urlImageAvatar != null
                      ? Image.network(
                          '${firebaseUploadPublicUrl(userApp.urlImageAvatar!['filename'].toString())}',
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
                          fit: BoxFit.fitHeight,
                          errorBuilder: (context, exception, stackTrack) =>
                              Icon(
                            Icons.error,
                            size: 32,
                          ),
                          height: 32,
                          width: 32,
                          // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                          headers: {
                            'Content-Type': 'application/json; charset=UTF-8',
                            'x-auth-token': token,
                          },
                        )
                      : Image.asset(
                          'assets/juhacarimg/icon128.png',
                          height: 32,
                          width: 32,
                        )),
              Flexible(
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: defaultPadding,
                          vertical: defaultPadding / 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userApp.NameUser ?? 'No name',
                            //overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Text(
                            userApp.EmailUser ?? 'No Email',
                            //overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            // softWrap: false,,
                          ),
                          RichText(
                              //overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              // softWrap: false,,
                              text: TextSpan(children: [
                                TextSpan(
                                  text: userApp.MobileUser ?? 'No Mobile',
                                  style: const TextStyle(color: Colors.blue),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      if (kIsWeb == false) {
                                        _makePhoneCall(userApp.MobileUser!);
                                      }
                                    },
                                ),
                              ])),
                          // Selectable(organizationModel.websiteOrganization!),
                        ],
                      ))),
            ],
          ),
        ),
        DataCell(SizedBox(
            width: 60,
            child: GestureDetector(
              onTap: () {
                _sendNoti(lUserApp[index].id.toString());
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Noti',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.blue),
                ),
              ),
            ))),
        DataCell(Text(userApp.role.toString())),
        DataCell(Row(
          children: [
            Expanded(
              child: Checkbox(
                  value: lUserApp[index].isLock,
                  activeColor: Colors.green,
                  onChanged: (bool? newValue) async {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text("Alert!!"),
                          content: const Text("هل انت متاكد"),
                          actions: <Widget>[
                            ElevatedButton(
                              style: Styles.styleBtn,
                              child: const Text("نعم",
                                  style: TextStyle(color: Colors.white)),
                              onPressed: () async {
                                Navigator.of(context).pop();
                                providerAddEditBufferProvider
                                    .deleteUserAppTrue(userApp);
                                String id = await admin_Services
                                    .UpdateUserWithOutAvatar(
                                        UserApp.staticNameCollection(),
                                        userApp.id.toString(),
                                        {"isLock": newValue},
                                        myUsersApp_Provider.userApp.token
                                            .toString(),
                                        context);
                                providerAddEditBufferProvider
                                    .deleteUserAppFalse(userApp);
                                //most signout user here by socket
                              },
                            ),
                            ElevatedButton(
                              style: Styles.styleBtn,
                              child: const Text("الغاء",
                                  style: TextStyle(color: Colors.white)),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  }),
            ),
          ],
        )),
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Checkbox(
                  value: lUserApp[index].online,
                  activeColor: Colors.green,
                  onChanged: (bool? newValue) async {}),
            ),
          ],
        )),
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text("Alert!!"),
                        content: const Text("هل انت متاكد"),
                        actions: <Widget>[
                          ElevatedButton(
                            style: Styles.styleBtn,
                            child: const Text("نعم",
                                style: TextStyle(color: Colors.white)),
                            onPressed: () async {
                              Navigator.of(context).pop();
                              providerAddEditBufferProvider
                                  .deleteUserAppTrue(userApp);
                              bool res = await admin_Services.ResetPasswordUser(
                                  userApp.id.toString(), token, context);
                              providerAddEditBufferProvider
                                  .deleteUserAppFalse(userApp);
                              //most signout user
                              //
                            },
                          ),
                          ElevatedButton(
                            style: Styles.styleBtn,
                            child: const Text("الغاء",
                                style: TextStyle(color: Colors.white)),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Icon(
                  Icons.password,
                  color: Colors.redAccent,
                ),
              ),
            ),
          ],
        )),
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () async {
                  providerAddEditBufferProvider.setViewMainAddEdit(
                      0, UserApp.fromMapID('', UserApp.staticToJsonID()));

                  UserApp? userForEdit = await admin_Services.getOnceUser(
                      context,
                      UserApp.staticNameCollection(),
                      userApp.id.toString(),
                      token);

                  if (userForEdit != null) {
                    print('from get single id ${userForEdit.id.toString()}');
                    await Future.delayed(const Duration(milliseconds: 500), () {
                      providerAddEditBufferProvider.setViewMainAddEdit(
                          2, userForEdit);
                    });
                  }
                },
              ),
            ),
          ],
        )),
        DataCell(providerAddEditBufferProvider.userApp.isBusyForDelete ==
                    true &&
                providerAddEditBufferProvider.userApp.id == userApp.id
            ? SizedBox(
                width: 50,
                child: Center(child: CircularProgressIndicator()),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Alert!!"),
                              content: const Text("هل انت متاكد"),
                              actions: <Widget>[
                                ElevatedButton(
                                  style: Styles.styleBtn,
                                  child: const Text(
                                    "نعم",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  onPressed: () async {
                                    Navigator.of(context).pop();
                                    providerAddEditBufferProvider
                                        .deleteUserAppTrue(userApp);
                                    final res = await admin_Services.DeleteUser(
                                        userApp.id.toString(), token, context);
                                    print('res');
                                    print(res);
                                    providerAddEditBufferProvider
                                        .deleteUserAppFalse(userApp);
                                    if (res == true) {
                                      lUserApp.remove(userApp);
                                      setState(() {});
                                    }

                                    //deleteFileCloudFun
                                  },
                                ),
                                ElevatedButton(
                                  style: Styles.styleBtn,
                                  child: const Text("الغاء",
                                      style: TextStyle(color: Colors.white)),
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
                  ),
                ],
              ))
      ],
    );
  }
}
