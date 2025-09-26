import 'package:flutter/material.dart';
import 'package:juhacar/main.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/message/FunGoToChatScreenGlobale.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

import 'ItemWithListConversations/ItemWithListConversationsPage.dart';

Future<void> ToWhereListOrRoomFromIneerOurOuter(String CoreId,
    [String ConversationsIDFRomFCM = '']) async {
  print('ToWhereListOrRoomFromIneerOurOuter');

  // Access your providers using MyApp.navigatorKey.currentContext!
  final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(
      MyApp.navigatorKey.currentContext!,
      listen: false);
  final GCoreMainProvider gCoreMainProvider = Provider.of<GCoreMainProvider>(
      MyApp.navigatorKey.currentContext!,
      listen: false);

  if (gCoreMainProvider.isLoading == true) return;

  try {
    // Fetch the data using MyApp.navigatorKey.currentContext!
    await Future.microtask(() => gCoreMainProvider.getSingleCoreById(
        MyApp.navigatorKey.currentContext!, CoreId.toString()));
    print('whatch');
    if (gCoreMainProvider.coreMainModel.id!.isEmpty) {
      // Navigator.pushNamedAndRemoveUntil(
      //   MyApp.navigatorKey.currentContext!,
      //   '/home',
      //       (Route<dynamic> route) => false,
      // );
      return;
    }
  } catch (exp) {}

  print(gCoreMainProvider.coreMainModel.id);
  CoreMainModel coreMainModel = gCoreMainProvider.coreMainModel;
  UserApp userApp = myUsersApp_Provider.userApp;

  print('Proceeding with navigation');

  String ownerOrNot = OnewORNotFun(coreMainModel, userApp);

  switch (ownerOrNot) {
    case 'goToList':
      print('goToList');
      // Navigate using MyApp.navigatorKey.currentState!.push

      //شغل اليوم
      if (ConversationsIDFRomFCM.isNotEmpty) {
        await Future.microtask(() =>
            gCoreMainProvider.getListConversationsModelForCoreId(
                MyApp.navigatorKey.currentContext!,
                coreMainModel.CoreOrAsk.toString(),
                coreMainModel.id.toString()));
        ConversationsModel conversationsModel =
            gCoreMainProvider.listConversationsModel.firstWhere(
                (test) =>
                    test.id.toString() == ConversationsIDFRomFCM.toString(),
                orElse: () => ConversationsModel.fromMapID(
                    'did', ConversationsModel.staticToJsonID()));
        gCoreMainProvider.clearAllMessageTochats();
        print('are is did');
        print(conversationsModel.id.toString());
        //حل لمشكلة حذف المحادثة وعدم ظهور شاشة حمراء عند الانتقال من الاشعارات الى جات رووم
        if (conversationsModel.id.toString() != 'did') {
          gCoreMainProvider
              .setSingleConversationsModelDirct(conversationsModel);
          navigateToChatScreen(MyApp.navigatorKey.currentContext!);
        } else {
          return;
        }
      } else {
        MyApp.navigatorKey.currentState!.push(
          MaterialPageRoute(
            builder: (context) => ListConversationsItemWithPage(
                ConversationsIDFRomFCM: ConversationsIDFRomFCM),
          ),
        );
      }

      break;

    case 'goToChat':
      print('goToChat');
      await Future.microtask(() => gCoreMainProvider
          .getSingleConversationsModelForCoreIdByInterstedUserId(
              MyApp.navigatorKey.currentContext!,
              coreMainModel,
              coreMainModel.CoreOrAsk.toString(),
              coreMainModel.id.toString(),
              userApp.id.toString(),
              userApp));
      gCoreMainProvider.clearAllMessageTochats();

      // Navigate using MyApp.navigatorKey.currentState!.push
      navigateToChatScreen(MyApp.navigatorKey.currentState!.context);
      // MyApp.navigatorKey.currentState!.push(
      //   MaterialPageRoute(
      //     builder: (context) => ChatScreenJuha(),
      //   ),
      // );
      break;

    default:
      break;
  }
}

bool checkEverThing(CoreMainModel coreMainModel, UserApp userApp) {
  bool chk = true;
  if (coreMainModel.id.toString().isEmpty) {
    chk = false;
  }
  if (coreMainModel.CoreOrAsk.toString().isEmpty) {
    chk = false;
  }
  if (coreMainModel.CoreOrAsk != 'core' && coreMainModel.CoreOrAsk != 'ask') {
    chk = false;
  }
  if (userApp.id.toString().isEmpty) {
    chk = false;
  }
  if (userApp.role.toString().isEmpty) {
    chk = false;
  }
  if (userApp.role != 'user' && userApp.role != 'store') {
    chk = false;
  }

  return chk;
}

String detectedGoTo(CoreMainModel coreMainModel, UserApp userApp) {
  String goto = '';

  if (coreMainModel.CoreOrAsk == 'core') {
    print('detectedGoTo');
    print(userApp.StoreID.toString());
    print(coreMainModel.StoreId.toString());

    if (userApp.role.toString() == 'store' &&
        coreMainModel.StoreId.toString() == userApp.StoreID.toString()) {
      goto = 'goToList';
    } else {
      goto = 'goToChat';
    }
  } else if (coreMainModel.CoreOrAsk == 'ask') {
    if (userApp.role.toString() == 'user' &&
        coreMainModel.UserId.toString() == userApp.id.toString()) {
      goto = 'goToList';
    } else {
      goto = 'goToChat';
    }
  }

  return goto;
}

String OnewORNotFun(CoreMainModel coreMainModel, UserApp userApp) {
  String goto = '';

  if ((coreMainModel.UserId.toString() == userApp.id.toString()) ||
      (coreMainModel.StoreId.toString() == userApp.StoreID.toString())) {
    goto = 'goToList';
  } else {
    goto = 'goToChat';
  }

  return goto;
}
