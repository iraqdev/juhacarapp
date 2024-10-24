import 'package:flutter/material.dart';
import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/juhacarModels/Updatelogtable.dart'; // Make sure you have the correct import

class JuhaDataProvider extends ChangeNotifier {
  final JuhaDataBase _database = JuhaDataBase.instance;


  // ConversationsModel CRUD Operations
  Future<ConversationsModel> createConversationModel(ConversationsModel model) async {
    final createdModel = await _database.create(model);
    notifyListeners();
    return createdModel;
  }

  Future<ConversationsModel?> readConversationModel(String id) async {
    return await _database.read(id, ConversationsModel());
  }

  Future<List<ConversationsModel>> readAllConversationsModel() async {
    return await _database.readAll(ConversationsModel());
  }

  Future<int> updateConversationModel(ConversationsModel model) async {
    final updatedCount = await _database.update(model);
    notifyListeners();
    return updatedCount;
  }

  Future<int> deleteConversationModel(String id) async {
    final deletedCount = await _database.delete(id, ConversationsModel());
    notifyListeners();
    return deletedCount;
  }

  Future<void> removeAll() async{

    await _database.deleteAll(  ConversationsModel());
    notifyListeners();
  }
  // Create method specific to ConvMessageModel
  Future<ConvMessageModel> createConvMessageModel(ConvMessageModel model) async {
    final createdModel = await _database.create(model);
    notifyListeners();
    return createdModel;
  }

  // Read method specific to ConvMessageModel
  Future<ConvMessageModel?> readConvMessageModel(String id) async {
    return await _database.read(id,ConvMessageModel());
  }

  // readAll method specific to ConvMessageModel
  Future<List<ConvMessageModel>> readAllConvMessageModel() async {
    return await _database.readAll(ConvMessageModel());
  }

  // Update method specific to ConvMessageModel
  Future<int> updateConvMessageModel(ConvMessageModel model) async {
    final updatedCount = await _database.update(model);
    notifyListeners();
    return updatedCount;
  }

  // Delete method
  Future<int> deleteConvMessageModel(String id) async {
    final deletedCount = await _database.delete(id,ConvMessageModel());
    notifyListeners();
    return deletedCount;
  }

  //deleteByCoreIdFN_And_Id_ConversationFN
  // Delete method
  Future<int> deleteByCoreIdFN_And_Id_ConversationFN(String CoreIdFN,String Id_ConversationFN) async {
    final deletedCount = await _database.deleteByCoreIdFN_And_Id_ConversationFN(CoreIdFN,Id_ConversationFN);
    notifyListeners();
    return deletedCount;
  }


  // UpdateLog
  // Create method specific to ConvMessageModel
  Future<Updatelogtable> createUpdatelogtable(Updatelogtable model) async {
    final createdModel = await _database.create(model);
    notifyListeners();
    return createdModel;
  }

  // Read method specific to ConvMessageModel
  Future<Updatelogtable?> readUpdatelogtable(String id) async {
    return await _database.read(id,Updatelogtable());
  }

  // readAll method specific to ConvMessageModel
  Future<List<Updatelogtable>> readAllUpdatelogtable() async {
    return await _database.readAll(Updatelogtable());
  }

  // Update method specific to ConvMessageModel
  Future<int> updateUpdatelogtable(ConvMessageModel model) async {
    final updatedCount = await _database.update(model);
    notifyListeners();
    return updatedCount;
  }

  // Delete method
  Future<int> deleteUpdatelogtable(String id) async {
    final deletedCount = await _database.delete(id,ConvMessageModel());
    notifyListeners();
    return deletedCount;
  }
  
  
  
// NotificationModel
  // Create method specific to NotificationModel
  Future<NotificationModel> createNotificationModel(NotificationModel model) async {
    final createdModel = await _database.create(model);
    notifyListeners();
    return createdModel;
  }

  // Read method specific to NotificationModel
  Future<NotificationModel?> readNotificationModel(String id) async {
    return await _database.read(id,NotificationModel());
  }

  // readAll method specific to NotificationModel
  Future<List<NotificationModel>> readAllNotificationModel() async {
    return await _database.readAll(NotificationModel());
  }

  // Update method specific to NotificationModel
  Future<int> updateNotificationModel(NotificationModel model) async {
    final updatedCount = await _database.update(model);
    notifyListeners();
    return updatedCount;
  }

  // Delete method
  Future<int> deleteNotificationModel(String id) async {
    final deletedCount = await _database.delete(id,NotificationModel());
    notifyListeners();
    return deletedCount;
  }

}