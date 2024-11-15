import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/hayderWid/TimerAgoWid.dart';
import 'package:juhacar/main.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Ask_View_widget.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Core_view_widget.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemInConversationsRoom/chat_screen.dart';
import 'package:juhacar/pages/aaaMapPage/message/goToMessageService.dart';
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
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    coreMainModel = gCoreMainProvider.coreMainModel;
    getDataOfConversations();
  }
  Future<void> getDataOfConversations() async{
    //BuildContext context,String CoreOrAsk, String coreId,String OwnerID
    // if(widget.ConversationsIDFRomFCM != null){
    //   await gCoreMainProvider.getListConversationsModelForCoreId(context,coreMainModel.CoreOrAsk.toString(),coreMainModel.id.toString());
    //
    //   gCoreMainProvider.setSingleConversationsModelDirct(gCoreMainProvider.listConversationsModel.firstWhere((test)=>test.id.toString()==widget.ConversationsIDFRomFCM.toString()));
    //   gCoreMainProvider.clearAllMessageTochats();
    //   MyApp.navigatorKey.currentState!.push(
    //     MaterialPageRoute(
    //       builder: (context) => ChatScreenJuha(),
    //     ),
    //   );
    //
    // }else{
    await  Future.microtask(() => gCoreMainProvider.getListConversationsModelForCoreId(context,coreMainModel.CoreOrAsk.toString(),coreMainModel.id.toString()

        //    ,coreMainModel.StoreId.toString()// اذا تبقيه معناه يجيب فقط موظف الشركة مو كل مرايلات الشركة
      ));
    if(widget.ConversationsIDFRomFCM!=null && widget.ConversationsIDFRomFCM!.isNotEmpty){
      GCoreMainProvider gCoreMainProvidertmp = Provider.of<GCoreMainProvider>(context, listen: false);
      gCoreMainProvidertmp.setSingleConversationsModelDirct(gCoreMainProvidertmp.listConversationsModel.firstWhere((test)=>test.id.toString()==widget.ConversationsIDFRomFCM.toString(),orElse: ()=>ConversationsModel.fromMapID('did', ConversationsModel.staticToJsonID())));
      gCoreMainProvidertmp.clearAllMessageTochats();
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ChatScreenJuha(),
        ),
      );

    }
    // }
  

  }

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
          ChatUsersRoom(
            gSpecialLocalDataProvider :gSpecialLocalDataProvider,
            coreMainModel:coreMainModel,
            userApp: myUsersApp_Provider.userApp,
            token: myUsersApp_Provider.userApp.token.toString(),
          )],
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

class ChatUsersRoom extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final UserApp userApp;
  final String token;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
    ChatUsersRoom({Key? key, required this.token, required this.coreMainModel, required this.userApp, required this.gSpecialLocalDataProvider}) : super(key: key);


  @override
  Widget build(BuildContext context) {

    return Expanded(
        child:
        Consumer<GSpecialLocalDataProvider>(
            builder: (context, providerGSpecialLocalDataProvider, child) {
            return Consumer<GCoreMainProvider>(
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
                      ConvMessageModel convMessageModel =providerGSpecialLocalDataProvider.listLocalConvMessageModel.firstWhere((test)=>test.Id_Conversation.toString() ==  gCoreMainProvider.listConversationsModel[index].id.toString(),orElse: ()=> ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID())) ;  //ConvMessageModel.fromMapID(did, gCoreMainProvider.listConversationsModel[])

                      return Slidable(
                        key: ValueKey(index),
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
                            // SlidableAction(
                            //   onPressed: (context) {
                            //     // Handle delete action
                            //     print('Delete action tapped');
                            //   },
                            //   backgroundColor: Colors.red,
                            //   foregroundColor: Colors.white,
                            //   icon: Icons.delete,
                            //   label: 'Delete',
                            // ),
                            // SlidableAction(
                            //   onPressed: (context) {
                            //     // Handle archive action
                            //     print('Archive action tapped');
                            //   },
                            //   backgroundColor: Colors.blue,
                            //   foregroundColor: Colors.white,
                            //   icon: Icons.archive,
                            //   label: 'Archive',
                            // ),
                          ],
                        ),
                        child:

                        GestureDetector(
                          onTap: () {

                            gCoreMainProvider.setSingleConversationsModelDirct(gCoreMainProvider.listConversationsModel[index]);
                            gCoreMainProvider.clearAllMessageTochats();
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => ChatScreenJuha(),
                                ),
                              );
                          },
                          child:
                          Container(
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
                                                convMessageModel.id.toString().isNotEmpty?
                                                // timeago.format( convMessageModel.msg_timestampe! , locale: 'ar')
                                                TimeAgoWidget(dateTime: convMessageModel.msg_timestampe!)
                                                    :
                                                TimeAgoWidget(dateTime: gCoreMainProvider.listConversationsModel[index].DateCreated!)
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
                                              gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].role.toString()=='store' ? "متجر" : 'مستخدم',
                                              textDirection: TextDirection.rtl,
                                              style: TextStyle(color: Colors.orange,fontSize: 10),
                                            ),
                                            SizedBox(width: 10),
                                            Text(
                                              gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].role.toString()=='store'? gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].StoreName.toString():gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].NameUser.toString() ,
                                              textDirection: TextDirection.rtl,
                                              style: TextStyle(color: Colors.black),
                                            ),
                                            SizedBox(width: 10),

                                          ],
                                        ),
                                        SizedBox(height: 4,),
                                        //Last msg
                                        convMessageModel.id.toString().isNotEmpty?
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 10),
                                          child: Container(
                                            alignment: Alignment.centerRight,
                                            child:   Text(
                                              convMessageModel.msg_Content.toString(),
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

                                            gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].urlImageAvatar!=null ?
                                            Image.network(
                                              //userApp.urlImageAvatar!['filename'].toString()
                                              // '$imageload${"thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString()}',
                                              '$imageload${gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].role.toString()=='store'?gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].StoreUrlLogo!['filename'].toString():gCoreMainProvider.listConversationsModel[index].WhoInConverstion![0].urlImageAvatar!['filename'].toString()}',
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
                                                'x-auth-token': token.toString(),
                                              },



                                            ).image
                                                :
                                            Image.asset("assets/icons/gallery.png").image,
                                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }
            );
          }
        )
    );
  }

  // gotoMessage(BuildContext context){
  //   Navigator.of(context).push(
  //     MaterialPageRoute(
  //       builder: (context) => ChatScreenJuha(),
  //     ),
  //   );
  // }
}
