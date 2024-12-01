// import 'package:flutter/material.dart';
// import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
// import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
// import 'package:juhacar/provider/JuhaDataProvider.dart';
// import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
//
// class GConversationsProvider extends ChangeNotifier {
//   final JuhaDataProvider _juhaDataProvider = JuhaDataProvider();
//
//   List<ConversationsModel> _listLocalConversationsModel = [];
//   List<ConversationsModel> get listLocalConversationsModel => _listLocalConversationsModel;
//
//   Future<void> InitGetLocalConversationsModel(BuildContext context,String userId) async {
//     _listLocalConversationsModel = await JuhaDataBase.instance.readAll(ConversationsModel());
//     if (_listLocalConversationsModel.isNotEmpty) {
//       List<ConversationsModel>? serverData = await CentralGetCOREWithTypeFilter().getAllMyConversations(context,userId,_listLocalConversationsModel.length);
//       if(serverData.length>0){
//         _listLocalConversationsModel.addAll(serverData);
//         _listLocalConversationsModel.sort((a, b) {
//           if (a.pinned == b.pinned) {
//             return a.Index!.compareTo(b.Index!);
//           }
//           return b.pinned! ? 1 : -1;
//         });
//       }
//
//       await storeConversationsDataLocally(_listLocalConversationsModel);
//
//
//       notifyListeners();
//     } else {
//       _listLocalConversationsModel=[];
//       await getConversationsFromServer(context,userId,0);
//     }
//
//   }
//   Future<void> getLocalConversationsModel(BuildContext context,String userId) async {
//     _listLocalConversationsModel = await JuhaDataBase.instance.readAll(ConversationsModel());
//     if (_listLocalConversationsModel.isNotEmpty) {
//       _listLocalConversationsModel.sort((a, b) {
//         if (a.pinned == b.pinned) {
//           return a.Index!.compareTo(b.Index!);
//         }
//         return b.pinned! ? 1 : -1;
//       });
//       notifyListeners();
//     } else {
//       _listLocalConversationsModel=[];
//       await getConversationsFromServer(context,userId,0);
//     }
//
//   }
//
//
//
//   Future<void> getConversationsFromServer(BuildContext context,String userId,int page) async {
//     List<ConversationsModel>? serverData = await CentralGetCOREWithTypeFilter().getAllMyConversations(context,userId,page);
//     if(serverData.length>0){
//       _listLocalConversationsModel = serverData;
//       _listLocalConversationsModel.sort((a, b) {
//         if (a.pinned == b.pinned) {
//           return a.Index!.compareTo(b.Index!);
//         }
//         return b.pinned! ? 1 : -1;
//       });
//       await storeConversationsDataLocally(_listLocalConversationsModel);
//
//     }
//
//     notifyListeners();
//   }
//
//   Future<void> storeConversationsDataLocally(List<ConversationsModel> conversationsList) async {
//     for (var conversation in conversationsList) {
//       var existingConversation = await JuhaDataBase.instance.read(conversation.id!, conversation);
//       if (existingConversation == null) {
//         await JuhaDataBase.instance.create(conversation);
//       } else {
//         await JuhaDataBase.instance.update(conversation);
//       }
//     }
//   }
//
//   Future<void> insertLocalConversationModel(ConversationsModel conversation,BuildContext context,String userId) async {
//     await _juhaDataProvider.createConversationModel(conversation);
//     await getLocalConversationsModel(context,userId);
//   }
//
//   Future<void> updateLocalConversationModel(ConversationsModel conversation,BuildContext context,String userId) async {
//     await _juhaDataProvider.updateConversationModel(conversation);
//     await getLocalConversationsModel(context,userId);
//   }
//
//   Future<void> deleteLocalConversationModel(String id,BuildContext context,String userId) async {
//     await _juhaDataProvider.deleteConversationModel(id);
//     await getLocalConversationsModel(context,userId);
//   }
//
//   Future<ConversationsModel?> getConversationById(String id) async {
//     return await _juhaDataProvider.readConversationModel(id);
//   }
//
//   Future<List<ConversationsModel>> getConversationsByOwnerOrInterestedUser(String userId) async {
//     final allConversations = await JuhaDataBase.instance.readAll(ConversationsModel());
//     return allConversations
//         .where((conversation) => conversation.OwnerCoreUserId == userId || conversation.IntrestedInCoreUserId == userId)
//         .toList()
//         .cast<ConversationsModel>();
//   }
// }
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/provider/JuhaDataProvider.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';

class GConversationsProvider extends ChangeNotifier {
  final JuhaDataProvider _juhaDataProvider = JuhaDataProvider();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<ConversationsModel> _listLocalConversationsModel = [];
  List<ConversationsModel> get listLocalConversationsModel => _listLocalConversationsModel;

  Future<void> InitGetLocalConversationsModel(BuildContext context, String userId) async {
    _setLoading(true);
    try {
      await JuhaDataBase.instance.deleteAll(ConversationsModel());
      _listLocalConversationsModel = await JuhaDataBase.instance.readAll(ConversationsModel());

      if (_listLocalConversationsModel.isEmpty) {
        // Fetch from the server if local data is empty
        await getConversationsFromServer(context, userId, 0);
      } else {
        // Only fetch new conversations and store them
        List<ConversationsModel>? serverData = await CentralGetCOREWithTypeFilter().getAllMyConversations(
          context, userId, _listLocalConversationsModel.length,
        );

        if (serverData.isNotEmpty) {
          _listLocalConversationsModel.addAll(serverData);
          await storeConversationsDataLocally(serverData);
        }
      }

      _sortConversations();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> getConversationsFromServer(BuildContext context, String userId, int page) async {
    _setLoading(true);
    try {
      List<ConversationsModel>? serverData = await CentralGetCOREWithTypeFilter().getAllMyConversations(context, userId, page);
      if (serverData.isNotEmpty) {
        _listLocalConversationsModel = serverData;
        List<ConvMessageModel> lCM =  await JuhaDataBase.instance.readAll(ConvMessageModel());
        lCM.sort((a,b){
          return b.Index!.compareTo(a.Index!);
        });
        _listLocalConversationsModel.forEach((action){
          action.Last_timestampe = action.DateCreated!;
          ConvMessageModel convMM = lCM.firstWhere((message) => message.Id_Conversation == action.id,orElse: ()=>ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID()));
          if(convMM.id!.isNotEmpty){
            action.Last_msg_text =convMM.msg_Content!;
            action.Last_timestampe =convMM.msg_timestampe!;
          }
        });


        _sortConversations();
        await storeConversationsDataLocally(_listLocalConversationsModel);
      }
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }


  Future<void> getLocalConversationsModel(BuildContext context, String userId) async {
    _setLoading(true);
    try {
      _listLocalConversationsModel = await JuhaDataBase.instance.readAll(ConversationsModel());
      if (_listLocalConversationsModel.isNotEmpty) {
        _sortConversations();
        notifyListeners();
      } else {
        _listLocalConversationsModel = [];
        await getConversationsFromServer(context, userId, 0);
      }
    } finally {
      _setLoading(false);
    }
  }


  Future<void> storeConversationsDataLocally(List<ConversationsModel> conversationsList) async {
    for (var conversation in conversationsList) {
      var existingConversation = await JuhaDataBase.instance.read(conversation.id!, conversation);
      if (existingConversation == null) {
        await JuhaDataBase.instance.create(conversation);
      } else {
        await JuhaDataBase.instance.update(conversation);
      }
    }
  }

  Future<void> insertLocalConversationModel(ConversationsModel conversation, BuildContext context, String userId) async {
    await _juhaDataProvider.createConversationModel(conversation);
    await getLocalConversationsModel(context, userId);
  }

  Future<void> updateLocalConversationModel(ConversationsModel conversation, BuildContext context, String userId) async {
    await _juhaDataProvider.updateConversationModel(conversation);
    await getLocalConversationsModel(context, userId);
  }

  Future<void> deleteLocalConversationModel(String id, BuildContext context, String userId) async {
    await _juhaDataProvider.deleteConversationModel(id);
    await getLocalConversationsModel(context, userId);
  }

  Future<void> deleteAll() async {
    _juhaDataProvider.removeAll();
  }
  Future<ConversationsModel?> getConversationById(String id) async {
    return await _juhaDataProvider.readConversationModel(id);
  }

  Future<List<ConversationsModel>> getConversationsByOwnerOrInterestedUser(String userId) async {
    final allConversations = await JuhaDataBase.instance.readAll(ConversationsModel());
    return allConversations
        .where((conversation) => conversation.OwnerCoreUserId == userId || conversation.IntrestedInCoreUserId == userId)
        .toList()
        .cast<ConversationsModel>();
  }

  // Utility methods

  void _sortConversations() {
    // _listLocalConversationsModel.sort((a, b) {
    //   // Prioritize pinned items (pinned = true should appear first)
    //   return b.pinned! ? 1 : -1;
    // });
    _listLocalConversationsModel.sort((a, b) {
      if (a.pinned == b.pinned) {
        // Sort by DateCreated in descending order if pinned is equal
        return b.Last_timestampe!.compareTo(a.Last_timestampe!);
      }
      // Prioritize pinned items (pinned = true should appear first)
      return b.pinned! ? 1 : -1;
    });
    // _listLocalConversationsModel.sort((a, b) {
    //   if (a.pinned == b.pinned) {
    //     return b.Index!.compareTo(a.Index!);
    //   }
    //   return b.pinned! ? 1 : -1;
    // });
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners(); // Notify listeners that the loading state has changed
  }
}
