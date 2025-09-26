import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/message/FunGoToChatScreenGlobale.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Ask_View_widget.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Core_view_widget.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemWithListConversations/ItemUserInListRooms.dart';

import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class ListConversationsItemWithPage extends StatefulWidget {
  final String? ConversationsIDFRomFCM;

  const ListConversationsItemWithPage({Key? key, this.ConversationsIDFRomFCM})
      : super(key: key);

  @override
  State<ListConversationsItemWithPage> createState() =>
      _ListConversationsItemWithPageState();
}

class _ListConversationsItemWithPageState
    extends State<ListConversationsItemWithPage> {
  late GCoreMainProvider gCoreMainProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late MyUsersApp_Provider myUsersApp_Provider;
  late CoreMainModel coreMainModel;
  List<ConvMessageModel> GeneralListConvMessageModel = [];
  late SocketService socketService;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    coreMainModel = gCoreMainProvider.coreMainModel;
    // socketService = Provider.of<SocketService>(context, listen: false);
    getDataOfConversations();
  }

  bool loadingBaseConfig = false;
  Future<void> getDataOfConversations() async {
    loadingBaseConfig = false;
    await Future.microtask(() =>
        gCoreMainProvider.getListConversationsModelForCoreId(context,
            coreMainModel.CoreOrAsk.toString(), coreMainModel.id.toString()));
    await Future.microtask(() async => GeneralListConvMessageModel =
        await gSpecialLocalDataProvider
            .getMessagesByIdCore(coreMainModel.id.toString()));
    //    ,coreMainModel.StoreId.toString()// اذا تبقيه معناه يجيب فقط موظف الشركة مو كل مرايلات الشركة

    print('GeneralListConvMessageModel');
    print(GeneralListConvMessageModel.length);
    GCoreMainProvider gCoreMainProvidertmptop =
        Provider.of<GCoreMainProvider>(context, listen: false);
    print('top listConversationsModel');
    print(gCoreMainProvidertmptop.listConversationsModel.length);

    if (widget.ConversationsIDFRomFCM != null &&
        widget.ConversationsIDFRomFCM!.isNotEmpty) {
      GCoreMainProvider gCoreMainProvidertmp =
          Provider.of<GCoreMainProvider>(context, listen: false);
      ConversationsModel conversationsModel =
          gCoreMainProvidertmp.listConversationsModel.firstWhere(
              (test) =>
                  test.id.toString() ==
                  widget.ConversationsIDFRomFCM.toString(),
              orElse: () => ConversationsModel.fromMapID(
                  'did', ConversationsModel.staticToJsonID()));
      gCoreMainProvidertmp.clearAllMessageTochats();
      print('are is did');
      print(conversationsModel.id.toString());
      //حل لمشكلة حذف المحادثة وعدم ظهور شاشة حمراء عند الانتقال من الاشعارات الى جات رووم
      if (conversationsModel.id.toString() != 'did') {
        gCoreMainProvidertmp
            .setSingleConversationsModelDirct(conversationsModel);
        navigateToChatScreen(context);
        // Navigator.of(context).push(
        //   MaterialPageRoute(
        //     builder: (context) => ChatScreenJuha(),
        //   ),
        // );
      } else {}
    }
    // }
    loadingBaseConfig = true;
    setState(() {});
  }

  // @override
  // void dispose() {
  //
  //   if(socketService.serverStatus != ServerStatus.Online)
  // {
  //   socketService.connect('GroupJuhaUsers_${myUsersApp_Provider.userApp.id}',
  //       // "noroom",
  //       myUsersApp_Provider.userApp.token.toString(),
  //       myUsersApp_Provider.userApp.tokenFMC.toString()
  //   );
  // }
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          const Text(
            "المحادثات",
            style: TextStyle(
                color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_forward,
              size: 30,
            ),
            color: Colors.black,
          ),
        ],
      ),
      body: Column(
        children: [
          coreMainModel.CoreOrAsk.toString() == 'core'
              ? TopItemCoreViewWidget(
                  userAppMain: myUsersApp_Provider.userApp,
                  coreMainModel: coreMainModel,
                  userID: myUsersApp_Provider.userApp.id.toString(),
                  token: myUsersApp_Provider.userApp.token.toString(),
                  gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                )
              :
              // SizedBox.shrink()
              TopItem_Ask_View(
                  // userAppMain: myUsersApp_Provider.userApp,
                  // role: myUsersApp_Provider.userApp.role.toString(),
                  // idUSer:myUsersApp_Provider.userApp.id.toString(),
                  // token: myUsersApp_Provider.userApp.token.toString(),
                  // coreMainModel: gCoreMainProvider.coreMainModel,
                  // imagePath: gCoreMainProvider.coreMainModel.ListMedia!.firstWhere((element) => element.ViewerType == 'Image', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString(),
                  // gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                  // titleValueProperty: CentralGetCOREWithTypeFilter().getValueInfoForTitle(context, 'ask', gCoreMainProvider.coreMainModel, gSpecialLocalDataProvider),
                  // titleDepartment: CentralGetCOREWithTypeFilter().getDepartmentForTitle(context, gCoreMainProvider.coreMainModel, gSpecialLocalDataProvider),
                  // titleCategory: CentralGetCOREWithTypeFilter().getCategoriesForTitle(context, gCoreMainProvider.coreMainModel, gSpecialLocalDataProvider),
                  key: ValueKey(coreMainModel.DateUpdate!.millisecondsSinceEpoch
                      .toString()), //DateTime.now().millisecondsSinceEpoch),
                  IsStore: myUsersApp_Provider.userApp.StoreID.toString(),
                  role: myUsersApp_Provider.userApp.role.toString(),
                  idUSer: myUsersApp_Provider.userApp.id.toString(),
                  coreMainModel: coreMainModel,

                  token: myUsersApp_Provider.userApp.token.toString(),
                  imagePath: coreMainModel.ListMedia!
                      .firstWhere((element) => element.ViewerType == 'Image',
                          orElse: () => CoreMediaTable.fromMap(
                              CoreMediaTable.staticToJsonID()))
                      .MediaPath!
                      .filename
                      .toString(),

                  userAppMain: myUsersApp_Provider.userApp,
                  gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                  titleValueProperty: CentralGetCOREWithTypeFilter()
                      .getValueInfoForTitle(context, 'ask', coreMainModel,
                          gSpecialLocalDataProvider),
                  titleDepartment: CentralGetCOREWithTypeFilter()
                      .getDepartmentForTitle(
                          context, coreMainModel, gSpecialLocalDataProvider),
                  titleCategory: CentralGetCOREWithTypeFilter()
                      .getCategoriesForTitle(
                          context, coreMainModel, gSpecialLocalDataProvider),
                  onRemove: () {},
                ),
          MyDivider(
            coreMainModel: gCoreMainProvider.coreMainModel,
          ),
          loadingBaseConfig == true
              ? ChatsUsersInListRooms(
                  gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                  GeneralListConvMessageModel: GeneralListConvMessageModel,
                  coreMainModel: coreMainModel,
                  userApp: myUsersApp_Provider.userApp,
                  token: myUsersApp_Provider.userApp.token.toString(),
                )
              : Center(
                  child: CircularProgressIndicator(),
                )
        ],
      ),
    );
  }
}

class MyDivider extends StatelessWidget {
  final CoreMainModel coreMainModel;
  const MyDivider({Key? key, required this.coreMainModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<GCoreMainProvider>(
        builder: (context, gCoreMainProvider, child) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Divider(
                thickness: 1,
              ),
            ),
            SizedBox(
              width: 20,
            ),
            Text(
              gCoreMainProvider.isLoading == true
                  ? '...'
                  :
                  //${ coreMainModel.Number_Conversations.toString()}
                  "كل الردود",
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ],
        ),
      );
    });
  }
}

class ChatsUsersInListRooms extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final UserApp userApp;
  final String token;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final List<ConvMessageModel> GeneralListConvMessageModel;
  ChatsUsersInListRooms(
      {Key? key,
      required this.token,
      required this.coreMainModel,
      required this.userApp,
      required this.gSpecialLocalDataProvider,
      required this.GeneralListConvMessageModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(child:

            // Consumer<GSpecialLocalDataProvider>(
            //     builder: (context, providerGSpecialLocalDataProvider, child) {
            Consumer<GCoreMainProvider>(
                builder: (context, gCoreMainProvider, child) {
      return gCoreMainProvider.isLoading == true
          ? Text('loading...')
          : gCoreMainProvider.listConversationsModel.length == 0
              ? Text('لاتوجد مراسلات')
              : SlidableAutoCloseBehavior(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: gCoreMainProvider.listConversationsModel
                        .length, // Replace with the actual item count
                    itemBuilder: (context, index) {
                      return ItemUserInListRooms(
                        conversationsModel:
                            gCoreMainProvider.listConversationsModel[index],
                        GeneralListConvMessageModel:
                            GeneralListConvMessageModel,
                        token: token,
                        coreMainModel: coreMainModel,
                        userApp: userApp,
                        WhoInConverstion: gCoreMainProvider
                            .listConversationsModel[index].WhoInConverstion!
                            .firstWhere(
                                (test) =>
                                    test.id.toString() != userApp.id.toString(),
                                orElse: () =>
                                    UserApp.fromMap(UserApp.staticToJsonID())),
                      );
                    },
                  ),
                );
    })
        //   }
        // )
        );
  }
}
