//GStoreListManagement 
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/CentralGETStoresWithtypeFilter.dart';

import 'package:juhacar/model/generateMOd/AnyFilterModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';

class GStoreListManagement_provider extends ChangeNotifier {
  static final GStoreListManagement_provider _instance = GStoreListManagement_provider._internal();

  factory GStoreListManagement_provider() {
    return _instance;
  }

  GStoreListManagement_provider._internal();

 

//   SocketService? _socketService;
//   StreamSubscription<Map<String, dynamic>>? _socketSubscription;
//
//   void initialize(SocketService socketService) {
//     if (_socketService == null) {
//       _socketService = socketService;
//
//       // Listen to the updateCoreStream from SocketService
//       _socketSubscription = _socketService!.updateCoreStream.listen((data) {
//         // Handle the incoming data
//         print('GStoreListManagement received data from socket: $data');
//         onDataReceived(data);
//         // // Update storesModel partially
//         // _storesModel.mergeWithMap(data);
//         //
//         // // Notify listeners to update the UI
//         // notifyListeners();
//       });
//     }
//   }
//   // Example usage when receiving data from the server or socket
//   void onDataReceived(Map<String, dynamic> data) {
//     // Assume data contains partial updates for storesModel
//     updateStoresModelPartial(data);
//   }
// // New method to update storesModel partially
//   void updateStoresModelPartial(Map<String, dynamic> updatedFields) {
//
//     // Assuming updatedFields['doc'] is a Map<String, dynamic> containing the updated fields
//     String? updatedId = updatedFields['id']; // Get the id from updatedFields
//
//     if (updatedId == null) {
//       // Handle error: id is null
//       print('Error: Updated fields do not contain an id.');
//       return;
//     }
//
//     if(_storesModel.id.toString()==updatedId){
//       _storesModel.mergeWithMap(updatedFields['doc']);
//     }
//     // Find the index of the StoresModel in the list
//     int index = _localDataStoresModel.indexWhere((element) => element.id == updatedId);
//
//     if (index != -1) {
//       // If found, merge the updated fields into the existing StoresModel
//       _localDataStoresModel[index].mergeWithMap(updatedFields['doc']);
//     } else {
//       // If not found, you might want to add it to the list or handle the error
//       print('StoresModel with id $updatedId not found in the list.');
//     }
//     notifyListeners();
//   }
//   @override
//   void dispose() {
//     _socketSubscription?.cancel();
//     super.dispose();
//   }
  List<StoresModel> _localDataStoresModel = [];
  List<StoresModel> get localDataStoresModel => _localDataStoresModel;

  bool _isLoading = false;
  bool get isLoading => _isLoading;


  StoresModel _storesModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  StoresModel get storesModel => _storesModel;

  int paggingCurrent=0;
  int paggingCommingFromDataBase=0;


  bool _isLoadingReact = false;
  bool get isLoadingReact => _isLoadingReact;


// List<AnyFilterModel> lAnyFilterModel=const [],
  Future<void> getData(BuildContext context,   String CoreOrAsk,bool JustReelPR,String idStore,    List<SearchDynModel> otherTextExpr  ,List<String> lsearchText, List<AnyFilterModel> lAnyFilterModel,String sortDir ) async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();
    _localDataStoresModel = [];
    _localDataStoresModel = await CentralGETStoresWithtypeFilter().getStoresTable(context, CoreOrAsk,JustReelPR, idStore, 0,  20,otherTextExpr,lsearchText,lAnyFilterModel,sortDir);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMoreData(BuildContext context,String CoreOrAsk,bool JustReelPR,String idStore,int offset,int limmite, List<SearchDynModel> otherTextExpr  ,List<String> lsearchText, List<AnyFilterModel> lAnyFilterModel,String sortDir) async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    _localDataStoresModel.addAll(await CentralGETStoresWithtypeFilter().getStoresTable(context,CoreOrAsk,JustReelPR, idStore, offset,   limmite,otherTextExpr,lsearchText,lAnyFilterModel,sortDir));

    _isLoading = false;
    notifyListeners();
  }

  Future<void> removeStroeFroListStoreByIndex(BuildContext context,bool haveNoti, int index) async {
    CentralGETStoresWithtypeFilter centralGetCOREWithTypeFilter = CentralGETStoresWithtypeFilter();
    await centralGetCOREWithTypeFilter.deleteStoresModel(_localDataStoresModel[index], context);
    if(haveNoti==true){
      Navigator.of(context).pop();
    }

    _localDataStoresModel.removeAt(index);
    notifyListeners();
  }
  Future<void> removeStroeFroListStoreByID(BuildContext context,StoresModel storeModel) async {
    CentralGETStoresWithtypeFilter centralGetCOREWithTypeFilter = CentralGETStoresWithtypeFilter();
    await centralGetCOREWithTypeFilter.deleteStoresModel(storeModel, context);

    _localDataStoresModel.removeWhere((test)=>test.id.toString()==storeModel.id.toString());


    notifyListeners();
  }

  Future<void> addItem(BuildContext context, StoresModel storesModel) async {

    _localDataStoresModel.insert(0,storesModel);
    notifyListeners();
  }


  Future<void> updateItem(BuildContext context, StoresModel storesModel) async {

    int index = _localDataStoresModel.indexWhere((element) => element.id.toString()==storesModel.id.toString());
    _localDataStoresModel[index]= new StoresModel.fromMap(storesModel.toJsonID());
    notifyListeners();
  }

  Future<void> clearList(BuildContext context) async {

    _localDataStoresModel.clear();
    _localDataStoresModel= [];
    notifyListeners();
  }
  Future<void> clearListValue() async {

    _localDataStoresModel.clear();
    _localDataStoresModel= [];
  }


  Future<void> getSingleStoreById(BuildContext context,String StoreID) async{
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    _storesModel = await CentralGETStoresWithtypeFilter().getSingleStoresTable(context, StoreID);

    _isLoading = false;
    notifyListeners();
  }


  StoresModel _storesModelOfJuhaProfile = StoresModel.fromMap(StoresModel.staticToJsonID());
  StoresModel get storesModelOfJuhaProfile => _storesModelOfJuhaProfile;

  Future<void> getSingleStoreByIdForJuhaProfile(BuildContext context,String StoreID) async{
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    _storesModelOfJuhaProfile = new StoresModel.fromMap(StoresModel.staticToJsonID());
    _storesModelOfJuhaProfile = await CentralGETStoresWithtypeFilter().getSingleStoresTable(context, StoreID);

    _isLoading = false;
    notifyListeners();
  }


  UserApp _userOfJuhaProfile = UserApp.fromMap(UserApp.staticToJsonID());
  UserApp get userOfJuhaProfile  =>_userOfJuhaProfile ;

  Future<void> getSingleUserByIdForJuhaProfile(BuildContext context,String UserID) async{
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    _userOfJuhaProfile = await CentralGETStoresWithtypeFilter().getSingleUserTable(context, UserID);

    _isLoading = false;
    notifyListeners();
  }

  changeStoreImgForJuhaProfile( Map<String,dynamic> storeImgUrl){
    this._userOfJuhaProfile.StoreUrlLogo =storeImgUrl;
    this._storesModelOfJuhaProfile.StroeLogoImg = new MetaDataModel.fromMap(storeImgUrl);
    notifyListeners();
  }
  changeAvataImgForJuhaProfile( Map<String,dynamic> storeImgUrl){
    this._userOfJuhaProfile.urlImageAvatar =storeImgUrl;
    notifyListeners();
  }
  changeInfoUserForJuhaProfile(UserApp userAppForChange){
    this._userOfJuhaProfile =new UserApp.fromMap(userAppForChange.toJsonID());
    notifyListeners();
  }

  changeInfoStoreForJuhaProfile(StoresModel storeModelForChange){
    this._storesModelOfJuhaProfile =new StoresModel.fromMap( storeModelForChange.toJsonID());
    notifyListeners();
  }



}

