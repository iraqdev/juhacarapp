import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:juhacar/MyToFromServer/MongoDBDataBaseAbstrac.dart';
import 'package:juhacar/constants/global_variables.dart';

import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/generateMOd/MainTableModel.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';
import 'package:juhacar/model/OrganizationModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/ATypePropertyModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/BannerItemModel.dart';
import 'package:juhacar/model/juhacarModels/BubbleItemModel.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/juhacarModels/HierarchyPropertyModel.dart';
import 'package:juhacar/model/juhacarModels/MainTableFeedback.dart';
import 'package:juhacar/model/juhacarModels/MyVehicleModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/model/juhacarModels/Updatelogtable.dart';
import 'package:juhacar/model/juhacarModels/UserFeedbackOnCore.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:flutter/material.dart';

class dataBaseProvider extends ChangeNotifier {
  // Future<UserApp>? getuserAppFutureById(String? idUserApp) {
  //   if (idUserApp == null) return null;
  //   Future<UserApp> UserAppByIdStreem = UserAppOnceIDService().find(token,idUserApp);
  //   return UserAppByIdStreem;
  // }

  Future<List<UserApp>> getAllUserAppListFuture(String token,
      [int page = 0,
      int limit = 20,
      String sort = '',
      Map<String, dynamic>? filter]) async {
    //print('MainTableModel()');
    List<UserApp> uao = [];
    List<UserApp>? UserAppObject =
        await UserAppServiceListFuture().find(token, page, limit, sort, filter);
    if (UserAppObject == null) {
      return uao;
    } else {
      return UserAppObject;
    }
  }

  Future<List<MainTableModel>?> getAllMainTableModelListFuture(String token,
      [int page = 0,
      int limit = 200,
      String sort = '',
      Map<String, dynamic>? filter]) async {
    //print('MainTableModel()');
    List<MainTableModel>? organizationModelObject =
        await MainTableModelServiceListFuture()
            .find(token, page, limit, sort, filter);
    if (organizationModelObject == null) {
      return null;
    } else {
      //print('retsel');
      return organizationModelObject;
    }
  }

  Future<Map<String, dynamic>> getMainTableModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> MainTableModelFuture =
        await MainTableModelServiceFutureListDynSerch()
            .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return MainTableModelFuture;
  }

  //getGenerateModServiceFutureListDynSerch
  Future<Map<String, dynamic>> getGenerateModServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> GenerateModFuture =
        await GenerateModServiceFutureListDynSerch()
            .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return GenerateModFuture;
  }

  Future<List<GenerateMod>?> getAllGenerateModListFuture(String token,
      [int page = 0,
      int limit = 20,
      String sort = '',
      Map<String, dynamic>? filter]) async {
    //print('MainTableModel()');
    /*
     String token,
     int page,
     int limit,
     int sort,
     String filter
     */
    List<GenerateMod>? GenerateModObject =
        await GenerateModListFuture().find(token, page, limit, sort, filter);
    if (GenerateModObject == null) {
      return null;
    } else {
      return GenerateModObject;
    }
  }

  Future<List<OrganizationModel>?>
      getOrganizationModelServiceFutureListWithNull(String token,
          [int page = 0,
          int limit = 20,
          String sort = '',
          Map<String, dynamic>? filter]) async {
    List<OrganizationModel>? OrganizationModelFuture =
        await OrganizationModelServiceFutureList()
            .find(token, page, limit, sort, filter);
    if (OrganizationModelFuture == null) {
      return null;
    } else {
      return OrganizationModelFuture;
    }
  }

  Future<List<OrganizationModel>?>
      getOrganizationModelServiceFutureListByIdParent(
          // String token,String idParentName,String idParentValue
          String token,
          [int page = 0,
          int limit = 20,
          String sort = '',
          Map<String, dynamic>? filter]) async {
    List<OrganizationModel>? OrganizationModelFuture =
        await OrganizationModelServiceFutureListByIdParent()
            .find(token, page, limit, sort, filter);
    if (OrganizationModelFuture == null) {
      return null;
    } else {
      return OrganizationModelFuture;
    }
  }











  //fetch
//getAValuePropertyForAllAppModelServiceStreamerList
//getAValuePropertyForAllAppModelServiceStreamerListByHisID
//getAValuePropertyForAllAppModelServiceFutureList
//getAValuePropertyForAllAppModelServiceFutureListByHisID
//getAValuePropertyForAllAppModelServiceStreamerListByIdParent
//getAValuePropertyForAllAppModelServiceFutureListByIdParent





  Future<List<AValuePropertyForAllAppModel>?> getAValuePropertyForAllAppModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<AValuePropertyForAllAppModel>? AValuePropertyForAllAppModelFuture =
    await AValuePropertyForAllAppModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (AValuePropertyForAllAppModelFuture == null) {
      return null;
    } else {
      return AValuePropertyForAllAppModelFuture;
    }
  }

  Future<AValuePropertyForAllAppModel?> getAValuePropertyForAllAppModelServiceFutureOnceByHisID(
      String token, String id) async {
    AValuePropertyForAllAppModel? AValuePropertyForAllAppModelFuture =
    await AValuePropertyForAllAppModelServiceFutureOnceByHisID().find(token, id);
    return AValuePropertyForAllAppModelFuture;
  }



  // Future<List<AValuePropertyForAllAppModel>?>
  // getAValuePropertyForAllAppModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<AValuePropertyForAllAppModel>? AValuePropertyForAllAppModelFuture =
  //   await AValuePropertyForAllAppModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (AValuePropertyForAllAppModelFuture == null) {
  //     return null;
  //   } else {
  //     return AValuePropertyForAllAppModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getAValuePropertyForAllAppModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> AValuePropertyForAllAppModelFuture =
    await AValuePropertyForAllAppModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return AValuePropertyForAllAppModelFuture;
  }

  Future<Map<String, dynamic>> getAValuePropertyForAllAppModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> AValuePropertyForAllAppModelFuture =
    await AValuePropertyForAllAppModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return AValuePropertyForAllAppModelFuture;
  }


//fetch
//getATitlePropertyForAllAppModelServiceStreamerList
//getATitlePropertyForAllAppModelServiceStreamerListByHisID
//getATitlePropertyForAllAppModelServiceFutureList
//getATitlePropertyForAllAppModelServiceFutureListByHisID
//getATitlePropertyForAllAppModelServiceStreamerListByIdParent
//getATitlePropertyForAllAppModelServiceFutureListByIdParent





  Future<List<ATitlePropertyForAllAppModel>?> getATitlePropertyForAllAppModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<ATitlePropertyForAllAppModel>? ATitlePropertyForAllAppModelFuture =
    await ATitlePropertyForAllAppModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (ATitlePropertyForAllAppModelFuture == null) {
      return null;
    } else {
      return ATitlePropertyForAllAppModelFuture;
    }
  }

  Future<ATitlePropertyForAllAppModel?> getATitlePropertyForAllAppModelServiceFutureOnceByHisID(
      String token, String id) async {
    ATitlePropertyForAllAppModel? ATitlePropertyForAllAppModelFuture =
    await ATitlePropertyForAllAppModelServiceFutureOnceByHisID().find(token, id);
    return ATitlePropertyForAllAppModelFuture;
  }



  // Future<List<ATitlePropertyForAllAppModel>?>
  // getATitlePropertyForAllAppModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<ATitlePropertyForAllAppModel>? ATitlePropertyForAllAppModelFuture =
  //   await ATitlePropertyForAllAppModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (ATitlePropertyForAllAppModelFuture == null) {
  //     return null;
  //   } else {
  //     return ATitlePropertyForAllAppModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getATitlePropertyForAllAppModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ATitlePropertyForAllAppModelFuture =
    await ATitlePropertyForAllAppModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return ATitlePropertyForAllAppModelFuture;
  }

  Future<Map<String, dynamic>> getATitlePropertyForAllAppModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ATitlePropertyForAllAppModelFuture =
    await ATitlePropertyForAllAppModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return ATitlePropertyForAllAppModelFuture;
  }




//fetch
//getMyVehicleModelServiceStreamerList
//getMyVehicleModelServiceStreamerListByHisID
//getMyVehicleModelServiceFutureList
//getMyVehicleModelServiceFutureListByHisID
//getMyVehicleModelServiceStreamerListByIdParent
//getMyVehicleModelServiceFutureListByIdParent





  Future<List<MyVehicleModel>?> getMyVehicleModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<MyVehicleModel>? MyVehicleModelFuture =
    await MyVehicleModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (MyVehicleModelFuture == null) {
      return null;
    } else {
      return MyVehicleModelFuture;
    }
  }

  Future<MyVehicleModel?> getMyVehicleModelServiceFutureOnceByHisID(
      String token, String id) async {
    MyVehicleModel? MyVehicleModelFuture =
    await MyVehicleModelServiceFutureOnceByHisID().find(token, id);
    return MyVehicleModelFuture;
  }



  // Future<List<MyVehicleModel>?>
  // getMyVehicleModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<MyVehicleModel>? MyVehicleModelFuture =
  //   await MyVehicleModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (MyVehicleModelFuture == null) {
  //     return null;
  //   } else {
  //     return MyVehicleModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getMyVehicleModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> MyVehicleModelFuture =
    await MyVehicleModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return MyVehicleModelFuture;
  }

  Future<Map<String, dynamic>> getMyVehicleModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> MyVehicleModelFuture =
    await MyVehicleModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return MyVehicleModelFuture;
  }







//fetch
//getHierarchyPropertyModelServiceStreamerList
//getHierarchyPropertyModelServiceStreamerListByHisID
//getHierarchyPropertyModelServiceFutureList
//getHierarchyPropertyModelServiceFutureListByHisID
//getHierarchyPropertyModelServiceStreamerListByIdParent
//getHierarchyPropertyModelServiceFutureListByIdParent





  Future<List<HierarchyPropertyModel>?> getHierarchyPropertyModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<HierarchyPropertyModel>? HierarchyPropertyModelFuture =
    await HierarchyPropertyModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (HierarchyPropertyModelFuture == null) {
      return null;
    } else {
      return HierarchyPropertyModelFuture;
    }
  }

  Future<HierarchyPropertyModel?> getHierarchyPropertyModelServiceFutureOnceByHisID(
      String token, String id) async {
    HierarchyPropertyModel? HierarchyPropertyModelFuture =
    await HierarchyPropertyModelServiceFutureOnceByHisID().find(token, id);
    return HierarchyPropertyModelFuture;
  }



  // Future<List<HierarchyPropertyModel>?>
  // getHierarchyPropertyModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<HierarchyPropertyModel>? HierarchyPropertyModelFuture =
  //   await HierarchyPropertyModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (HierarchyPropertyModelFuture == null) {
  //     return null;
  //   } else {
  //     return HierarchyPropertyModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getHierarchyPropertyModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> HierarchyPropertyModelFuture =
    await HierarchyPropertyModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return HierarchyPropertyModelFuture;
  }

  Future<Map<String, dynamic>> getHierarchyPropertyModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> HierarchyPropertyModelFuture =
    await HierarchyPropertyModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return HierarchyPropertyModelFuture;
  }



//fetch
//getSubLinkModelServiceStreamerList
//getSubLinkModelServiceStreamerListByHisID
//getSubLinkModelServiceFutureList
//getSubLinkModelServiceFutureListByHisID
//getSubLinkModelServiceStreamerListByIdParent
//getSubLinkModelServiceFutureListByIdParent





  Future<List<SubLinkModel>?> getSubLinkModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<SubLinkModel>? SubLinkModelFuture =
    await SubLinkModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (SubLinkModelFuture == null) {
      return null;
    } else {
      return SubLinkModelFuture;
    }
  }

  Future<SubLinkModel?> getSubLinkModelServiceFutureOnceByHisID(
      String token, String id) async {
    SubLinkModel? SubLinkModelFuture =
    await SubLinkModelServiceFutureOnceByHisID().find(token, id);
    return SubLinkModelFuture;
  }



  // Future<List<SubLinkModel>?>
  // getSubLinkModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<SubLinkModel>? SubLinkModelFuture =
  //   await SubLinkModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (SubLinkModelFuture == null) {
  //     return null;
  //   } else {
  //     return SubLinkModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getSubLinkModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SubLinkModelFuture =
    await SubLinkModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return SubLinkModelFuture;
  }

  Future<Map<String, dynamic>> getSubLinkModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SubLinkModelFuture =
    await SubLinkModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return SubLinkModelFuture;
  }




//fetch
//getATypePropertyModelServiceStreamerList
//getATypePropertyModelServiceStreamerListByHisID
//getATypePropertyModelServiceFutureList
//getATypePropertyModelServiceFutureListByHisID
//getATypePropertyModelServiceStreamerListByIdParent
//getATypePropertyModelServiceFutureListByIdParent





  Future<List<ATypePropertyModel>?> getATypePropertyModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<ATypePropertyModel>? ATypePropertyModelFuture =
    await ATypePropertyModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (ATypePropertyModelFuture == null) {
      return null;
    } else {
      return ATypePropertyModelFuture;
    }
  }

  Future<ATypePropertyModel?> getATypePropertyModelServiceFutureOnceByHisID(
      String token, String id) async {
    ATypePropertyModel? ATypePropertyModelFuture =
    await ATypePropertyModelServiceFutureOnceByHisID().find(token, id);
    return ATypePropertyModelFuture;
  }



  // Future<List<ATypePropertyModel>?>
  // getATypePropertyModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<ATypePropertyModel>? ATypePropertyModelFuture =
  //   await ATypePropertyModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (ATypePropertyModelFuture == null) {
  //     return null;
  //   } else {
  //     return ATypePropertyModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getATypePropertyModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ATypePropertyModelFuture =
    await ATypePropertyModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return ATypePropertyModelFuture;
  }

  Future<Map<String, dynamic>> getATypePropertyModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ATypePropertyModelFuture =
    await ATypePropertyModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return ATypePropertyModelFuture;
  }



//fetch
//getSettingOperationModelServiceStreamerList
//getSettingOperationModelServiceStreamerListByHisID
//getSettingOperationModelServiceFutureList
//getSettingOperationModelServiceFutureListByHisID
//getSettingOperationModelServiceStreamerListByIdParent
//getSettingOperationModelServiceFutureListByIdParent





  Future<List<SettingOperationModel>?> getSettingOperationModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<SettingOperationModel>? SettingOperationModelFuture =
    await SettingOperationModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (SettingOperationModelFuture == null) {
      return null;
    } else {
      return SettingOperationModelFuture;
    }
  }

  Future<SettingOperationModel?> getSettingOperationModelServiceFutureOnceByHisID(
      String token, String id) async {
    SettingOperationModel? SettingOperationModelFuture =
    await SettingOperationModelServiceFutureOnceByHisID().find(token, id);
    return SettingOperationModelFuture;
  }



  // Future<List<SettingOperationModel>?>
  // getSettingOperationModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<SettingOperationModel>? SettingOperationModelFuture =
  //   await SettingOperationModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (SettingOperationModelFuture == null) {
  //     return null;
  //   } else {
  //     return SettingOperationModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getSettingOperationModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingOperationModelFuture =
    await SettingOperationModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingOperationModelFuture;
  }

  Future<Map<String, dynamic>> getSettingOperationModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingOperationModelFuture =
    await SettingOperationModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingOperationModelFuture;
  }






  Future<List<SettingDepartmentModel>?> getSettingDepartmentModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<SettingDepartmentModel>? SettingDepartmentModelFuture =
    await SettingDepartmentModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (SettingDepartmentModelFuture == null) {
      return null;
    } else {
      return SettingDepartmentModelFuture;
    }
  }

  Future<SettingDepartmentModel?> getSettingDepartmentModelServiceFutureOnceByHisID(
      String token, String id) async {
    SettingDepartmentModel? SettingDepartmentModelFuture =
    await SettingDepartmentModelServiceFutureOnceByHisID().find(token, id);
    return SettingDepartmentModelFuture;
  }


  //
  // Future<List<SettingDepartmentModel>?>
  // getSettingDepartmentModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<SettingDepartmentModel>? SettingDepartmentModelFuture =
  //   await SettingDepartmentModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (SettingDepartmentModelFuture == null) {
  //     return null;
  //   } else {
  //     return SettingDepartmentModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getSettingDepartmentModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingDepartmentModelFuture =
    await SettingDepartmentModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingDepartmentModelFuture;
  }

  Future<Map<String, dynamic>> getSettingDepartmentModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingDepartmentModelFuture =
    await SettingDepartmentModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingDepartmentModelFuture;
  }






  Future<List<SettingActivitiesModel>?> getSettingActivitiesModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<SettingActivitiesModel>? SettingActivitiesModelFuture =
    await SettingActivitiesModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (SettingActivitiesModelFuture == null) {
      return null;
    } else {
      return SettingActivitiesModelFuture;
    }
  }

  Future<SettingActivitiesModel?> getSettingActivitiesModelServiceFutureOnceByHisID(
      String token, String id) async {
    SettingActivitiesModel? SettingActivitiesModelFuture =
    await SettingActivitiesModelServiceFutureOnceByHisID().find(token, id);
    return SettingActivitiesModelFuture;
  }





  Future<Map<String, dynamic>> getSettingActivitiesModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingActivitiesModelFuture =
    await SettingActivitiesModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingActivitiesModelFuture;
  }

  Future<Map<String, dynamic>> getSettingActivitiesModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingActivitiesModelFuture =
    await SettingActivitiesModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingActivitiesModelFuture;
  }





  Future<List<SettingCategoriesModel>?> getSettingCategoriesModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<SettingCategoriesModel>? SettingCategoriesModelFuture =
    await SettingCategoriesModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (SettingCategoriesModelFuture == null) {
      return null;
    } else {
      return SettingCategoriesModelFuture;
    }
  }

  Future<SettingCategoriesModel?> getSettingCategoriesModelServiceFutureOnceByHisID(
      String token, String id) async {
    SettingCategoriesModel? SettingCategoriesModelFuture =
    await SettingCategoriesModelServiceFutureOnceByHisID().find(token, id);
    return SettingCategoriesModelFuture;
  }






  Future<Map<String, dynamic>> getSettingCategoriesModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingCategoriesModelFuture =
    await SettingCategoriesModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingCategoriesModelFuture;
  }

  Future<Map<String, dynamic>> getSettingCategoriesModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingCategoriesModelFuture =
    await SettingCategoriesModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingCategoriesModelFuture;
  }



  Future<List<SettingSchemaModel>?> getSettingSchemaModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<SettingSchemaModel>? SettingSchemaModelFuture =
    await SettingSchemaModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (SettingSchemaModelFuture == null) {
      return null;
    } else {
      return SettingSchemaModelFuture;
    }
  }

  Future<SettingSchemaModel?> getSettingSchemaModelServiceFutureOnceByHisID(
      String token, String id) async {
    SettingSchemaModel? SettingSchemaModelFuture =
    await SettingSchemaModelServiceFutureOnceByHisID().find(token, id);
    return SettingSchemaModelFuture;
  }





  Future<Map<String, dynamic>> getSettingSchemaModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingSchemaModelFuture =
    await SettingSchemaModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingSchemaModelFuture;
  }

  Future<Map<String, dynamic>> getSettingSchemaModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> SettingSchemaModelFuture =
    await SettingSchemaModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return SettingSchemaModelFuture;
  }




//fetch
//getStoresModelServiceStreamerList
//getStoresModelServiceStreamerListByHisID
//getStoresModelServiceFutureList
//getStoresModelServiceFutureListByHisID
//getStoresModelServiceStreamerListByIdParent
//getStoresModelServiceFutureListByIdParent





  Future<List<StoresModel>?> getStoresModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<StoresModel>? StoresModelFuture =
    await StoresModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (StoresModelFuture == null) {
      return null;
    } else {
      return StoresModelFuture;
    }
  }

  Future<StoresModel?> getStoresModelServiceFutureOnceByHisID(
      String token, String id) async {
    StoresModel? StoresModelFuture =
    await StoresModelServiceFutureOnceByHisID().find(token, id);
    return StoresModelFuture;
  }

  Future<UserApp?> getUserAppServiceFutureOnceByHisID(String token, String id) async {
    UserApp? UserAppFuture = await UserAppServiceFutureOnceByHisID().find(token, id);
    return UserAppFuture;
  }

  // Future<List<StoresModel>?>
  // getStoresModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<StoresModel>? StoresModelFuture =
  //   await StoresModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (StoresModelFuture == null) {
  //     return null;
  //   } else {
  //     return StoresModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getStoresModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> StoresModelFuture =
    await StoresModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return StoresModelFuture;
  }

  Future<Map<String, dynamic>> getStoresModelServiceFutureListDynNextPrev(
       String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch,
      [String AndORSearchDyn='And']
      ) async {
    Map<String, dynamic> StoresModelFuture =
    await StoresModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token);

    //print('ok6');
    return StoresModelFuture;
  }


//fetch
//getCoreMainModelServiceStreamerList
//getCoreMainModelServiceStreamerListByHisID
//getCoreMainModelServiceFutureList
//getCoreMainModelServiceFutureListByHisID
//getCoreMainModelServiceStreamerListByIdParent
//getCoreMainModelServiceFutureListByIdParent





  Future<List<CoreMainModel>?> getCoreMainModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<CoreMainModel>? CoreMainModelFuture =
    await CoreMainModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (CoreMainModelFuture == null) {
      return null;
    } else {
      return CoreMainModelFuture;
    }
  }

  Future<CoreMainModel?> getCoreMainModelServiceFutureOnceByHisID(
      String token, String id) async {
    CoreMainModel? CoreMainModelFuture =
    await CoreMainModelServiceFutureOnceByHisID().find(token, id);
    return CoreMainModelFuture;
  }






  Future<Map<String, dynamic>> getCoreMainModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> CoreMainModelFuture =
    await CoreMainModelServiceFutureListDynSerch().find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return CoreMainModelFuture;
  }

  Future<Map<String, dynamic>> getCoreMainModelServiceFutureListDynNextPrev(
      String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch,
      [String AndORSearchDyn='And']

      ) async {
    print('core 111');
    Map<String, dynamic> CoreMainModelFuture =
    await CoreMainModelServiceFutureListDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token,listElementForSearch);
    print('core ret 12');
    //print('ok6');
    return CoreMainModelFuture;
  }
  Future<Map<String, dynamic>> getConvInCoreBuIdUser(
      String IdUser,
      int offset,
      int limite,
      String token

      ) async {
    print('core 111');
    Map<String, dynamic> CoreMainModelFuture =
    await  find(IdUser, offset, limite,token);
    print('core ret 12');
    //print('ok6');
    return CoreMainModelFuture;
  }
  Future<Map<String,dynamic>> find( String IdUser,int offset ,int limite ,String token) async {

    //print('ok3');
    http.Response res =
    await http.post(
      Uri.parse(get_my_convrs),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token':  token,
      },
      //{'Index':{ '\$gt': 1 }}
      body: jsonEncode(
          {"id":IdUser,"page":offset*limite,"limit":limite }
      ),
    );
    //print('ok4');
    if(res.statusCode==200){
      //print('ok5');
      int countDocs=0;
      final resObj = jsonDecode(res.body);
      // print(resObj);

      countDocs =  resObj["resCountDocs"] ;

      List<CoreMainModel> lt=[];
      final lju =  resObj["resDocs"];
      print(lju.length);
      lju.forEach((doc) {

        lt.add(CoreMainModel.fromMap(doc)) ;
      });
      return {"countDocs":countDocs,"lu":lt};
      // return lt;
    }else{
      // //print('else');
      // //print(jsonDecode(res.body));
      return {"countDocs":0,"lu":[]};
      // return null;
    }




  }

  Future<int> getCountCoreMainModelServiceFutureListDynNextPrev(
      String sort,
      int offset,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch,
      [String AndORSearchDyn='And']

      ) async {
    return
    await CoreMainModelServiceFutureCountDynNextPrev()
        .find(sort, offset, limite, searchText, searchExpr, token,listElementForSearch);

  }





  Future<List<CoreReactUserModel>?> getCoreReactUserModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<CoreReactUserModel>? CoreReactUserModelFuture =
    await CoreReactUserModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (CoreReactUserModelFuture == null) {
      return null;
    } else {
      return CoreReactUserModelFuture;
    }
  }

  Future<CoreReactUserModel?> getCoreReactUserModelServiceFutureOnceByHisID(
      String token, String id) async {
    CoreReactUserModel? CoreReactUserModelFuture =
    await CoreReactUserModelServiceFutureOnceByHisID().find(token, id);
    return CoreReactUserModelFuture;
  }



  // Future<List<CoreReactUserModel>?>
  // getCoreReactUserModelServiceFutureListByIdParent(
  //     //String token,String idParentName,String idParentValue
  //     String token,
  //     [int page = 0,
  //       int limit = 20,
  //       String sort = '',
  //       Map<String, dynamic>? filter]) async {
  //   List<CoreReactUserModel>? CoreReactUserModelFuture =
  //   await CoreReactUserModelServiceFutureListByIdParent()
  //       .find(token, page, limit, sort, filter);
  //   if (CoreReactUserModelFuture == null) {
  //     return null;
  //   } else {
  //     return CoreReactUserModelFuture;
  //   }
  // }


  Future<Map<String, dynamic>> getCoreReactUserModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> CoreReactUserModelFuture =
    await CoreReactUserModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return CoreReactUserModelFuture;
  }

  Future<Map<String, dynamic>> getCoreReactUserModelServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch
      ) async {
    Map<String, dynamic> CoreReactUserModelFuture =
    await CoreReactUserModelServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token,listElementForSearch);

    //print('ok6');
    return CoreReactUserModelFuture;
  }





//fetch
//getConversationsModelServiceStreamerList
//getConversationsModelServiceStreamerListByHisID
//getConversationsModelServiceFutureList
//getConversationsModelServiceFutureListByHisID
//getConversationsModelServiceStreamerListByIdParent
//getConversationsModelServiceFutureListByIdParent





  Future<List<ConversationsModel>?> getConversationsModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<ConversationsModel>? ConversationsModelFuture =
    await ConversationsModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (ConversationsModelFuture == null) {
      return null;
    } else {
      return ConversationsModelFuture;
    }
  }

  Future<ConversationsModel?> getConversationsModelServiceFutureOnceByHisID(
      String token, String id) async {
    ConversationsModel? ConversationsModelFuture =
    await ConversationsModelServiceFutureOnceByHisID().find(token, id);
    return ConversationsModelFuture;
  }






  Future<Map<String, dynamic>> getConversationsModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ConversationsModelFuture =
    await ConversationsModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return ConversationsModelFuture;
  }

  Future<Map<String, dynamic>> getConversationsModelServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch,
      [String AndORSearchDyn='OR']
      ) async {
    Map<String, dynamic> ConversationsModelFuture =
    await ConversationsModelServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token,listElementForSearch,AndORSearchDyn);

    //print('ok6');
    return ConversationsModelFuture;
  }




//fetch
//getConvMessageModelServiceStreamerList
//getConvMessageModelServiceStreamerListByHisID
//getConvMessageModelServiceFutureList
//getConvMessageModelServiceFutureListByHisID
//getConvMessageModelServiceStreamerListByIdParent
//getConvMessageModelServiceFutureListByIdParent





  Future<List<ConvMessageModel>?> getConvMessageModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<ConvMessageModel>? ConvMessageModelFuture =
    await ConvMessageModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (ConvMessageModelFuture == null) {
      return null;
    } else {
      return ConvMessageModelFuture;
    }
  }

  Future<ConvMessageModel?> getConvMessageModelServiceFutureOnceByHisID(
      String token, String id) async {
    ConvMessageModel? ConvMessageModelFuture =
    await ConvMessageModelServiceFutureOnceByHisID().find(token, id);
    return ConvMessageModelFuture;
  }






  Future<Map<String, dynamic>> getConvMessageModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ConvMessageModelFuture =
    await ConvMessageModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return ConvMessageModelFuture;
  }

  Future<Map<String, dynamic>> getConvMessageModelServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch) async {
    Map<String, dynamic> ConvMessageModelFuture =
    await ConvMessageModelServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token,listElementForSearch);

    //print('ok6');
    return ConvMessageModelFuture;
  }


//fetch
//getBannerItemModelServiceStreamerList
//getBannerItemModelServiceStreamerListByHisID
//getBannerItemModelServiceFutureList
//getBannerItemModelServiceFutureListByHisID
//getBannerItemModelServiceStreamerListByIdParent
//getBannerItemModelServiceFutureListByIdParent





  Future<List<BannerItemModel>?> getBannerItemModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<BannerItemModel>? BannerItemModelFuture =
    await BannerItemModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (BannerItemModelFuture == null) {
      return null;
    } else {
      return BannerItemModelFuture;
    }
  }

  Future<BannerItemModel?> getBannerItemModelServiceFutureOnceByHisID(
      String token, String id) async {
    BannerItemModel? BannerItemModelFuture =
    await BannerItemModelServiceFutureOnceByHisID().find(token, id);
    return BannerItemModelFuture;
  }






  Future<Map<String, dynamic>> getBannerItemModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> BannerItemModelFuture =
    await BannerItemModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return BannerItemModelFuture;
  }

  Future<Map<String, dynamic>> getBannerItemModelServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch
      ) async {
    Map<String, dynamic> BannerItemModelFuture =
    await BannerItemModelServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return BannerItemModelFuture;
  }




  Future<List<BubbleItemModel>?> getBubbleItemModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<BubbleItemModel>? BubbleItemModelFuture =
    await BubbleItemModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (BubbleItemModelFuture == null) {
      return null;
    } else {
      return BubbleItemModelFuture;
    }
  }

  Future<BubbleItemModel?> getBubbleItemModelServiceFutureOnceByHisID(
      String token, String id) async {
    BubbleItemModel? BubbleItemModelFuture =
    await BubbleItemModelServiceFutureOnceByHisID().find(token, id);
    return BubbleItemModelFuture;
  }





  Future<Map<String, dynamic>> getBubbleItemModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> BubbleItemModelFuture =
    await BubbleItemModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return BubbleItemModelFuture;
  }

  Future<Map<String, dynamic>> getBubbleItemModelServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch) async {
    Map<String, dynamic> BubbleItemModelFuture =
    await BubbleItemModelServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return BubbleItemModelFuture;
  }








  Future<List<Updatelogtable>?> getUpdatelogtableServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<Updatelogtable>? UpdatelogtableFuture =
    await UpdatelogtableServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (UpdatelogtableFuture == null) {
      return null;
    } else {
      return UpdatelogtableFuture;
    }
  }

  Future<Updatelogtable?> getUpdatelogtableServiceFutureOnceByHisID(
      String token, String id) async {
    Updatelogtable? UpdatelogtableFuture =
    await UpdatelogtableServiceFutureOnceByHisID().find(token, id);
    return UpdatelogtableFuture;
  }





  Future<Map<String, dynamic>> getUpdatelogtableServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> UpdatelogtableFuture =
    await UpdatelogtableServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return UpdatelogtableFuture;
  }

  Future<Map<String, dynamic>> getUpdatelogtableServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> UpdatelogtableFuture =
    await UpdatelogtableServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token);

    //print('ok6');
    return UpdatelogtableFuture;
  }



//fetch
//getUserFeedbackOnCoreServiceStreamerList
//getUserFeedbackOnCoreServiceStreamerListByHisID
//getUserFeedbackOnCoreServiceFutureList
//getUserFeedbackOnCoreServiceFutureListByHisID
//getUserFeedbackOnCoreServiceStreamerListByIdParent
//getUserFeedbackOnCoreServiceFutureListByIdParent





  Future<List<UserFeedbackOnCore>?> getUserFeedbackOnCoreServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<UserFeedbackOnCore>? UserFeedbackOnCoreFuture =
    await UserFeedbackOnCoreServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (UserFeedbackOnCoreFuture == null) {
      return null;
    } else {
      return UserFeedbackOnCoreFuture;
    }
  }

  Future<UserFeedbackOnCore?> getUserFeedbackOnCoreServiceFutureOnceByHisID(
      String token, String id) async {
    UserFeedbackOnCore? UserFeedbackOnCoreFuture =
    await UserFeedbackOnCoreServiceFutureOnceByHisID().find(token, id);
    return UserFeedbackOnCoreFuture;
  }






  Future<Map<String, dynamic>> getUserFeedbackOnCoreServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> UserFeedbackOnCoreFuture =
    await UserFeedbackOnCoreServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return UserFeedbackOnCoreFuture;
  }

  Future<Map<String, dynamic>> getUserFeedbackOnCoreServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> UserFeedbackOnCoreFuture =
    await UserFeedbackOnCoreServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return UserFeedbackOnCoreFuture;
  }




  Future<List<MainTableFeedback>?> getMainTableFeedbackServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<MainTableFeedback>? MainTableFeedbackFuture =
    await MainTableFeedbackServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (MainTableFeedbackFuture == null) {
      return null;
    } else {
      return MainTableFeedbackFuture;
    }
  }

  Future<MainTableFeedback?> getMainTableFeedbackServiceFutureOnceByHisID(
      String token, String id) async {
    MainTableFeedback? MainTableFeedbackFuture =
    await MainTableFeedbackServiceFutureOnceByHisID().find(token, id);
    return MainTableFeedbackFuture;
  }






  Future<Map<String, dynamic>> getMainTableFeedbackServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> MainTableFeedbackFuture =
    await MainTableFeedbackServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return MainTableFeedbackFuture;
  }

  Future<Map<String, dynamic>> getMainTableFeedbackServiceFutureListDynNextPrev(
       String  sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token,
      List<SearchDynModel>? listElementForSearch) async {
    Map<String, dynamic> MainTableFeedbackFuture =
    await MainTableFeedbackServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return MainTableFeedbackFuture;
  }



//fetch
//getNotificationModelServiceStreamerList
//getNotificationModelServiceStreamerListByHisID
//getNotificationModelServiceFutureList
//getNotificationModelServiceFutureListByHisID
//getNotificationModelServiceStreamerListByIdParent
//getNotificationModelServiceFutureListByIdParent





  Future<List<NotificationModel>?> getNotificationModelServiceFutureList(
      // String token
      String token,
      [int page = 0,
        int limit = 20,
        String sort = '',
        Map<String, dynamic>? filter]) async {
    List<NotificationModel>? NotificationModelFuture =
    await NotificationModelServiceFutureList()
        .find(token, page, limit, sort, filter);
    if (NotificationModelFuture == null) {
      return null;
    } else {
      return NotificationModelFuture;
    }
  }

  Future<NotificationModel?> getNotificationModelServiceFutureOnceByHisID(
      String token, String id) async {
    NotificationModel? NotificationModelFuture =
    await NotificationModelServiceFutureOnceByHisID().find(token, id);
    return NotificationModelFuture;
  }






  Future<Map<String, dynamic>> getNotificationModelServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> NotificationModelFuture =
    await NotificationModelServiceFutureListDynSerch()
        .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return NotificationModelFuture;
  }

  Future<Map<String, dynamic>> getNotificationModelServiceFutureListDynNextPrev(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> NotificationModelFuture =
    await NotificationModelServiceFutureListDynNextPrev()
        .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return NotificationModelFuture;
  }











}
