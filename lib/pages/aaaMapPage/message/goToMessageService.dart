// import 'package:flutter/material.dart';
// import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
// import 'package:juhacar/model/userapp.dart';
// import 'package:juhacar/pages/aaaMapPage/message/ItemInConversationsRoom/chat_screen.dart';
// import 'package:juhacar/provider/GCoreMainProvider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:provider/provider.dart';
//
// import 'ItemWithListConversations/ItemWithListConversationsPage.dart';
// Future<void> GoToMessage(
//     GCoreMainProvider gCoreMainProvider,
//     BuildContext context,
//     CoreMainModel coreMainModel,
//     String InterstedUserId,
//     UserApp userApp
//     ) async {
//   await Future.microtask(() => gCoreMainProvider.getSingleConversationsModelForCoreIdByInterstedUserId(
//       context,
//       coreMainModel.CoreOrAsk.toString(),
//       coreMainModel.id.toString(),
//       InterstedUserId,
//       userApp
//   ));
//   Navigator.of(context).push(
//     MaterialPageRoute(
//       builder: (context) => ChatScreenJuha(),
//     ),
//   );
// }
//
