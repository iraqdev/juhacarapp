//GCoreMainProvider
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/model/generateMOd/AnyFilterModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/userapp.dart';

class GCoreMainProvider extends ChangeNotifier {
  static final GCoreMainProvider _instance = GCoreMainProvider._internal();

  factory GCoreMainProvider() {
    return _instance;
  }

  GCoreMainProvider._internal();


  //List Conversion ✍
  List<ConversationsModel> _listConversationsModel = [];
  List<ConversationsModel> get listConversationsModel => _listConversationsModel;

  ConversationsModel _conversationsModel = ConversationsModel.fromMap(ConversationsModel.staticToJsonID());
  ConversationsModel get conversationsModel => _conversationsModel;
  Future<void> getListConversationsModelForCoreId(BuildContext context,String CoreOrAsk, String coreId
  //    ,String OwnerID// اذا تبقيه معناه يجيب فقط موظف الشركة مو كل مرايلات الشركة
      ) async {
    _isLoading =true;
    notifyListeners();
    //getListConversation(context,CoreOrAsk, coreId,OwnerID);
    _listConversationsModel = await CentralGetCOREWithTypeFilter().getListConversation(context,CoreOrAsk, coreId
    //    ,OwnerID
    );

    _isLoading =false;
    notifyListeners();
  }
  //يجب ان تعمل واحدة اخرى من هذه الاجراء لغرض جلب الكونفرسيشن مباشرة بواسطة معرفه id
  Future<void> getSingleConversationsModelForCoreIdByInterstedUserId(BuildContext context,CoreMainModel coreMainModelPra, String CoreOrAsk, String coreId,String InterstedUserId,UserApp myuserApp) async {
    print('getSingleConversationsModelForCoreIdByInterstedUserId');
    _isLoading =true;
    notifyListeners();
    //getListConversation(context,CoreOrAsk, coreId,OwnerID);
    List<ConversationsModel> listConversationsModelOnceTmp = [];
    /*
      UPDATE public."ConversationsModel"
      SET "MergedId" = "IntrestedInCoreUserId" || '_' || "CoreId";
      CREATE UNIQUE INDEX IF NOT EXISTS "MergedId_index"
      ON public."ConversationsModel" ("MergedId");
     */
    listConversationsModelOnceTmp = await CentralGetCOREWithTypeFilter().getListConversationByInterstedUserId(context,CoreOrAsk, coreId.toString()+"_"+InterstedUserId.toString());//يتم جمع معرف المادة + معرف المهتم لغرض الوصول لقيد واحد
     
    if(listConversationsModelOnceTmp.length==1){
      _conversationsModel = listConversationsModelOnceTmp[0];
    }
    else if (listConversationsModelOnceTmp.length==0){
      print('listConversationsModelOnceTmp.length');
      print(listConversationsModelOnceTmp.length);
      ConversationsModel conversationsModelFromData = new ConversationsModel();

      conversationsModelFromData.FromCoreOrAsk=CoreOrAsk;
      conversationsModelFromData.CoreId=coreId;

      conversationsModelFromData.OwnerCoreUserId=_coreMainModel.UserId.toString();//Store
      conversationsModelFromData.ConversationName=_coreMainModel.Title;
      conversationsModelFromData.IntrestedInCoreUserId=InterstedUserId.toString();
      conversationsModelFromData.TypeConversation='oto';//oto;
      conversationsModelFromData.DateCreated=new DateTime.now();
      conversationsModelFromData.Last_msg_id='';
      conversationsModelFromData.Last_msg_text='';
      conversationsModelFromData.Last_type_msg='';
      conversationsModelFromData.Last_timestampe=null;
      conversationsModelFromData.Status_Del=0;
      conversationsModelFromData.Last_Status_Msg=0;
      conversationsModelFromData.WhoInConverstion=[];

      UserApp otherUserApp = new UserApp.fromMap(UserApp.staticToJsonID());


      // String? UserId;
      // String? FromStoreOrUser;
      // String? UserName;
      // MetaDataModel? UserImg;
      //
      // String? StoreId;
      // String? StoreName;
      // MetaDataModel? StoreImgLogo;


      otherUserApp.id=coreMainModelPra.UserId;
      otherUserApp.StoreID=coreMainModelPra.StoreId;
      if(otherUserApp.id.toString()!=otherUserApp.StoreID.toString()){
        otherUserApp.role = 'store';
      }else{
        otherUserApp.role = 'user';
      }


      otherUserApp.NameUser =coreMainModelPra.UserName.toString() ;

      otherUserApp.StoreName = coreMainModelPra.StoreName.toString() ;

      final Map<String, dynamic> mapData = Map<String, dynamic>.from(coreMainModelPra.UserImg!.toJsonID());
      otherUserApp.urlImageAvatar = mapData;

      final Map<String, dynamic> mapData2 = Map<String, dynamic>.from(coreMainModelPra.StoreImgLogo!.toJsonID());
      otherUserApp.StoreUrlLogo = mapData2;

      print('user 1');
      print(myuserApp.toJson());
      print('user 2');
      print(otherUserApp.toJson());


      conversationsModelFromData.WhoInConverstion!.add(myuserApp) ;
      conversationsModelFromData.WhoInConverstion!.add(otherUserApp) ;

      conversationsModelFromData.MergedId = coreId.toString()+"_"+InterstedUserId.toString();
      print('conversationsModelFromData 2');
      print(conversationsModelFromData.toJson());
      MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
      Map<String,dynamic> objRet =   await basicInfo.addAnyDocWithRetObjFun(ConversationsModel.staticNameCollection(),conversationsModelFromData.toJson(),myuserApp.token.toString(),[],context,2);
      if (objRet['id']!=null && objRet['id'].toString().isNotEmpty){

        _conversationsModel =  ConversationsModel.fromMap(objRet);
        _conversationsModel.AddEditMode=2;

      }

    }else if (listConversationsModelOnceTmp.length>1){
      print('overflow');

    }
      //

    _isLoading =false;
    notifyListeners();
  }

  setSingleConversationsModelDirct(ConversationsModel conversationsModelpar){
    _conversationsModel = ConversationsModel.fromMap(conversationsModelpar.toJsonID());
    notifyListeners();
  }
  setSinglecoreMainModelDirct(CoreMainModel coreMainModelP){
    _coreMainModel = CoreMainModel.fromMap(coreMainModelP.toJsonID());
    notifyListeners();
  }

  //List Conversion ✍
  List<ConvMessageModel> _listConvMessageModel = [];
  List<ConvMessageModel> get listConvMessageModel => _listConvMessageModel;
  Future<void> getListMessageForSingleConversationsId(BuildContext context,String ConversationsID, int offset  ,  int limit  ) async {
   try{

     _isLoading =true;
     notifyListeners();
     //getListConversation(context,CoreOrAsk, coreId,OwnerID);
     List<ConvMessageModel> listConvMessageModeltmp  = await CentralGetCOREWithTypeFilter().getListMessageByConversationsID(context,ConversationsID,offset,limit);

     if(offset==0){
       _listConvMessageModel = listConvMessageModeltmp;
     }else{
       _listConvMessageModel.addAll(listConvMessageModeltmp);
     }

     _isLoading =false;
     notifyListeners();
   }catch(exp){
     _isLoading =false;
     notifyListeners();
   }

  }
  Future<void> sendMessage(BuildContext context, ConvMessageModel convMessageModelPar,UserApp myUserApp) async {

    _isLoading =true;
    notifyListeners();
    try {
      MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
      Map<String,dynamic> objRet =   await basicInfo.addAnyDocWithRetObjFun(ConvMessageModel.staticNameCollection(),convMessageModelPar.toJson(),myUserApp.token.toString(),[],context,2);

      if (objRet['id']!=null && objRet['id'].toString().isNotEmpty){
        ConvMessageModel convMessageModelFormData =  ConvMessageModel.fromMap(objRet);
        convMessageModelFormData.AddEditMode=2;
        addMessageTochats(context,convMessageModelFormData);


      }else{
        _isLoading =false;
        notifyListeners();
      }
    }catch(exp){
      _isLoading =false;
      notifyListeners();
    }

  }

   addMessageTochats( BuildContext context,ConvMessageModel convMessageModelPar) async {
     // Find the correct insertion point based on the Index
     int insertionIndex = _listConvMessageModel.indexWhere((existingMessage) => existingMessage.Index! < convMessageModelPar.Index!);

     if (insertionIndex == -1) {
       // If no earlier message is found, add to the end
       _listConvMessageModel.add(convMessageModelPar);
     } else {
       // Otherwise, insert at the correct position
       _listConvMessageModel.insert(insertionIndex, convMessageModelPar);
     }

     if (context.mounted) {// Add this check
       notifyListeners();
     }
    // _listConvMessageModel.insert(0,convMessageModelPar);
    // _isLoading =false;
    // notifyListeners();
  }
  removeMessageFromChats( ConvMessageModel convMessageModelPar) async {
    _listConvMessageModel.remove(convMessageModelPar);
    _isLoading =false;
    notifyListeners();
  }
  updateMessageInChats( ConvMessageModel convMessageModelPar) async {
    int i = _listConvMessageModel.indexWhere((element) => element.id == convMessageModelPar.id);
    if (i != -1) { // Check if the message was found
      _listConvMessageModel.removeAt(i);
      _listConvMessageModel.insert(i, convMessageModelPar);
      notifyListeners();
    }
    notifyListeners();
  }
  clearAllMessageTochats() async {
    _listConvMessageModel=[];
    _isLoading =false;
    notifyListeners();
  }
  //React 😂 ❤ 👍 (thumbs up sign)
  List<CoreReactUserModel> _listCoreReactUserModel = [];
  List<CoreReactUserModel> get listCoreReactUserModel => _listCoreReactUserModel;
  bool _isLoadingReact = false;
  bool get isLoadingReact => _isLoadingReact;


  Future<void> getYoutReactOnCore(String token, String User_ID) async {
    _isLoading =true;
    notifyListeners();
    _listCoreReactUserModel = await CentralGetCOREWithTypeFilter().getYourCoreReact(token, User_ID);
    _isLoading =false;
    notifyListeners();
  }
  Future<void> ActionLikeUnLikeReact(BuildContext context, String CoreID, int AddDelete, String idReact, String User_ID) async {
    if (_isLoadingReact) return;

    _isLoadingReact = true;
    notifyListeners();

    try {
      String id = await CentralGetCOREWithTypeFilter().ActionLikeUnLikeReact(context, CoreID, AddDelete, idReact, User_ID);

      if (AddDelete == 1) {
        CoreReactUserModel coreReactUserModel = CoreReactUserModel.fromMap(CoreReactUserModel.staticToJsonID());
        coreReactUserModel.id = id;
        coreReactUserModel.User_id = User_ID;
        coreReactUserModel.Core_id = CoreID;
        _listCoreReactUserModel.add(coreReactUserModel);
      } else {
        _listCoreReactUserModel.removeWhere((element) => element.id.toString() == idReact.toString());
      }
    } catch (e) {
      // Handle the exception as needed
      print('Error in ActionLikeUnLikeReact: $e');
    } finally {
      _isLoadingReact = false;
      notifyListeners();
    }
  }



  SocketService? _socketService;
  StreamSubscription<Map<String, dynamic>>? _socketSubscription;

  void initialize(SocketService socketService) {
    if (_socketService == null) {
      _socketService = socketService;

      // Listen to the updateCoreStream from SocketService
      _socketSubscription = _socketService!.updateCoreStream.listen((data) {
        // Handle the incoming data
        print('GCoreMainProvider received data from socket: $data');
        onDataReceived(data);
        // // Update coreMainModel partially
        // _coreMainModel.mergeWithMap(data);
        //
        // // Notify listeners to update the UI
        // notifyListeners();
      });
    }
  }

  @override
  void dispose() {
    _socketSubscription?.cancel();
    super.dispose();
  }


  CoreMainModel _coreMainModel = CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
  CoreMainModel get coreMainModel => _coreMainModel;
  // Example usage when receiving data from the server or socket
  void onDataReceived(Map<String, dynamic> data) {
    // Assume data contains partial updates for coreMainModel
    updateCoreMainModelPartial(data);
  }
// New method to update coreMainModel partially
//   void updateCoreMainModelPartial(Map<String, dynamic> updatedFields) {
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
//     // Check if the current coreMainModel is the one being updated
//     if (_coreMainModel.id.toString() == updatedId) {
//       _coreMainModel.mergeWithMap(updatedFields['doc']);
//     }
//
//     // Get the list for the specific page
//     List<CoreMainModel>? localDataCoreMainModel = _localDataPerPage['pageKey'];
//
//     if (localDataCoreMainModel == null) {
//       // Handle the case where the list for the page doesn't exist
//       print('Error: No data found for the specified page key.');
//       return;
//     }
//
//     // Find the index of the CoreMainModel in the list
//     int index = localDataCoreMainModel.indexWhere((element) => element.id == updatedId);
//
//     if (index != -1) {
//       // If found, merge the updated fields into the existing CoreMainModel
//       localDataCoreMainModel[index].mergeWithMap(updatedFields['doc']);
//     } else {
//       // If not found, you might want to add it to the list or handle the error
//       print('CoreMainModel with id $updatedId not found in the list.');
//     }
//
//     notifyListeners();  // Notify listeners about the change
//   }

  void updateCoreMainModelPartial(Map<String, dynamic> updatedFields) {
    // Assuming updatedFields['doc'] is a Map<String, dynamic> containing the updated fields
    String? updatedId = updatedFields['id']; // Get the id from updatedFields

    if (updatedId == null) {
      // Handle error: id is null
      print('Error: Updated fields do not contain an id.');
      return;
    }

    // Check if the current coreMainModel is the one being updated
    if (_coreMainModel.id.toString() == updatedId) {
      _coreMainModel.mergeWithMap(updatedFields['doc']);
    }

    // Iterate over all the page keys in _localDataPerPage
    _localDataPerPage.forEach((pageKey, localDataCoreMainModel) {
      // Find the index of the CoreMainModel in the list for the current pageKey
      int index = localDataCoreMainModel.indexWhere((element) => element.id == updatedId);

      if (index != -1) {
        // If found, merge the updated fields into the existing CoreMainModel
        localDataCoreMainModel[index].mergeWithMap(updatedFields['doc']);
      } else {
        // If not found, you might want to log the error or handle it accordingly
        print('CoreMainModel with id $updatedId not found in the list for page $pageKey.');
      }
    });

    // Notify listeners about the change after updating all lists
    notifyListeners();
  }


  Future<int>  getCount(BuildContext context,   String CoreOrAsk,bool JustReelPR,String idStore,    List<SearchDynModel> otherTextExpr  ,List<String> lsearchText, List<AnyFilterModel> lAnyFilterModel,String sortDir ) async {

    int RetCount = await CentralGetCOREWithTypeFilter().getCountCoreMainTable(context, CoreOrAsk,JustReelPR, idStore, 0,  20,otherTextExpr,lsearchText,lAnyFilterModel,sortDir);
    return RetCount;

  }
  Future<void> getSingleCoreById(BuildContext context,String CoreID) async{
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    _coreMainModel = await CentralGetCOREWithTypeFilter().getSingleCoreMainTable(context, CoreID);

    _isLoading = false;
    notifyListeners();
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  //

  //AllViewResultFromSearch
  //JuhaProfilePage
  //StoreProfileScreen

  //
  // List<CoreMainModel> _localDataCoreMainModel = [];
  // List<CoreMainModel> get localDataCoreMainModel => _localDataCoreMainModel;
  //
  // bool _isLoading = false;
  // bool get isLoading => _isLoading;
  //
  // Future<void> getData(BuildContext context,   String CoreOrAsk,bool JustReelPR,String idStore,    List<SearchDynModel> otherTextExpr  ,List<String> lsearchText, List<AnyFilterModel> lAnyFilterModel,String sortDir ) async {
  //   if (_isLoading) return;
  //
  //   _isLoading = true;
  //   notifyListeners();
  //   _localDataCoreMainModel = [];
  //   _localDataCoreMainModel = await CentralGetCOREWithTypeFilter().getCoreMainTable(context, CoreOrAsk,JustReelPR, idStore, 0,  20,otherTextExpr,lsearchText,lAnyFilterModel,sortDir);
  //
  //   _isLoading = false;
  //   notifyListeners();
  // }
  // Future<void> loadMoreData(BuildContext context,String CoreOrAsk,bool JustReelPR,String idStore,int offset, List<SearchDynModel> otherTextExpr  ,List<String> lsearchText, List<AnyFilterModel> lAnyFilterModel,String sortDir) async {
  //   if (_isLoading) return;
  //
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   _localDataCoreMainModel.addAll(await CentralGetCOREWithTypeFilter().getCoreMainTable(context,CoreOrAsk,JustReelPR, idStore, offset,   20,otherTextExpr,lsearchText,lAnyFilterModel,sortDir));
  //
  //   _isLoading = false;
  //   notifyListeners();
  // }
  //
  //
  // Future<void> removeItem(BuildContext context,bool haveNoti, int index) async {
  //   CentralGetCOREWithTypeFilter centralGetCOREWithTypeFilter = CentralGetCOREWithTypeFilter();
  //   await centralGetCOREWithTypeFilter.deleteCoreMainModel(_localDataCoreMainModel[index], context);
  //   if(haveNoti==true){
  //     Navigator.of(context).pop();
  //   }
  //
  //   _localDataCoreMainModel.removeAt(index);
  //   notifyListeners();
  // }
  // Future<void> addItem(BuildContext context, CoreMainModel coreMainModel) async {
  //
  //   _localDataCoreMainModel.insert(0,coreMainModel);
  //   notifyListeners();
  // }
  // Future<void> updateItem(BuildContext context, CoreMainModel coreMainModel) async {
  //
  //   int index = _localDataCoreMainModel.indexWhere((element) => element.id.toString()==coreMainModel.id.toString());
  //   _localDataCoreMainModel[index]= new CoreMainModel.fromMap(coreMainModel.toJsonID());
  //   notifyListeners();
  // }
  // Future<void> clearList(BuildContext context) async {
  //
  //   _localDataCoreMainModel.clear();
  //   _localDataCoreMainModel= [];
  //   notifyListeners();
  // }
  // Future<void> clearListValue() async {
  //
  //   _localDataCoreMainModel.clear();
  //   _localDataCoreMainModel= [];
  // }



// Instead of one list, create a map to hold lists for different pages
  Map<String, List<CoreMainModel>> _localDataPerPage = {};

  // Loading state for each page
  Map<String, bool> _isLoadingPerPage = {};

  // Getters to retrieve list and loading state for a specific page
  List<CoreMainModel> getLocalDataCoreMainModel(String pageKey) => _localDataPerPage[pageKey] ?? [];
  bool getIsLoading(String pageKey) => _isLoadingPerPage[pageKey] ?? false;

  // Initialize the list for the page
  void initPageList(String pageKey) {
    _localDataPerPage[pageKey] = [];
    _isLoadingPerPage[pageKey] = false;
  }

  Future<void> getData(BuildContext context, String pageKey, String CoreOrAsk, bool JustReelPR, String idStore, List<SearchDynModel> otherTextExpr, List<String> lsearchText, List<AnyFilterModel> lAnyFilterModel, String sortDir) async {
    if (_isLoadingPerPage[pageKey] == true) return;

    _isLoadingPerPage[pageKey] = true;
    notifyListeners();

    _localDataPerPage[pageKey] = await CentralGetCOREWithTypeFilter().getCoreMainTable(context, CoreOrAsk, JustReelPR, idStore, 0, 20, otherTextExpr, lsearchText, lAnyFilterModel, sortDir);

    _isLoadingPerPage[pageKey] = false;
    notifyListeners();
  }

  Future<void> loadMoreData(BuildContext context, String pageKey, String CoreOrAsk, bool JustReelPR, String idStore, int offset,int limited, List<SearchDynModel> otherTextExpr, List<String> lsearchText, List<AnyFilterModel> lAnyFilterModel, String sortDir) async {
    if (_isLoadingPerPage[pageKey] == true) return;

    _isLoadingPerPage[pageKey] = true;
    notifyListeners();

    _localDataPerPage[pageKey]?.addAll(await CentralGetCOREWithTypeFilter().getCoreMainTable(context, CoreOrAsk, JustReelPR, idStore, offset, limited, otherTextExpr, lsearchText, lAnyFilterModel, sortDir));

    _isLoadingPerPage[pageKey] = false;
    notifyListeners();
  }


  Future<void> getDataConvInCore(BuildContext context, String pageKey,   String IdUser,  ) async {
    if (_isLoadingPerPage[pageKey] == true) return;

    _isLoadingPerPage[pageKey] = true;
    notifyListeners();

    _localDataPerPage[pageKey] = await CentralGetCOREWithTypeFilter().getConvInCoreByIdUSer(context,   IdUser, 0, 20,   );

    _isLoadingPerPage[pageKey] = false;
    notifyListeners();
  }

  Future<void> loadMoreDataConvInCore(BuildContext context, String pageKey,String IdUser, int offset,int limited,) async {
    if (_isLoadingPerPage[pageKey] == true) return;

    _isLoadingPerPage[pageKey] = true;
    notifyListeners();

    _localDataPerPage[pageKey]?.addAll(await CentralGetCOREWithTypeFilter().getConvInCoreByIdUSer(context, IdUser, offset, limited ));

    _isLoadingPerPage[pageKey] = false;
    notifyListeners();
  }



  Future<void> removeItem(BuildContext context, String pageKey, bool haveNoti, int index) async {
    CentralGetCOREWithTypeFilter centralGetCOREWithTypeFilter = CentralGetCOREWithTypeFilter();
    await centralGetCOREWithTypeFilter.deleteCoreMainModel(_localDataPerPage[pageKey]![index], context);

    if (haveNoti) {
      Navigator.of(context).pop();
    }

    _localDataPerPage[pageKey]?.removeAt(index);
    notifyListeners();
  }

  Future<void> addItem(BuildContext context, String pageKey, CoreMainModel coreMainModel) async {
    print('try insert');
    _localDataPerPage.putIfAbsent(pageKey, () => <CoreMainModel>[]);
    print(_localDataPerPage[pageKey]!.length);
    _localDataPerPage[pageKey]!.insert(0, coreMainModel);
    notifyListeners();
  }

  Future<void> updateItem(BuildContext context, String pageKey, CoreMainModel coreMainModel) async {
   try{

     int index = _localDataPerPage[pageKey]!.indexWhere((element) => element.id.toString() == coreMainModel.id.toString()) ;

     if (index >= 0) {
       _localDataPerPage[pageKey]![index] =coreMainModel;
       notifyListeners();
     }
   }catch(exp){
     print('exp '+exp.toString());
   }
    // }else{
    //   addItem(context,  pageKey,  coreMainModel);
    // }

  }

  Future<void> clearList(String pageKey) async {
    _localDataPerPage[pageKey]?.clear();
    notifyListeners();
  }

  Future<void> clearAllLists() async {
    _localDataPerPage.clear();
    notifyListeners();
  }




}

