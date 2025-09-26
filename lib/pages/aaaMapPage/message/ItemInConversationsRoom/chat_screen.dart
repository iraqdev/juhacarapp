import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:intl/intl.dart' as intelD;
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/ProfileStoreOrUserDir/MainProfileStoreOrUser.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Ask_View_widget.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemCoreOrAskView/TopItem_Core_view_widget.dart';
import 'package:juhacar/provider/GAChatListenerAndRoomId.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:uuid/uuid.dart';

var uuid = Uuid();
final RouteObserver<PageRoute> routeObserverChat = RouteObserver<PageRoute>();

class ChatScreenJuha extends StatefulWidget {
  const ChatScreenJuha({Key? key}) : super(key: key);
  @override
  State<ChatScreenJuha> createState() => _ChatScreenJuhaState();
}

class _ChatScreenJuhaState extends State<ChatScreenJuha>
    with RouteAware, WidgetsBindingObserver {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserverChat.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void didPushNext() {
    print('didPushNext');
    // _controllerMessage.dispose();

    // Cancel the keyboard visibility subscription
    _keyboardVisibilitySubscription.cancel();

    // Remove the scroll listener
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();

    closePreviousSocket();
    // Leave the room
    _leaveRoom();

    // Remove the widget observer
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didPopNext() {
    print('didPopNext: Returning to ChatScreenJuha.');
    print('didPopNext');
    // Reinitialize resources
    _controllerMessage.addListener(() {
      if (mounted) setState(() {});
    });

    // _scrollController.addListener(_onScroll);
    // Reinitialize the ScrollController
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    keyboardVisibilityController = KeyboardVisibilityController();
    _keyboardVisibilitySubscription =
        keyboardVisibilityController.onChange.listen((bool visible) {
      isKeyboardOpen = visible;
    });

    socketService.socket.on('new_message', _listenMessage);
    _joinRoom(_currentRoomId);

    WidgetsBinding.instance.addObserver(this);

    // Reload data if needed

    WidgetsBinding.instance.addPostFrameCallback((_) {
      gCoreMainProvider.clearAllMessageTochats();
      gCoreMainProvider.setSingleConversationsModelDirct(conversationsModel);
      gCoreMainProvider.setSinglecoreMainModelDirct(coreMainModel);
      getChatInConversations();
    });
  }

  // void _setupSocketListeners() {
  //   socketService.socket.on('new_message', _listenMessage);
  //   socketService.socket.on('user_joined', (userId) {
  //     if (userId == OwnerIdUser) {
  //       setState(() => _isUserOnline = true);
  //     }
  //   });
  //   socketService.socket.on('user_left', (userId) {
  //     if (userId == OwnerIdUser) {
  //       setState(() => _isUserOnline = false);
  //     }
  //   });
  // }
  bool _isUserOnline = false;
  bool isKeyboardOpen = false;
  late GCoreMainProvider gCoreMainProvider;
  late MyUsersApp_Provider myUsersApp_Provider;
  late GAChatListenerAndRoomId gaChatListenerAndRoomId;
  final TextEditingController _controllerMessage = TextEditingController();
  ScrollController _scrollController = ScrollController();
  int _currentPage = 0;
  final int _pageSize = 50;
  bool _isLoadingMore = false;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late UserApp myUserApp;
  late CoreMainModel coreMainModel;
  late ConversationsModel conversationsModel;
  late SocketService socketService;
  late KeyboardVisibilityController keyboardVisibilityController;
  late StreamSubscription<bool>
      _keyboardVisibilitySubscription; // Declare the variable here

  void _listenMessage(dynamic data) {
    try {
      if (data['typeAct'] == 'Add') {
        print('add----add');
        print(data['DataOpj']);
        ConvMessageModel msj = ConvMessageModel.fromMap(data['DataOpj']);
        print('id = ${msj.id}');
        gCoreMainProvider.addMessageTochats(context, msj);
        print(gCoreMainProvider.listConversationsModel.length);
        // Insert the message into the JuhaDataBase
        // JuhaDataBase.instance.create( msj)
        gSpecialLocalDataProvider
            .replaceMessageIfCoreAndConversationMatch(msj)
            .then((_) {
          // Refresh the list in the provider after successful insertion
          print('insert to light');
        }).catchError((error) {
          // Handle potential database insertion errors
          print('Error inserting message: $error');
          // You might want to display an error message to the user or log the error
        });
      } else if (data['typeAct'] == 'delete') {
        ConvMessageModel msj = ConvMessageModel.fromMap(data['DataOpj']);
        gCoreMainProvider.removeMessageFromChats(msj);
        // Delete the message from the JuhaDataBase
        JuhaDataBase.instance
            .delete(msj.id ?? '', ConvMessageModel())
            .then((_) {
          // Refresh the list in the provider after successful deletion
          gSpecialLocalDataProvider.getLocalMessageModel();
        }).catchError((error) {
          // Handle potential database deletion errors
          print('Error deleting message: $error');
        });
      } else if (data['typeAct'] == 'update') {
        ConvMessageModel msj = ConvMessageModel.fromMap(data['DataOpj']);
        gCoreMainProvider.updateMessageInChats(msj);

        // Update the message in the JuhaDataBase
        JuhaDataBase.instance.update(msj).then((_) {
          // Refresh the list in the provider after successful update
          gSpecialLocalDataProvider.getLocalMessageModel();
        }).catchError((error) {
          // Handle potential database update errors
          print('Error updating message: $error');
        });
      }
    } catch (exp) {
      print(exp.toString());
    }
  }

  String _currentRoomId = "";

  Future<void> _sendMessageSok(
      ConvMessageModel convMessageModelSok, UserApp userAppSok) async {
    print('send message to server');

    String idtmp = uuid.v4();
    NotificationModel notificationModel =
        NotificationModel.fromMapID(idtmp, NotificationModel.staticToJsonID());
    notificationModel.Index = 0;
    notificationModel.receiver_id = convMessageModelSok.ReceiverID.toString();
    notificationModel.sender_id = myUsersApp_Provider.userApp.id;
    notificationModel.sender_name =
        myUsersApp_Provider.userApp.role.toString() == 'store'
            ? myUsersApp_Provider.userApp.StoreName.toString()
            : myUsersApp_Provider.userApp.NameUser.toString();
    notificationModel.sender_image =
        myUsersApp_Provider.userApp.role.toString() == 'store'
            ? myUsersApp_Provider.userApp.StoreUrlLogo!['filename']
            : myUsersApp_Provider.userApp.urlImageAvatar!['filename'];
    notificationModel.sender_type = myUsersApp_Provider.userApp.role;
    notificationModel.title = convMessageModelSok.msg_Content.toString();
    notificationModel.target_url = 'chatroom';
    notificationModel.status = 'new';
    notificationModel.created_at = DateTime.now().toUtc();
    notificationModel.seen_at = DateTime.now().toUtc();
    notificationModel.expire_at = DateTime.now().toUtc().add(Duration(days: 1));
    notificationModel.CoreOrAsk = coreMainModel.CoreOrAsk.toString();
    notificationModel.idObject = convMessageModelSok.CoreId.toString();
    notificationModel.mediaObject = '';
    notificationModel.titleObject =
        convMessageModelSok.Id_Conversation.toString();
    notificationModel.ActionType = 'message'; //like view message
    notificationModel.typeMedia = '';
    /*
       'NotiID':idtmp,
       'NotiForReceiver':notificationModel.toJsonID()
       */

    socketService.socket.emit(
        'new_message',
        //collection,doc,_id,typeAct,typeOpj,sender
        {
          'roomId': _currentRoomId,
          'coreMainModelId': convMessageModelSok.CoreId.toString(),
          'conversationId': convMessageModelSok.Id_Conversation.toString(),
          'collection': ConvMessageModel.staticNameCollection(),
          'DataOpj': convMessageModelSok.toJsonID(),
          'listimage': [], // Doc Id
          'id': convMessageModelSok.id.toString(), // Room Id
          'typeAct': 'Add',
          'typeOpj': ConvMessageModel.staticNameCollection(),
          'SenderId': convMessageModelSok.SenderID,
          'SenderName': myUsersApp_Provider.userApp.role.toString() == 'store'
              ? myUsersApp_Provider.userApp.StoreName.toString()
              : myUsersApp_Provider.userApp.NameUser.toString(),
          'SenderImageUrl':
              myUsersApp_Provider.userApp.role.toString() == 'store'
                  ? myUsersApp_Provider.userApp.StoreUrlLogo!['filename']
                  : myUsersApp_Provider.userApp.urlImageAvatar!['filename'],
          'ReceiverID': convMessageModelSok.ReceiverID,
          'NotiID': idtmp,
          'NotiForReceiver': notificationModel.toJsonID()
        });
  }

  void _joinRoom(String roomId) {
    socketService.socket.emit('join_room', roomId);
  }

  void _leaveRoom() {
    print('leave_room ' + _currentRoomId);
    socketService.socket.emit('leave_room', _currentRoomId);
  }

  Future<void> setSeenAllNotiForThisConverstion() async {
    int r = await JuhaDataBase.instance
        .updateNotificationStatusToSeenByCoreIdFN_And_Id_ConversationFN(
            coreMainModel.id.toString(), conversationsModel.id.toString());
    gSpecialLocalDataProvider.getLocalNotificationModel();
  }

  Future<void> getChatInConversations() async {
    // print('getChatInConversations load');
    // print(coreMainModel.id.toString());
    // print(conversationsModel.id.toString());

    if (_isLoadingMore) return;

    setSeenAllNotiForThisConverstion();
    _isLoadingMore = true;

    int lengthCurrentList = gCoreMainProvider.listConvMessageModel.length;
    await gCoreMainProvider.getListMessageForSingleConversationsId(
      context,
      conversationsModel.id.toString(),
      _currentPage,
      _pageSize,
    );
    if (_currentPage == 0 &&
        gCoreMainProvider.listConvMessageModel.length > 0) {
      gSpecialLocalDataProvider
          .replaceMessageIfCoreAndConversationMatch(
              gCoreMainProvider.listConvMessageModel[0])
          .then((_) {
        print('insert to light');
      }).catchError((error) {
        // Handle potential database insertion errors
        print('Error inserting message: $error');
        // You might want to display an error message to the user or log the error
      });
    }

    _isLoadingMore = false;

    int lengthNexttList = gCoreMainProvider.listConvMessageModel.length;

    if (lengthNexttList - lengthCurrentList < _pageSize) {
      // Fetched fewer messages than expected, likely reached the end
      _isLoadingMore = false; // Stop further loading attempts
      // You might want to display a message to the user indicating that all messages have been loaded
    } else {
      _currentPage++;
    }
    // //يتحقق اذا جلب كامل السيت او به نقص
    // // اذا به نقص ستتولد مشكلة وهي تراكم القديم او عدم جلب الحديث
    // if((lengthCurrentList+_pageSize)==lengthNexttList){
    //   _currentPage++;
    // }
  }

  void _onScroll() {
    // if (_scrollController.position.atEdge && _scrollController.position.pixels  <= 10) {
    if (_scrollController.position.atEdge &&
        _scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent) {
      getChatInConversations();
    }
  }

  void sendMessage() {
    if (_controllerMessage.text.toString().trim().isEmpty) return;

    ConvMessageModel convMessageModel =
        ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID());
    convMessageModel.msg_Content = _controllerMessage.text;
    convMessageModel.SenderID = myUserApp.id.toString();
    //userApp.role == 'store'? userApp.StoreID : userApp.id;
    convMessageModel.CoreId = coreMainModel.id;
    convMessageModel.Id_Conversation = conversationsModel.id;
    convMessageModel.msg_timestampe = DateTime.now().toUtc();
    convMessageModel.Status_Del = 0;
    convMessageModel.ReceiverID = myUserApp.id.toString() ==
            conversationsModel.IntrestedInCoreUserId.toString()
        ? conversationsModel.OwnerCoreUserId.toString()
        : conversationsModel.IntrestedInCoreUserId.toString();

    //    (conversationsModel.FromCoreOrAsk == 'core' &&   userApp.id.toString() == conversationsModel.IntrestedInCoreUserId.toString())
    // ? conversationsModel.OwnerCoreUserId.toString()
    // : (conversationsModel.FromCoreOrAsk == 'ask' &&  userApp.role == 'store')
    // ? conversationsModel.OwnerCoreUserId.toString()
    // : conversationsModel.IntrestedInCoreUserId.toString();
    _sendMessageSok(convMessageModel, myUserApp);
    // gCoreMainProvider.sendMessage(context, convMessageModel, userApp);
    _controllerMessage.clear();
  }

  // AVatar for other in chat

  String token = '';

  String otherURlAvataOwner = '';
  String OtherNameOwner = '';
  String OtherIdUser = ''; // coreMainModel.UserId.toString().trim();
  String OtherIdStore = ''; // coreMainModel.StoreId.toString().trim();
  String goToStoreOrUser = '';
  bool haveText = false;
  // if(coreMainModel.UserId.toString().trim()==coreMainModel.StoreId.toString().trim()){
  // URlAvataOwner = coreMainModel.UserImg!.filename.toString();
  // NameOwner     = coreMainModel.UserName.toString();
  // goToStoreOrUser='user';
  //
  // }else{
  // URlAvataOwner = coreMainModel.StoreImgLogo!.filename.toString();
  // NameOwner     = coreMainModel.StoreName.toString();
  // goToStoreOrUser='store';
  //
  // }
  @override
  void initState() {
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gaChatListenerAndRoomId =
        Provider.of<GAChatListenerAndRoomId>(context, listen: false);

    myUserApp = myUsersApp_Provider.userApp;
    token = myUsersApp_Provider.userApp.token.toString();
    gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    coreMainModel = gCoreMainProvider.coreMainModel;
    conversationsModel = gCoreMainProvider.conversationsModel;

    //most detect if yoy
    //يتحقق هل هو صاحب الكور
    //   اذا لا فيكمل على نفس الشروط بالاعتماد على بيانات الكور كونها تخزن بيانات صاحبها
    // اذا نعم فيجب اخذ بيانات من يراسله من قاذمة المستخدمين الموجودين بالمحادثة
    // if(!checkOwner.checkOwnerByIDForCore(myUserApp, coreMainModel)){
    //
    //     OtherIdUser = coreMainModel.UserId.toString().trim();
    //     OtherIdStore =  coreMainModel.StoreId.toString().trim();
    //   if(coreMainModel.UserId.toString().trim()==coreMainModel.StoreId.toString().trim()){
    //     otherURlAvataOwner = coreMainModel.UserImg!.filename.toString();
    //     OtherNameOwner     = coreMainModel.UserName.toString();
    //     goToStoreOrUser='user';
    //
    //   }else{
    //     otherURlAvataOwner = coreMainModel.StoreImgLogo!.filename.toString();
    //     OtherNameOwner     = coreMainModel.StoreName.toString();
    //     goToStoreOrUser='store';
    //
    //   }
    // }else
    // {
    print('conversationsModel.WhoInConverstion.length');
    print(conversationsModel.WhoInConverstion!.length);
    UserApp userAppInConverstion = conversationsModel.WhoInConverstion == null
        ? UserApp.fromMap(UserApp.staticToJsonID())
        : conversationsModel.WhoInConverstion!.firstWhere(
            (test) => test.id.toString() != myUserApp.id.toString(),
            orElse: () => UserApp.fromMap(UserApp.staticToJsonID()));
    goToStoreOrUser = userAppInConverstion.role.toString();
    OtherIdUser = userAppInConverstion.id.toString().trim();
    OtherIdStore = userAppInConverstion.StoreID.toString().trim();
    if (goToStoreOrUser == 'user') {
      otherURlAvataOwner =
          userAppInConverstion.urlImageAvatar!['filename'].toString();
      OtherNameOwner = userAppInConverstion.NameUser.toString();
    } else {
      otherURlAvataOwner =
          userAppInConverstion.StoreUrlLogo!['filename'].toString();
      OtherNameOwner = userAppInConverstion.StoreName.toString();
    }

    // }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getChatInConversations();
    });

    keyboardVisibilityController = KeyboardVisibilityController();
    _keyboardVisibilitySubscription =
        keyboardVisibilityController.onChange.listen((bool visible) {
      // setState(() {
      //   if (mounted) {
      isKeyboardOpen = visible;
      //   }
      // });
    });

    _scrollController.addListener(_onScroll);
    socketService = Provider.of<SocketService>(context, listen: false);
    _currentRoomId = 'chatroom_${conversationsModel.MergedId}';
    _joinRoom(_currentRoomId);
    gaChatListenerAndRoomId.SetIsOpenVal(true, _currentRoomId);
    buildconnect();
    // socketService.socket.on('user_joined', (userId) => print('User $userId joined room $_currentRoomId'));
    // socketService.socket.on('user_joined', (userId) {
    //   print('user_joined');
    //   print(myUserApp.id);
    //   print(userId);
    //
    // });
    // socketService.socket.on('user_left', (userId) => print('User $userId left room $_currentRoomId'));
    // socketService.socket.on('user_left', (userId){
    //   print('user_left');
    //   print(myUserApp.id);
    //   print(userId);
    // });

    _controllerMessage.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    WidgetsBinding.instance.addObserver(this);
  }

  void buildconnect() {
    Future.delayed(Duration(milliseconds: 500), () {
      socketService.socket.on('new_message', _listenMessage);

      // Emit the event with roomId and otherUserId as part of a single data object
      socketService.socket.emit('check_online_status', {
        'roomId': _currentRoomId,
        'otherUserId': OtherIdUser,
      });
      // Listen for the result of the online status check
      socketService.socket.on('online_status', (data) {
        print('online_status');
        print(data);

        // Ensure the widget is still mounted before calling setState
        if (mounted && data['userId'] == OtherIdUser) {
          setState(() {
            _isUserOnline = data['isOnline'] ??
                false; // Assign false if data['isOnline'] is null
          });
        }
      });

      // Listen for user_joined and user_left events
      socketService.socket.on('user_joined', (userId) {
        if (userId == OtherIdUser) {
          setState(() {
            _isUserOnline = true;
          });
        }
      });

      socketService.socket.on('user_left', (userId) {
        if (userId == OtherIdUser) {
          setState(() {
            _isUserOnline = false;
          });
        }
      });
    });
  }

  void closePreviousSocket() {
    socketService.socket.off('new_message', _listenMessage);
    // Remove socket listeners
    socketService.socket.off('online_status');
    socketService.socket.off('user_joined');
    socketService.socket.off('user_left');
  }

  @override
  void dispose() {
    // // Remove socket listeners
    // socketService.socket.off('online_status');
    // socketService.socket.off('user_joined');
    // socketService.socket.off('user_left');
    // socketService.socket.off('new_message', _listenMessage);

    // // Remove the socket listeners when the widget is disposed
    // socketService.socket.off('online_status');
    // socketService.socket.off('user_joined');
    // socketService.socket.off('user_left');
    // socketService.socket.off('new_message', _listenMessage);
    //
    // _scrollController.dispose();
    // _leaveRoom();
    // _keyboardVisibilitySubscription.cancel();
    // WidgetsBinding.instance.removeObserver(this);
    // Dispose TextEditingController
    _controllerMessage.dispose();

    // Cancel the keyboard visibility subscription
    _keyboardVisibilitySubscription.cancel();

    // Remove the scroll listener
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();

    closePreviousSocket();
    // Leave the room
    _leaveRoom();

    // Remove the widget observer
    WidgetsBinding.instance.removeObserver(this);

    routeObserverChat.unsubscribe(this);
    gaChatListenerAndRoomId.SetIsOpenVal(false, '');

    super.dispose();
  }

  // ... (handle app lifecycle events as needed, potentially reconnecting and rejoining the room)
  // WidgetsBindingObserver   ,
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    print('didChangeAppLifecycleState chat');
    if (state == AppLifecycleState.resumed) {
      // // App is back in the foreground
      // _joinRoom(_currentRoomId); // Rejoin the room
      socketService.socket.on('new_message',
          _listenMessage); // Re-add the listener (if you removed it in paused state)
    } else if (state == AppLifecycleState.paused) {
      // // App is in the background
      // // Optionally handle pausing the socket or leaving the room
      // _leaveRoom();  // Leave the room (if needed to conserve resources)
      socketService.socket.off(
          'new_message', _listenMessage); // Remove the listener (if needed)
    }
    // You can also handle other lifecycle states like inactive or detached if needed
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
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => JuhaProfilePage(
                          StoreIdOut: OtherIdStore,
                          UserIdOut: OtherIdUser,
                          typeObjectComT: goToStoreOrUser,
                        )), // Replace YourNextPage with the page you want to navigate to
              );
            },
            child: Container(
              height: 64,
              width: MediaQuery.of(context).size.width * 0.75,
              margin: const EdgeInsets.symmetric(horizontal: 15),
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(10)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey,
                        radius: 22,
                        backgroundImage: otherURlAvataOwner.isNotEmpty
                            ? Image.network(
                                '$imageload${otherURlAvataOwner.toString()}',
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
                                fit: BoxFit.fitHeight,
                                errorBuilder:
                                    (context, exception, stackTrack) => Icon(
                                  Icons.error,
                                  size: 32,
                                ),
                                height: 32,
                                width: 32,
                                // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                headers: {
                                  'Content-Type':
                                      'application/json; charset=UTF-8',
                                  'x-auth-token': token.toString(),
                                },
                              ).image
                            : Image.asset("assets/icons/gallery.png").image,
                        child: otherURlAvataOwner.isEmpty
                            ? Icon(Icons.error,
                                size:
                                    32) // Display an icon when image URL is empty
                            : null,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            OtherNameOwner.toString(),
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                                height: 1.0,
                                color: ColorsConstant.eerieBlack,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 4,
                          ),
                          Text(
                            _isUserOnline
                                ? 'Online'
                                : 'Offline', // Show online/offline status
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              height: 1.0,
                              letterSpacing: 1.2,
                              color: _isUserOnline
                                  ? ColorsConstant.appGreen
                                  : ColorsConstant
                                      .graniteGray, // Color changes based on status
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: Text('')),
          Row(
            children: [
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
        ],
      ),
      body: Column(
        children: [
          (isKeyboardOpen)
              ? const SizedBox()
              : coreMainModel.CoreOrAsk.toString() == 'core'
                  ? TopItemCoreViewWidget(
                      coreMainModel: coreMainModel,
                      userAppMain: myUsersApp_Provider.userApp,
                      userID: myUsersApp_Provider.userApp.id.toString(),
                      token: myUsersApp_Provider.userApp.token.toString(),
                      gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                    )
                  :
                  // TopItem_Ask_View(
                  //   userAppMain: myUsersApp_Provider.userApp,
                  //   role: myUsersApp_Provider.userApp.role.toString(),
                  //   idUSer:myUsersApp_Provider.userApp.id.toString(),
                  //   token: myUsersApp_Provider.userApp.token.toString(),
                  //   coreMainModel: coreMainModel,
                  //   imagePath: coreMainModel.ListMedia!.firstWhere((element) => element.ViewerType == 'Image', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString(),
                  //   gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                  //   titleValueProperty: CentralGetCOREWithTypeFilter().getValueInfoForTitle(context, 'ask', coreMainModel, gSpecialLocalDataProvider),
                  //   titleDepartment: CentralGetCOREWithTypeFilter().getDepartmentForTitle(context, coreMainModel, gSpecialLocalDataProvider),
                  //   titleCategory: CentralGetCOREWithTypeFilter().getCategoriesForTitle(context, coreMainModel, gSpecialLocalDataProvider),
                  // )
                  TopItem_Ask_View(
                      // userAppMain: myUsersApp_Provider.userApp,
                      // role: myUsersApp_Provider.userApp.role.toString(),
                      // idUSer:myUsersApp_Provider.userApp.id.toString(),
                      // token: myUsersApp_Provider.userApp.token.toString(),
                      // coreMainModel: coreMainModel,
                      // imagePath: coreMainModel.ListMedia!.firstWhere((element) => element.ViewerType == 'Image', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString(),
                      // gSpecialLocalDataProvider: gSpecialLocalDataProvider,
                      // titleValueProperty: CentralGetCOREWithTypeFilter().getValueInfoForTitle(context, 'ask', coreMainModel, gSpecialLocalDataProvider),
                      // titleDepartment: CentralGetCOREWithTypeFilter().getDepartmentForTitle(context, coreMainModel, gSpecialLocalDataProvider),
                      // titleCategory: CentralGetCOREWithTypeFilter().getCategoriesForTitle(context, coreMainModel, gSpecialLocalDataProvider),
                      key: ValueKey(coreMainModel
                          .DateUpdate!.millisecondsSinceEpoch
                          .toString()), //DateTime.now().millisecondsSinceEpoch),
                      IsStore: myUsersApp_Provider.userApp.StoreID.toString(),
                      role: myUsersApp_Provider.userApp.role.toString(),
                      idUSer: myUsersApp_Provider.userApp.id.toString(),
                      coreMainModel: coreMainModel,

                      token: myUsersApp_Provider.userApp.token.toString(),
                      imagePath: coreMainModel.ListMedia!
                          .firstWhere(
                              (element) => element.ViewerType == 'Image',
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
                          .getDepartmentForTitle(context, coreMainModel,
                              gSpecialLocalDataProvider),
                      titleCategory: CentralGetCOREWithTypeFilter()
                          .getCategoriesForTitle(context, coreMainModel,
                              gSpecialLocalDataProvider),
                      onRemove: () {},
                    ),
          (isKeyboardOpen) ? const SizedBox() : const MyDivider(),
          Expanded(
              child: ChatList(
                  userApp: myUsersApp_Provider.userApp,
                  scrollController: _scrollController)),
        ],
      ),
      bottomNavigationBar: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: ColorsConstant.whiteWithGray,
              border: Border.all(
                color: Colors.blue,
                width: 1.0,
              ),
            ),
            child: TextField(
              controller: _controllerMessage,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'اكتب رسالة',
                hintStyle: TextStyle(color: ColorsConstant.graniteGray2),
                prefixIcon: GestureDetector(
                  onTap:
                      _controllerMessage.text.isNotEmpty ? sendMessage : null,
                  child: Image.asset(
                    ImageLinksConstant.sendIcon,
                    height: 10,
                    color:
                        Colors.blue, //_controllerMessage.text.isNotEmpty?null:
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyDivider extends StatelessWidget {
  const MyDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Divider(
        thickness: 1,
      ),
    );
  }
}

class ChatList extends StatelessWidget {
  final UserApp userApp;
  final ScrollController scrollController;

  const ChatList(
      {Key? key, required this.userApp, required this.scrollController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<GCoreMainProvider>(
      builder: (context, gCoreMainProviderC, child) {
        return gCoreMainProviderC.listConvMessageModel.isEmpty
            ? const ChatEmpty()
            : ListView.builder(
                controller: scrollController,
                reverse: true,
                itemCount: gCoreMainProviderC.listConvMessageModel.length + 1,
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: 10),
                itemBuilder: (context, index) {
                  if (index == gCoreMainProviderC.listConvMessageModel.length) {
                    return (index ==
                                gCoreMainProviderC
                                    .listConvMessageModel.length &&
                            gCoreMainProviderC.isLoading)
                        ? Container(
                            // Add some padding for visual separation
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 8.0), // Add vertical padding as well
                            child: const Center(
                              // Center the indicator horizontally
                              child: CircularProgressIndicator(),
                            ),
                          )
                        : SizedBox.shrink();
                  } else {
                    var message =
                        gCoreMainProviderC.listConvMessageModel[index];
                    return message.SenderID.toString() == userApp.id.toString()
                        //( (userApp.role == 'user' && message.SenderID.toString() == userApp.id.toString()) || (userApp.role == 'store' && message.SenderID.toString() == userApp.StoreID.toString()))
                        ? SenderChat(convMessageModel: message)
                        : ReceiverChat(convMessageModel: message);
                  }
                },
              );
      },
    );
  }
}

class SenderChat extends StatelessWidget {
  final ConvMessageModel convMessageModel;
  const SenderChat({Key? key, required this.convMessageModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        _showMenu(context, convMessageModel);
      },
      child: Container(
        // width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: ColorsConstant.whiteWithGray,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(35),
                    bottomLeft: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      convMessageModel.msg_Content.toString(),
                      textDirection: TextDirection.rtl,
                      maxLines: 10,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    const SizedBox(
                        height: 4), // Space between text and timestamp
                    Text(
                      _formatTimestamp(
                          convMessageModel.msg_timestampe!.toLocal()),
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ReceiverChat extends StatelessWidget {
  final ConvMessageModel convMessageModel;
  const ReceiverChat({Key? key, required this.convMessageModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        _showMenu(context, convMessageModel);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: ColorsConstant.blueAccent,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(35),
                    bottomLeft: Radius.circular(0),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      convMessageModel.msg_Content.toString(),
                      textDirection: TextDirection.rtl,
                      maxLines: 10,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    const SizedBox(
                        height: 4), // Space between text and timestamp
                    Text(
                      _formatTimestamp(
                          convMessageModel.msg_timestampe!.toLocal()),
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

String _formatTimestamp(DateTime timestamp) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));

  if (timestamp.isAfter(today)) {
    return intelD.DateFormat('h:mm a').format(timestamp); // Show time if today
  } else if (timestamp.isAfter(yesterday)) {
    return 'Yesterday';
  } else {
    return intelD.DateFormat('d MMM yyyy')
        .format(timestamp); // Show date if older
  }
}

void _showMenu(BuildContext context, ConvMessageModel message) async {
  final result = await showMenu(
    context: context,
    position:
        RelativeRect.fromLTRB(100, 100, 0, 0), // Adjust position as needed
    items: [
      PopupMenuItem(
        value: 'info',
        child: const Text('معلومات الرسالة'),
      ),
      PopupMenuItem(
        value: 'copy',
        child: const Text('نسخ النص'),
      ),
    ],
  );

  switch (result) {
    case 'info':
      _showMessageInfoDialog(context, message);
      break;
    case 'copy':
      Clipboard.setData(ClipboardData(text: message.msg_Content.toString()));
      // Optionally show a snackbar to indicate successful copy
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('تم نسخ النص'),
      ));
      break;
  }
}

void _showMessageInfoDialog(BuildContext context, ConvMessageModel message) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('معلومات الرسالة'),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('المرسل: ${message.SenderID}'),
            Text('المستقبل: ${message.ReceiverID}'),
            Text('الوقت: ${_formatTimestamp(message.msg_timestampe!)}'),
            // Add more info as needed
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسنا'),
          ),
        ],
      );
    },
  );
}

class ChatEmpty extends StatelessWidget {
  const ChatEmpty({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: const [
          Icon(
            Icons.chat,
            size: 40,
            color: Colors.black,
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            'لا توجد رسائل',
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.w600, fontSize: 24),
          ),
        ],
      ),
    );
  }
}
