import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/hayderWid/TimerAgoWid.dart';
import 'package:juhacar/main.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/message/FunGoToChatScreenGlobale.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Ask_View_widget.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Core_view_widget.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemInConversationsRoom/chat_screen.dart';

import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart' as Fintil;

class ListConversationsItemWithPage extends StatefulWidget {
  final String? ConversationsIDFRomFCM;

  const ListConversationsItemWithPage({Key? key,this.ConversationsIDFRomFCM}) : super(key: key);

  @override
  State<ListConversationsItemWithPage> createState() =>   _ListConversationsItemWithPageState();
}

class _ListConversationsItemWithPageState  extends State<ListConversationsItemWithPage> {


  late GCoreMainProvider gCoreMainProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late MyUsersApp_Provider myUsersApp_Provider ;
  late CoreMainModel coreMainModel;
    List<ConvMessageModel> GeneralListConvMessageModel=[];
  late SocketService socketService  ;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    coreMainModel = gCoreMainProvider.coreMainModel;
    // socketService = Provider.of<SocketService>(context, listen: false);
    getDataOfConversations();
  }
  bool loadingBaseConfig = false;
  Future<void> getDataOfConversations() async{
    loadingBaseConfig = false;
    await  Future.microtask(() => gCoreMainProvider.getListConversationsModelForCoreId(context,coreMainModel.CoreOrAsk.toString(),coreMainModel.id.toString()));
    await  Future.microtask(() async => GeneralListConvMessageModel = await gSpecialLocalDataProvider.getMessagesByIdCore(coreMainModel.id.toString()));
         //    ,coreMainModel.StoreId.toString()// اذا تبقيه معناه يجيب فقط موظف الشركة مو كل مرايلات الشركة

    print('GeneralListConvMessageModel');
    print(GeneralListConvMessageModel.length);
    print(GeneralListConvMessageModel[0].msg_Content);
    print(GeneralListConvMessageModel[0].Id_Conversation);



    if(widget.ConversationsIDFRomFCM!=null && widget.ConversationsIDFRomFCM!.isNotEmpty) {
      GCoreMainProvider gCoreMainProvidertmp = Provider.of<GCoreMainProvider>(context, listen: false);
      ConversationsModel conversationsModel = gCoreMainProvidertmp.listConversationsModel.firstWhere((test) =>
      test.id.toString() == widget.ConversationsIDFRomFCM.toString(), orElse: () => ConversationsModel.fromMapID('did', ConversationsModel.staticToJsonID()));
      gCoreMainProvidertmp.clearAllMessageTochats();
print('are is did');
      print(conversationsModel.id.toString());
      //حل لمشكلة حذف المحادثة وعدم ظهور شاشة حمراء عند الانتقال من الاشعارات الى جات رووم
      if (conversationsModel.id.toString() != 'did'){
      gCoreMainProvidertmp.setSingleConversationsModelDirct(conversationsModel);
      navigateToChatScreen(context);
      // Navigator.of(context).push(
      //   MaterialPageRoute(
      //     builder: (context) => ChatScreenJuha(),
      //   ),
      // );
    }else{

      }
    }
    // }
    loadingBaseConfig=true;
    setState(() {

    });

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
        children:   [
          coreMainModel.CoreOrAsk.toString()=='core'?
          TopItemCoreViewWidget(
            coreMainModel: coreMainModel,
            userID: myUsersApp_Provider.userApp.id.toString(),
            token: myUsersApp_Provider.userApp.token.toString(),
            gSpecialLocalDataProvider: gSpecialLocalDataProvider,
          ):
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
            key: ValueKey(coreMainModel.DateUpdate!.millisecondsSinceEpoch.toString()),//DateTime.now().millisecondsSinceEpoch),
            IsStore:  myUsersApp_Provider.userApp.StoreID.toString() ,
            role:myUsersApp_Provider.userApp.role.toString(),
            idUSer:myUsersApp_Provider.userApp.id.toString(),
            coreMainModel:coreMainModel,

            token: myUsersApp_Provider.userApp.token.toString(),
            imagePath: coreMainModel.ListMedia!.firstWhere((element) => element.ViewerType == 'Image', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString(),

            userAppMain:myUsersApp_Provider.userApp,
            gSpecialLocalDataProvider: gSpecialLocalDataProvider,
            titleValueProperty: CentralGetCOREWithTypeFilter().getValueInfoForTitle(context, 'ask', coreMainModel, gSpecialLocalDataProvider),
            titleDepartment: CentralGetCOREWithTypeFilter().getDepartmentForTitle(context, coreMainModel, gSpecialLocalDataProvider),
            titleCategory: CentralGetCOREWithTypeFilter().getCategoriesForTitle(context, coreMainModel, gSpecialLocalDataProvider), onRemove: () {  },
          )

          ,
          MyDivider(coreMainModel: gCoreMainProvider.coreMainModel,),
          loadingBaseConfig==true?
          ChatsUsersInListRooms(
            gSpecialLocalDataProvider :gSpecialLocalDataProvider,
            GeneralListConvMessageModel:GeneralListConvMessageModel,
            coreMainModel:coreMainModel,
            userApp: myUsersApp_Provider.userApp,
            token: myUsersApp_Provider.userApp.token.toString(),
          )
        :
              Center(child: CircularProgressIndicator(),)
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
    return   Consumer<GCoreMainProvider>(
        builder: (context, gCoreMainProvider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:   [
              Expanded(
                child: Divider(
                  thickness: 1,
                ),
              ),
              SizedBox(
                width: 20,
              ),

              Text(
                gCoreMainProvider.isLoading==true?'...'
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
      }
    );
  }
}



class ChatsUsersInListRooms extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final UserApp userApp;
  final String token;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final List<ConvMessageModel> GeneralListConvMessageModel;
    ChatsUsersInListRooms({Key? key, required this.token, required this.coreMainModel, required this.userApp, required this.gSpecialLocalDataProvider, required this.GeneralListConvMessageModel}) : super(key: key);


  @override
  Widget build(BuildContext context) {

    return Expanded(
        child:

        // Consumer<GSpecialLocalDataProvider>(
        //     builder: (context, providerGSpecialLocalDataProvider, child) {
              Consumer<GCoreMainProvider>(
                builder: (context, gCoreMainProvider, child)
                {
                return
                  gCoreMainProvider.isLoading==true?
                      Text('loading...')
                  :
                  gCoreMainProvider.listConversationsModel.length==0?
                  Text('لاتوجد مراسلات')
                      :
                  SlidableAutoCloseBehavior(

                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: gCoreMainProvider.listConversationsModel.length, // Replace with the actual item count
                    itemBuilder: (context, index) {
                     return ItemUserInListRooms(conversationsModel: gCoreMainProvider.listConversationsModel[index],  GeneralListConvMessageModel:GeneralListConvMessageModel,token: token, coreMainModel: coreMainModel, userApp: userApp, WhoInConverstion: gCoreMainProvider.listConversationsModel[index].WhoInConverstion!.firstWhere((test)=>test.id.toString()!=userApp.id.toString(),orElse:()=>UserApp.fromMap(UserApp.staticToJsonID())),);
                    },
                  ),
                );
              }
            )
        //   }
        // )
    );
  }


}

class ItemUserInListRooms extends StatefulWidget {
  final CoreMainModel coreMainModel;
  final ConversationsModel conversationsModel;
  final UserApp userApp;
  final UserApp WhoInConverstion;
  final String token;
  final List<ConvMessageModel> GeneralListConvMessageModel;
  ItemUserInListRooms({Key? key, required this.token, required this.coreMainModel, required this.userApp, required this.WhoInConverstion, required this.GeneralListConvMessageModel, required this.conversationsModel, }) : super(key: key);


  @override
  State<ItemUserInListRooms> createState() => _ItemUserInListRoomsState();
}

class _ItemUserInListRoomsState extends State<ItemUserInListRooms> {

  /*
   ConvMessageModel convMessageModel =providerGSpecialLocalDataProvider.listLocalConvMessageModel.firstWhere((test)=>test.Id_Conversation.toString() ==  gCoreMainProvider.listConversationsModel[index].id.toString(),orElse: ()=> ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID())) ;  //ConvMessageModel.fromMapID(did, gCoreMainProvider.listConversationsModel[])

                      return
   */
  late ConvMessageModel convMessageModelG;
  @override
  void initState() {
    super.initState();
    print('widget.GeneralListConvMessageModel');
    print(widget.GeneralListConvMessageModel.length);
    print(widget.GeneralListConvMessageModel[0].msg_Content);
    print(widget.GeneralListConvMessageModel[0].Id_Conversation);
    print( widget.conversationsModel.id.toString());

    convMessageModelG =widget.GeneralListConvMessageModel.firstWhere((test)=>test.Id_Conversation.toString() ==  widget.conversationsModel.id.toString(),orElse: ()=> ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID())) ;  //ConvMessageModel.fromMapID(did, gCoreMainProvider.listConversationsModel[])

  }
  @override
  Widget build(BuildContext context) {
    return    Slidable(
      key: ValueKey(widget.WhoInConverstion.id.toString()),
      startActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              // Handle delete action
              print('Whatsapp action tapped');
            },
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            icon: Icons.send_time_extension,
            label: 'Whatsapp',
          ),

        ],
      ),
      child:

      GestureDetector(
        onTap: () {
          GCoreMainProvider gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
          gCoreMainProvider.setSingleConversationsModelDirct(widget.conversationsModel);
          gCoreMainProvider.clearAllMessageTochats();
          navigateToChatScreen(context);
          // Navigator.of(context).push(
          //   MaterialPageRoute(
          //     builder: (context) => ChatScreenJuha(),
          //   ),
          // );
        },
        child:
          Consumer<GSpecialLocalDataProvider>(
              builder: (context, providerGSpecialLocalDataProvider, child) {
             ConvMessageModel convMessageModelProv =
             providerGSpecialLocalDataProvider.OnceLocalConvMessageModel.Id_Conversation.toString()==convMessageModelG.Id_Conversation.toString()?providerGSpecialLocalDataProvider.OnceLocalConvMessageModel:
             convMessageModelG;
            return Container(
              key: ValueKey(providerGSpecialLocalDataProvider.updateCounter),
              margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              height: 70,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey, width: 0.5),
              ),
              child:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:   [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          // crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              children: [
                                Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                    child:
                                    convMessageModelProv.id.toString().isNotEmpty?
                                    // timeago.format( convMessageModel.msg_timestampe! , locale: 'ar')
                                    TimeAgoWidget(dateTime: convMessageModelProv.msg_timestampe!)
                                        :
                                    TimeAgoWidget(dateTime: widget.conversationsModel.DateCreated!)
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                widget.WhoInConverstion.role.toString()=='store' ? "متجر" : 'مستخدم',
                                textDirection: TextDirection.rtl,
                                style: TextStyle(color: Colors.orange,fontSize: 10),
                              ),
                              SizedBox(width: 10),
                              Text(
                                widget.WhoInConverstion!.role.toString()=='store'? widget.WhoInConverstion.StoreName.toString():widget.WhoInConverstion!.NameUser.toString() ,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(color: Colors.black),
                              ),
                              SizedBox(width: 10),

                            ],
                          ),
                          SizedBox(height: 4,),
                          //Last msg
                          convMessageModelProv.id.toString().isNotEmpty?
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Container(
                              alignment: Alignment.centerRight,
                              child:   Text(
                                convMessageModelProv.msg_Content.toString(),
                                textDirection: TextDirection.rtl,
                                style: TextStyle(color: Colors.black, fontSize: 10),
                              ),
                            ),
                          )
                              :
                          SizedBox.shrink(),
                        ],
                      ),
                      // SizedBox(width: 4),
                      CircleAvatar(
                        backgroundColor: Colors.grey,
                        radius: 28,


                        backgroundImage:

                        widget.WhoInConverstion!.urlImageAvatar!=null ?
                        Image.network(
                          //userApp.urlImageAvatar!['filename'].toString()
                          // '$imageload${"thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString()}',
                          '$imageload${widget.WhoInConverstion!.role.toString()=='store'?widget.WhoInConverstion.StoreUrlLogo!['filename'].toString():widget.WhoInConverstion!.urlImageAvatar!['filename'].toString()}',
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
                          height: 70,
                          width: 70,
                          // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                          headers: {
                            'Content-Type': 'application/json; charset=UTF-8',
                            'x-auth-token': widget.token.toString(),
                          },



                        ).image
                            :
                        Image.asset("assets/icons/gallery.png").image,
                      ),
                    ],
                  )
                ],
              ),
            );
          }
        ),
      ),
    );
  }


}
