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

class ItemUserInListRooms extends StatefulWidget {
  final CoreMainModel coreMainModel;
  final ConversationsModel conversationsModel;
  final UserApp userApp;
  final UserApp WhoInConverstion;
  final String token;
  final List<ConvMessageModel> GeneralListConvMessageModel;
  ItemUserInListRooms({
    Key? key,
    required this.token,
    required this.coreMainModel,
    required this.userApp,
    required this.WhoInConverstion,
    required this.GeneralListConvMessageModel,
    required this.conversationsModel,
  }) : super(key: key);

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

    convMessageModelG = widget.GeneralListConvMessageModel.firstWhere(
        (test) =>
            test.Id_Conversation.toString() ==
            widget.conversationsModel.id.toString(),
        orElse: () => ConvMessageModel.fromMap(ConvMessageModel
            .staticToJsonID())); //ConvMessageModel.fromMapID(did, gCoreMainProvider.listConversationsModel[])
  }

  @override
  Widget build(BuildContext context) {
    return Slidable(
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
      child: GestureDetector(
        onTap: () {
          GCoreMainProvider gCoreMainProvider =
              Provider.of<GCoreMainProvider>(context, listen: false);
          gCoreMainProvider
              .setSingleConversationsModelDirct(widget.conversationsModel);
          gCoreMainProvider.clearAllMessageTochats();
          navigateToChatScreen(context);
          // Navigator.of(context).push(
          //   MaterialPageRoute(
          //     builder: (context) => ChatScreenJuha(),
          //   ),
          // );
        },
        child: Consumer<GSpecialLocalDataProvider>(
            builder: (context, providerGSpecialLocalDataProvider, child) {
          ConvMessageModel convMessageModelProv =
              providerGSpecialLocalDataProvider
                          .OnceLocalConvMessageModel.Id_Conversation
                          .toString() ==
                      convMessageModelG.Id_Conversation.toString()
                  ? providerGSpecialLocalDataProvider.OnceLocalConvMessageModel
                  : convMessageModelG;
          return Container(
            key: ValueKey(providerGSpecialLocalDataProvider.updateCounter),
            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            height: 70,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey, width: 0.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 4.0),
                                  child: convMessageModelProv.id
                                          .toString()
                                          .isNotEmpty
                                      ?
                                      // timeago.format( convMessageModel.msg_timestampe! , locale: 'ar')
                                      TimeAgoWidget(
                                          dateTime: convMessageModelProv
                                              .msg_timestampe!)
                                      : TimeAgoWidget(
                                          dateTime: widget.conversationsModel
                                              .DateCreated!)),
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
                              widget.WhoInConverstion.role.toString() == 'store'
                                  ? "متجر"
                                  : 'مستخدم',
                              textDirection: TextDirection.rtl,
                              style:
                                  TextStyle(color: Colors.orange, fontSize: 10),
                            ),
                            SizedBox(width: 10),
                            Text(
                              widget.WhoInConverstion.role.toString() == 'store'
                                  ? widget.WhoInConverstion.StoreName.toString()
                                  : widget.WhoInConverstion.NameUser.toString(),
                              textDirection: TextDirection.rtl,
                              style: TextStyle(color: Colors.black),
                            ),
                            SizedBox(width: 10),
                          ],
                        ),
                        SizedBox(
                          height: 4,
                        ),
                        //Last msg
                        convMessageModelProv.id.toString().isNotEmpty
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    convMessageModelProv.msg_Content.toString(),
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 10),
                                  ),
                                ),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    // SizedBox(width: 4),
                    CircleAvatar(
                      backgroundColor: Colors.grey,
                      radius: 28,
                      backgroundImage: widget.WhoInConverstion.urlImageAvatar !=
                              null
                          ? Image.network(
                              //userApp.urlImageAvatar!['filename'].toString()
                              // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',
                              '${firebaseUploadPublicUrl(widget.WhoInConverstion.role.toString() == 'store' ? widget.WhoInConverstion.StoreUrlLogo!['filename'].toString() : widget.WhoInConverstion.urlImageAvatar!['filename'].toString())}',
                              loadingBuilder: (BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress) {
                                if (loadingProgress == null) {
                                  return child;
                                }
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                .cumulativeBytesLoaded /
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
                              height: 70,
                              width: 70,
                              // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                              headers: {
                                'Content-Type':
                                    'application/json; charset=UTF-8',
                                'x-auth-token': widget.token.toString(),
                              },
                            ).image
                          : Image.asset("assets/icons/gallery.png").image,
                    ),
                  ],
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}
