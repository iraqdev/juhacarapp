//getCoreWithTypeFilter
import 'package:flutter/cupertino.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/AnyFilterModel.dart';
import 'package:juhacar/model/generateMOd/GroupForListViewModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CentralGetCOREWithTypeFilter {
  int AddEditMode = 0;
  bool isNotHaveImage = false;
  var task;
  bool beginLoad = false;

  late MyUsersApp_Provider myUsersApp_Provider;
  String token = '';
  List<CoreMainModel> lcoreMainModel = [];
  void initMyClassCORE(
    context, [
    int countDoc = 0,
    int countpage = 0,
    int limit = 200,
  ]) {}

  //list conversation

  Future<List<ConversationsModel>> getListConversation(
    BuildContext context,
    String CoreOrAsk,
    String CoreId,
    // String OwnerId,
    [
    int offset = 0,
    int limit = 200,
    String sortDir = 'DESC',
  ]) async {
    List<SearchDynModel>? listElementForSearch = [];
    List<SearchDynModel> textExpr = [];
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    List<ConversationsModel> lConversationsModel = [];
    try {
      print('lcoreMainModel');

      SearchDynModel sdm = addToTextExpr(
        nameF: ConversationsModel.FromCoreOrAskFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: CoreOrAsk,
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.CoreOrAskFN());
      textExpr.add(sdm);

      if (CoreId.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: ConversationsModel.CoreIdFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: CoreId,
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere(
            (element) => element.nameF == ConversationsModel.CoreIdFN());
        textExpr.add(sdm);
      }

      //// اذا تبقيه معناه يجيب فقط موظف الشركة مو كل مرايلات الشركة

      // if(OwnerId.isNotEmpty){
      //   SearchDynModel sdm =   addToTextExpr(
      //     nameF: ConversationsModel.OwnerCoreUserIdFN(),
      //     typeF: 'string',
      //     haveRange: false,
      //     opr1: '=',
      //     valueF1: OwnerId,
      //     opr2: '',
      //     valueF2: '',
      //   );
      //
      //   textExpr.removeWhere((element) => element.nameF ==  ConversationsModel.OwnerCoreUserIdFN());
      //   textExpr.add(sdm);
      // }

      final mres = await dataBaseProvider()
          .getConversationsModelServiceFutureListDynNextPrev(
              '\"Index\" $sortDir ',
              offset,
              limit,
              '',
              textExpr,
              token,
              listElementForSearch);

      List<ConversationsModel>? lConversationsModeltmp = mres["lu"];

      if (lConversationsModeltmp!.length > 0) {
        lConversationsModel = lConversationsModeltmp;
        print(lConversationsModel.length);
        for (int i = 0; i < lConversationsModel.length; ++i) {
          lConversationsModel[i].AddEditMode = 2;
        }
      } else {
        lConversationsModel = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      lConversationsModel = [];
    } finally {
      return lConversationsModel;
    }
  }

  Future<List<ConversationsModel>> getListConversationByInterstedUserId(
    BuildContext context,
    String CoreOrAsk,
    String CoreIdIntrestedInCoreUserId, [
    int offset = 0,
    int limit = 200,
    String sortDir = 'DESC',
  ]) async {
    List<SearchDynModel>? listElementForSearch = [];
    List<SearchDynModel> textExpr = [];
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    List<ConversationsModel> lConversationsModel = [];
    try {
      print('lcoreMainModel');

      SearchDynModel sdm = addToTextExpr(
        nameF: ConversationsModel.FromCoreOrAskFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: CoreOrAsk,
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.CoreOrAskFN());
      textExpr.add(sdm);

      if (CoreIdIntrestedInCoreUserId.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: ConversationsModel.MergedIdFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: CoreIdIntrestedInCoreUserId,
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere(
            (element) => element.nameF == ConversationsModel.MergedIdFN());
        textExpr.add(sdm);
      }

      final mres = await dataBaseProvider()
          .getConversationsModelServiceFutureListDynNextPrev(
              '\"Index\" $sortDir ',
              offset,
              limit,
              '',
              textExpr,
              token,
              listElementForSearch);

      List<ConversationsModel>? lConversationsModeltmp = mres["lu"];

      if (lConversationsModeltmp!.length > 0) {
        lConversationsModel = lConversationsModeltmp;
        print(lConversationsModel.length);
        for (int i = 0; i < lConversationsModel.length; ++i) {
          lConversationsModel[i].AddEditMode = 2;
        }
      } else {
        lConversationsModel = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      lConversationsModel = [];
    } finally {
      return lConversationsModel;
    }
  }

  Future<CoreMainModel> getSingleConversation(
    BuildContext context,
    String CoreID,
  ) async {
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    CoreMainModel coreMainModel =
        CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
    try {
      CoreMainModel? coreMainModeltmp = await dataBaseProvider()
          .getCoreMainModelServiceFutureOnceByHisID(token, CoreID);

      if (coreMainModeltmp != null) {
        coreMainModel = CoreMainModel.fromMap(coreMainModeltmp.toJsonID());
        coreMainModel.AddEditMode = 2;
        for (int j = 0; j < coreMainModel.ListMedia!.length; ++j) {
          coreMainModel.ListMedia![j].AddEditMode = 2;
        }
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      // lcoreMainModel=[];
    } finally {
      return coreMainModel;
    }
  }

  Future<List<ConversationsModel>> getAllMyConversations(
      BuildContext context, String MyUserId, int offset,
      [int limit = 200,
      String sortDir = 'DESC',
      String andOrSearchDyn = 'Or']) async {
    List<ConversationsModel> AllMyConversations = [];
    List<SearchDynModel> searchCriteria = [];
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();

    try {
      // Clear the list before starting a new query
      AllMyConversations.clear();

      // Add search criteria for OwnerCoreUserId
      SearchDynModel ownerCriteria = addToTextExpr(
        nameF: ConversationsModel.OwnerCoreUserIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: MyUserId,
        opr2: '',
        valueF2: '',
      );
      searchCriteria.add(ownerCriteria);
      print(ownerCriteria.toJsonID());
      // Add search criteria for IntrestedInCoreUserId
      SearchDynModel interestedCriteria = addToTextExpr(
        nameF: ConversationsModel.IntrestedInCoreUserIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: MyUserId,
        opr2: '',
        valueF2: '',
      );
      searchCriteria.add(interestedCriteria);
      print(interestedCriteria.toJsonID());
      final mres = await dataBaseProvider()
          .getConversationsModelServiceFutureListDynNextPrev(
              '\"Index\" $sortDir ',
              offset,
              limit,
              '',
              searchCriteria,
              token,
              [],
              'Or');

      List<ConversationsModel>? lConversationsModeltmp = mres["lu"];

      if (lConversationsModeltmp!.length > 0) {
        AllMyConversations = lConversationsModeltmp;
        print(AllMyConversations.length);
        for (int i = 0; i < AllMyConversations.length; ++i) {
          AllMyConversations[i].AddEditMode = 2;
        }
      } else {
        AllMyConversations = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      AllMyConversations = [];
    } finally {
      return AllMyConversations;
    }
  }

  Future<bool> deleteConversation(
      CoreMainModel coreMainModel, BuildContext context) async {
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();

    MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
    List<String> lImagePath = [];
    coreMainModel.ListMedia!.forEach((element) {
      if (element.isCopy != 1) {
        lImagePath.add(element.MediaPath!.filename.toString());
      }
    });
    bool IsRemove = await mDbBasicInfoFun.deleteDocFun(
        CoreMainModel.staticNameCollection(),
        coreMainModel.id.toString(),
        token.toString(),
        lImagePath,
        context);
    if (IsRemove == true) {
      print('remove it');
    } else {
      showSnackBar(
        context,
        'Model select is empty',
      );
    }

    return false;
  }

  //List Message
  //list conversation

  Future<List<ConvMessageModel>> getListMessageByConversationsID(
    BuildContext context,
    String ConversationsID, [
    int offset = 0,
    int limit = 200,
    String sortDir = 'DESC',
  ]) async {
    List<SearchDynModel>? listElementForSearch = [];
    List<SearchDynModel> textExpr = [];
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    List<ConvMessageModel> lConvMessageModel = [];
    try {
      print('lcoreMainModel');

      SearchDynModel sdm = addToTextExpr(
        nameF: ConvMessageModel.Id_ConversationFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: ConversationsID,
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere(
          (element) => element.nameF == ConvMessageModel.Id_ConversationFN());
      textExpr.add(sdm);

      final mres = await dataBaseProvider()
          .getConvMessageModelServiceFutureListDynNextPrev(
              '\"Index\" $sortDir ',
              offset,
              limit,
              '',
              textExpr,
              token,
              listElementForSearch);

      List<ConvMessageModel>? lConvMessageModeltmp = mres["lu"];

      if (lConvMessageModeltmp!.length > 0) {
        lConvMessageModel = lConvMessageModeltmp;
        print(lConvMessageModel.length);
        for (int i = 0; i < lConvMessageModel.length; ++i) {
          lConvMessageModel[i].AddEditMode = 2;
        }
      } else {
        lConvMessageModel = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      lConvMessageModel = [];
    } finally {
      return lConvMessageModel;
    }
  }

  //end List Message
  /// API for testing reels
  Future<List<CoreMainModel>> getShortsData(
      String token, int page, int limit, List<SearchDynModel>? textExpr) async {
    List<CoreMainModel> lt = [];
    http.Response res = await http.post(
      Uri.parse(getReelsQuery),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: jsonEncode({
        "collection": CoreMainModel.staticNameCollection(),
        "page": page, //0
        "limit": limit, //30
        "sort": "\"Index\" DESC ",
        "searchText": '',
        "searchExpr": textExpr,
        'listElementForSearch': null
      }),
    );

    if (res.statusCode == 200) {
      final resObj = jsonDecode(res.body);
      final lju = resObj["resDocs"];

      lju.forEach((doc) {
        lt.add(CoreMainModel.fromMap(doc));
      });
      lt.forEach((element) {
        element.AddEditMode = 2;
        element.ListMedia!.forEach((elementM) {
          elementM.AddEditMode = 2;
        });
      });
      return lt;
    } else {
      return lt;
    }
  }

  /// API for testing reels
  Future<List<CoreMainModel>> getMyShortsData(
      String token, int page, int limit, List<SearchDynModel>? textExpr) async {
    try {
      List<CoreMainModel> lt = [];
      final mres = await dataBaseProvider()
          .getCoreMainModelServiceFutureListDynNextPrev(
              '\"Index\" DESC ', page, limit, '', textExpr, token, [], 'And');

      List<CoreMainModel>? lcoreMainModeltmp = mres["lu"];
      if (lcoreMainModeltmp!.length > 0) {
        lt = lcoreMainModeltmp;

        lt.forEach((element) {
          element.AddEditMode = 2;
          element.ListMedia!.forEach((elementM) {
            elementM.AddEditMode = 2;
          });
        });
        return lt;
      } else {
        return lt;
      }
    } catch (exp) {
      return [];
    }
  }

//getMyShortsData
  Future<List<CoreMainModel>> getCoreMainTable(
      BuildContext context, String CoreOrAsk, bool JustReelPR,
      [String IdStore = '',
      int offset = 0,
      int limit = 200,
      List<SearchDynModel> otherTextExpr = const [],
      List<String> lsearchText = const [],
      List<AnyFilterModel> lAnyFilterModel = const [],
      String sortDir = 'DESC',
      String AndORSearchDyn = 'And']) async {
    List<SearchDynModel> textExpr = [];
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    try {
      print('lcoreMainModel');

      lcoreMainModel.clear();

      SearchDynModel sdm = addToTextExpr(
        nameF: CoreMainModel.CoreOrAskFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: CoreOrAsk,
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.CoreOrAskFN());
      textExpr.add(sdm);

      SearchDynModel sdmReels = addToTextExpr(
        nameF: CoreMainModel.JustReelFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: JustReelPR,
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.JustReelFN());
      textExpr.add(sdmReels);

      if (IdStore.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: CoreMainModel.StoreIdFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: IdStore,
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere(
            (element) => element.nameF == CoreMainModel.StoreIdFN());
        textExpr.add(sdm);
      }

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.FullTextFN());
      lsearchText.forEach((searchText) {
        if (searchText.isNotEmpty) {
          SearchDynModel sdm = addToTextExpr(
            nameF: CoreMainModel.FullTextFN(),
            typeF: 'string',
            haveRange: false,
            opr1: 'like', //'SIMILARITY',//
            valueF1: searchText,
            opr2: '',
            valueF2: '',
          );

          textExpr.removeWhere((element) =>
              (element.nameF == CoreMainModel.FullTextFN()) &&
              (element.valueF1 == searchText.toString()));
          textExpr.add(sdm);
        }
      });
      List<SearchDynModel>? listElementForSearch = [];
      listElementForSearch.removeWhere(
          (element) => element.nameF == CoreMainModel.ListAttributesFN());
      lAnyFilterModel.forEach((elementFilter) {
        print(elementFilter.TitleProperty);
        print(elementFilter.idaVAlaue);

        SearchDynModel sdm = addToTextExpr(
          nameF: CoreMainModel.ListAttributesFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=', //'SIMILARITY',//
          valueF1: elementFilter.TitleProperty,
          opr2: '',
          valueF2: elementFilter.idaVAlaue,
        );

        listElementForSearch.add(sdm);
      });
      listElementForSearch.forEach((element) {
        print(element);
      });

      //final mres = await dataBaseProvider().getCoreMainModelServiceFutureListDynSerch('\"Index\" DESC ', 0, limit, '', textExpr, token);
      //(sort, page, limite, searchText, searchExpr, token)h
      textExpr.addAll(otherTextExpr);
      print('core got to 111');
      final mres = await dataBaseProvider()
          .getCoreMainModelServiceFutureListDynNextPrev(
              '\"Index\" $sortDir ',
              offset,
              limit,
              '',
              textExpr,
              token,
              listElementForSearch,
              AndORSearchDyn);

      print('core ret 111');

      List<CoreMainModel>? lcoreMainModeltmp = mres["lu"];

      if (lcoreMainModeltmp!.length > 0) {
        lcoreMainModel = lcoreMainModeltmp;
        print(lcoreMainModel.length);
        for (int i = 0; i < lcoreMainModel.length; ++i) {
          lcoreMainModel[i].AddEditMode = 2;
          for (int j = 0; j < lcoreMainModel[i].ListMedia!.length; ++j) {
            lcoreMainModel[i].ListMedia![j].AddEditMode = 2;
          }
        }
      } else {
        lcoreMainModel = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      lcoreMainModel = [];
    } finally {
      return lcoreMainModel;
    }
  }

  Future<List<CoreMainModel>> getConvInCoreByIdUSer(
    BuildContext context,
    String IdUser,
    int offset,
    int limit,
  ) async {
    List<SearchDynModel> textExpr = [];
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    try {
      print('convInCore');
      lcoreMainModel.clear();

      textExpr.clear();

      print('core got to 111');
      final mres = await dataBaseProvider()
          .getConvInCoreBuIdUser(IdUser, offset, limit, token);

      print('core ret 111');

      List<CoreMainModel>? lcoreMainModeltmp = mres["lu"];

      if (lcoreMainModeltmp!.length > 0) {
        lcoreMainModel = lcoreMainModeltmp;
        print(lcoreMainModel.length);
        for (int i = 0; i < lcoreMainModel.length; ++i) {
          lcoreMainModel[i].AddEditMode = 2;
          for (int j = 0; j < lcoreMainModel[i].ListMedia!.length; ++j) {
            lcoreMainModel[i].ListMedia![j].AddEditMode = 2;
          }
        }
      } else {
        lcoreMainModel = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      lcoreMainModel = [];
    } finally {
      return lcoreMainModel;
    }
  }

  Future<int> getCountCoreMainTable(
      BuildContext context, String CoreOrAsk, bool JustReelPR,
      [String IdStore = '',
      int offset = 0,
      int limit = 200,
      List<SearchDynModel> otherTextExpr = const [],
      List<String> lsearchText = const [],
      List<AnyFilterModel> lAnyFilterModel = const [],
      String sortDir = 'DESC',
      String AndORSearchDyn = 'And']) async {
    int countDocs = 0;
    List<SearchDynModel> textExpr = [];
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    try {
      print('lcoreMainModel');

      lcoreMainModel.clear();

      SearchDynModel sdm = addToTextExpr(
        nameF: CoreMainModel.CoreOrAskFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: CoreOrAsk,
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.CoreOrAskFN());
      textExpr.add(sdm);

      SearchDynModel sdmReels = addToTextExpr(
        nameF: CoreMainModel.JustReelFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: JustReelPR,
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.JustReelFN());
      textExpr.add(sdmReels);

      if (IdStore.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: CoreMainModel.StoreIdFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: IdStore,
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere(
            (element) => element.nameF == CoreMainModel.StoreIdFN());
        textExpr.add(sdm);
      }

      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.FullTextFN());
      lsearchText.forEach((searchText) {
        if (searchText.isNotEmpty) {
          SearchDynModel sdm = addToTextExpr(
            nameF: CoreMainModel.FullTextFN(),
            typeF: 'string',
            haveRange: false,
            opr1: 'like', //'SIMILARITY',//
            valueF1: searchText,
            opr2: '',
            valueF2: '',
          );

          textExpr.removeWhere((element) =>
              (element.nameF == CoreMainModel.FullTextFN()) &&
              (element.valueF1 == searchText.toString()));
          textExpr.add(sdm);
        }
      });
      List<SearchDynModel>? listElementForSearch = [];
      listElementForSearch.removeWhere(
          (element) => element.nameF == CoreMainModel.ListAttributesFN());
      lAnyFilterModel.forEach((elementFilter) {
        print(elementFilter.TitleProperty);
        print(elementFilter.idaVAlaue);

        SearchDynModel sdm = addToTextExpr(
          nameF: CoreMainModel.ListAttributesFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=', //'SIMILARITY',//
          valueF1: elementFilter.TitleProperty,
          opr2: '',
          valueF2: elementFilter.idaVAlaue,
        );

        listElementForSearch.add(sdm);
      });
      listElementForSearch.forEach((element) {
        print(element);
      });

      //final mres = await dataBaseProvider().getCoreMainModelServiceFutureListDynSerch('\"Index\" DESC ', 0, limit, '', textExpr, token);
      //(sort, page, limite, searchText, searchExpr, token)h
      textExpr.addAll(otherTextExpr);
      countDocs = await dataBaseProvider()
          .getCountCoreMainModelServiceFutureListDynNextPrev(
              '\"Index\" $sortDir ',
              offset,
              limit,
              '',
              textExpr,
              token,
              listElementForSearch,
              AndORSearchDyn);

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      countDocs = 0;
    } finally {
      return countDocs;
    }
  }

  Future<CoreMainModel> getSingleCoreMainTable(
    BuildContext context,
    String CoreID,
  ) async {
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    CoreMainModel coreMainModel =
        CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
    try {
      CoreMainModel? coreMainModeltmp = await dataBaseProvider()
          .getCoreMainModelServiceFutureOnceByHisID(token, CoreID);

      if (coreMainModeltmp != null) {
        coreMainModel = CoreMainModel.fromMap(coreMainModeltmp.toJsonID());
        coreMainModel.AddEditMode = 2;
        for (int j = 0; j < coreMainModel.ListMedia!.length; ++j) {
          coreMainModel.ListMedia![j].AddEditMode = 2;
        }
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      // lcoreMainModel=[];
    } finally {
      return coreMainModel;
    }
  }
  // Future<CoreMainModel> updateSingleCoreMainTable(
  //     BuildContext context,
  //     String CoreID,
  //     Map<String,dynamic> propertyCore
  //     ) async {
  //
  //   myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
  //   // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
  //   // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
  //   token = myUsersApp_Provider.userApp.token.toString();
  //   try {
  //
  //
  //     CoreMainModel? coreMainModeltmp = await dataBaseProvider().u( token,CoreID);
  //
  //
  //     if(coreMainModeltmp !=null){
  //       coreMainModel = CoreMainModel.fromMap(coreMainModeltmp.toJsonID());
  //       coreMainModel.AddEditMode=2;
  //       for(int j=0;j< coreMainModel.ListMedia!.length;++j){
  //         coreMainModel.ListMedia![j].AddEditMode=2;
  //       }
  //     }
  //
  //
  //
  //
  //
  //
  //
  //     beginLoad=false;
  //
  //   }catch(exp){
  //     print(exp.toString());
  //     beginLoad=false;
  //     // lcoreMainModel=[];
  //   }finally{
  //     return coreMainModel;
  //   }
  // }

  Future<bool> deleteCoreMainModel(
      CoreMainModel coreMainModel, BuildContext context) async {
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();

    MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
    List<String> lImagePath = [];
    coreMainModel.ListMedia!.forEach((element) {
      if (element.isCopy != 1) {
        lImagePath.add(element.MediaPath!.filename.toString());
      }
    });
    bool IsRemove = await mDbBasicInfoFun.deleteDocFun(
        CoreMainModel.staticNameCollection(),
        coreMainModel.id.toString(),
        token.toString(),
        lImagePath,
        context);
    if (IsRemove == true) {
      print('remove it');
    } else {
      showSnackBar(
        context,
        'Model select is empty',
      );
    }

    return false;
  }

  Future<List<CoreReactUserModel>> getYourCoreReact(
      String token, String User_ID) async {
    List<SearchDynModel> textExpr = [];
    List<CoreReactUserModel> lCoreReactUser = [];
    try {
      print('lcoreMainModel');

      if (User_ID.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: CoreReactUserModel.User_idFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: User_ID,
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere(
            (element) => element.nameF == CoreMainModel.StoreIdFN());
        textExpr.add(sdm);
      }

      final mres = await dataBaseProvider()
          .getCoreReactUserModelServiceFutureListDynSerch(
              '\"id\" DESC ', 0, 1000, '', textExpr, token);

      print('lCoreReactUsertmp mres');
      print(mres);
      List<CoreReactUserModel>? lCoreReactUsertmp = mres["lu"];

      if (lCoreReactUsertmp!.length > 0) {
        lCoreReactUser = lCoreReactUsertmp;
      } else {
        lCoreReactUser = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      lCoreReactUser = [];
    } finally {
      return lCoreReactUser;
    }
  }

  Future<String> ActionLikeUnLikeReact(BuildContext context, String CoreID,
      int AddDelete, String idReact, String User_ID) async {
    print('act 4');
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();

    MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
    List<String> lImagePath = [];
    String isIdOk = '';
    try {
      if (AddDelete == 2) {
        bool isOk = await mDbBasicInfoFun.deleteDocFun(
            CoreReactUserModel.staticNameCollection(),
            idReact.toString(),
            token.toString(),
            lImagePath,
            context,
            2,
            CoreID,
            {'minused_Number_Like': -1});
        if (isOk == true) {
          isIdOk = '';
          print('remove it');
        } else {
          showSnackBar(
            context,
            'Model select is empty',
          );
        }
      } else {
        CoreReactUserModel coreReactUserModel =
            CoreReactUserModel.fromMap(CoreReactUserModel.staticToJsonID());
        coreReactUserModel.React = 1;
        coreReactUserModel.Core_id = CoreID;
        coreReactUserModel.User_id = User_ID;

        isIdOk = await mDbBasicInfoFun.addAnyDocWithRetFun(
            CoreReactUserModel.staticNameCollection(),
            coreReactUserModel.toJsonID(),
            token,
            [],
            context,
            2,
            CoreID,
            {'minused_Number_Like': 1});
      }
    } catch (exp) {
      isIdOk = '';
    } finally {
      print('act 5');
      return isIdOk;
    }
  }

  String getValueInfoForTitle(
      BuildContext context,
      String CoreOrAsk,
      CoreMainModel coreMainModel,
      GSpecialLocalDataProvider gSpecialLocalDataProvider) {
    print('happen here');
    String str = '';
    List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel =
        gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();

    List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel =
        gSpecialLocalDataProvider.lAValuePropertyForAllAppModel.toList();

    List<ItemInGroupForListViewModel> groupedData = [];

    try {
      int index = 0;
      late SettingSchemaModel settingSchemaModel;
      if (CoreOrAsk == 'core') {
        settingSchemaModel =
            gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
                (element) => (element.CategurayId ==
                        coreMainModel.CategoryId.toString() &&
                    element.OperationId == 'supply' &&
                    element.SchemaStatus == 'Ready'),
                orElse: () => SettingSchemaModel.fromMap(
                    SettingSchemaModel.staticToJsonID()));
        if (settingSchemaModel.id.toString().isEmpty) {
          settingSchemaModel =
              gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
                  (element) => (element.DepartmentId ==
                          coreMainModel.DepartmentId.toString() &&
                      element.SchemaStatus == 'Ready'),
                  orElse: () => SettingSchemaModel.fromMap(
                      SettingSchemaModel.staticToJsonID()));
        }
      } else {
        settingSchemaModel =
            gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
                (element) => (element.DepartmentId ==
                        coreMainModel.DepartmentId.toString() &&
                    element.SchemaStatus == 'Ready'),
                orElse: () => SettingSchemaModel.fromMap(
                    SettingSchemaModel.staticToJsonID()));
      }

      print(coreMainModel.ListAttributes!.length);
      // print(settingSchemaModel.SchemaTitle);
      settingSchemaModel.SchemaDetails!.forEach((elementSchemaDetails) {
        // print(elementSchemaDetails.TitleProperty);
        coreMainModel.ListAttributes!.forEach((elementCoreDetailesModel) {
          if (elementSchemaDetails.TitleProperty.toString().trim() ==
              elementCoreDetailesModel.AProperty.toString().trim()) {
            String AProperty = lATitlePropertyForAllAppModel
                .firstWhere(
                    (elementATitleProperty) =>
                        elementATitleProperty.ATitlePropertyDeclareName
                                .toString()
                            .trim() ==
                        elementCoreDetailesModel.AProperty.toString().trim(),
                    orElse: () => ATitlePropertyForAllAppModel.fromMap(
                        ATitlePropertyForAllAppModel.staticToJsonID()))
                .ATitlePropertyValAr
                .toString(); //ATitlePropertyValAr.toString()  // coreDetailesModel.AProperty.toString(),;

            String AValueId =
                elementCoreDetailesModel.AProperty.toString().trim() ==
                        'YearMake'
                    ? elementCoreDetailesModel.AValueId.toString()
                    : lAValuePropertyForAllAppModel
                        .firstWhere(
                            (elementAValue) =>
                                elementAValue.id.toString() ==
                                elementCoreDetailesModel.AValueId.toString(),
                            orElse: () => AValuePropertyForAllAppModel.fromMap(
                                AValuePropertyForAllAppModel.staticToJsonID()))
                        .AValueDescpAr
                        .toString();

            // print(AValueId);
            bool itsMulti = false;
            if (elementSchemaDetails.SingleOrMultiOrLock == 'Multi') {
              itsMulti = true;
              if (groupedData.last.titleGroup.toString() != AProperty) {
                ItemInGroupForListViewModel itemInGroupForListViewModelHin =
                    new ItemInGroupForListViewModel(
                        index, AProperty, '', '', itsMulti, true);
                groupedData.add(itemInGroupForListViewModelHin);
              }
              ItemInGroupForListViewModel itemInGroupForListViewModel =
                  new ItemInGroupForListViewModel(
                      index, AProperty, '', AValueId, itsMulti, false);
              groupedData.add(itemInGroupForListViewModel);
            } else {
              ItemInGroupForListViewModel itemInGroupForListViewModel =
                  new ItemInGroupForListViewModel(
                      index, '', AProperty, AValueId, false, false);
              groupedData.add(itemInGroupForListViewModel);
            }
          }
        });
      });
    } catch (exp) {
      print('exp schema ${exp.toString()}');
    } finally {
      int intlist = 0;
      groupedData.forEach((element) {
        ++intlist;
        // print(element.ValueitemInGroup);
        if (element.itsHeaderGroup == false) {
          str += element.ValueitemInGroup.toString() +
              (intlist == groupedData.length ? "" : ", ");
        }
      });
      return str;
    }
  }

  String getValueInfoForFullText(
      BuildContext context,
      String CoreOrAsk,
      CoreMainModel coreMainModel,
      GSpecialLocalDataProvider gSpecialLocalDataProvider) {
    print('happen here');
    String str = '';
    List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel =
        gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
    List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel =
        gSpecialLocalDataProvider.lAValuePropertyForAllAppModel.toList();
    List<ItemInGroupForListViewModel> groupedData = [];

    try {
      int index = 0;
      SettingSchemaModel settingSchemaModel =
          gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere(
              (element) =>
                  (element.CategurayId == coreMainModel.CategoryId.toString() &&
                      element.OperationId == 'supply' &&
                      element.SchemaStatus == 'Ready'),
              orElse: () => SettingSchemaModel.fromMap(
                  SettingSchemaModel.staticToJsonID()));
      // print(settingSchemaModel.SchemaTitle);
      settingSchemaModel.SchemaDetails!.forEach((elementSchemaDetails) {
        coreMainModel.ListAttributes!.forEach((elementCoreDetailesModel) {
          if (elementSchemaDetails.TitleProperty.toString().trim() ==
              elementCoreDetailesModel.AProperty.toString().trim()) {
            String AProperty = lATitlePropertyForAllAppModel
                .firstWhere(
                    (elementATitleProperty) =>
                        elementATitleProperty.ATitlePropertyDeclareName
                                .toString()
                            .trim() ==
                        elementCoreDetailesModel.AProperty.toString().trim(),
                    orElse: () => ATitlePropertyForAllAppModel.fromMap(
                        ATitlePropertyForAllAppModel.staticToJsonID()))
                .ATitlePropertyValAr
                .toString(); //ATitlePropertyValAr.toString()  // coreDetailesModel.AProperty.toString(),;
            String AValueId = '';
            if (elementCoreDetailesModel.AProperty.toString().trim() ==
                'YearMake') {
              AValueId = elementCoreDetailesModel.AValueId.toString();
            } else {
              //.AValueDescpAr.toString()
              AValuePropertyForAllAppModel
                  aValuePropertyForAllAppModelForGetValue =
                  lAValuePropertyForAllAppModel.firstWhere(
                      (elementAValue) =>
                          elementAValue.id.toString() ==
                          elementCoreDetailesModel.AValueId.toString(),
                      orElse: () => AValuePropertyForAllAppModel.fromMap(
                          AValuePropertyForAllAppModel.staticToJsonID()));
              AValueId =
                  aValuePropertyForAllAppModelForGetValue.AValueDescp.toString()
                          .trim()
                          .isNotEmpty
                      ? aValuePropertyForAllAppModelForGetValue.AValueDescp
                                  .toString()
                              .trim() +
                          ' '
                      : '';
              AValueId += aValuePropertyForAllAppModelForGetValue.AValueDescpAr
                          .toString()
                      .trim()
                      .isNotEmpty
                  ? aValuePropertyForAllAppModelForGetValue.AValueDescpAr
                              .toString()
                          .trim() +
                      ' '
                  : '';
              AValueId += aValuePropertyForAllAppModelForGetValue.AValueDescpKr
                          .toString()
                      .trim()
                      .isNotEmpty
                  ? aValuePropertyForAllAppModelForGetValue.AValueDescpKr
                              .toString()
                          .trim() +
                      ' '
                  : '';
            }

            // print(AValueId);
            bool itsMulti = false;
            if (elementSchemaDetails.SingleOrMultiOrLock == 'Multi') {
              itsMulti = true;
              if (groupedData.last.titleGroup.toString() != AProperty) {
                ItemInGroupForListViewModel itemInGroupForListViewModelHin =
                    new ItemInGroupForListViewModel(
                        index, AProperty, '', '', itsMulti, true);
                groupedData.add(itemInGroupForListViewModelHin);
              }
              ItemInGroupForListViewModel itemInGroupForListViewModel =
                  new ItemInGroupForListViewModel(
                      index, AProperty, '', AValueId, itsMulti, false);
              groupedData.add(itemInGroupForListViewModel);
            } else {
              ItemInGroupForListViewModel itemInGroupForListViewModel =
                  new ItemInGroupForListViewModel(
                      index, '', AProperty, AValueId, false, false);
              groupedData.add(itemInGroupForListViewModel);
            }
          }
        });
      });
    } catch (exp) {
      print('exp schema ${exp.toString()}');
    } finally {
      int intlist = 0;
      groupedData.forEach((element) {
        ++intlist;
        // print(element.ValueitemInGroup);
        if (element.itsHeaderGroup == false) {
          str += element.ValueitemInGroup.toString();
        }
      });
      str += coreMainModel.Title.toString().trim() +
          ' ' +
          coreMainModel.Description.toString().trim() +
          ' ' +
          getDepartmentForFullText(
              context, coreMainModel, gSpecialLocalDataProvider) +
          ' ' +
          getCategoriesForFullText(
              context, coreMainModel, gSpecialLocalDataProvider) +
          ' ';

      return str;
    }
  }

  String getDepartmentForTitle(
      BuildContext context,
      CoreMainModel coreMainModel,
      GSpecialLocalDataProvider gSpecialLocalDataProvider) {
    String str = '';
    return str =
        gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere(
                (elementDepartment) =>
                    elementDepartment.Department.toString() ==
                    coreMainModel.DepartmentId,
                orElse: () => new SettingDepartmentModel.fromMap(
                    SettingDepartmentModel.staticToJsonID()))
            .DepartmentAr
            .toString();
  }

  String getCategoriesForTitle(
      BuildContext context,
      CoreMainModel coreMainModel,
      GSpecialLocalDataProvider gSpecialLocalDataProvider) {
    String str = '';

    return str =
        gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere(
                (elementCategories) =>
                    elementCategories.Categories.toString() ==
                    coreMainModel.CategoryId.toString(),
                orElse: () => new SettingCategoriesModel.fromMap(
                    SettingCategoriesModel.staticToJsonID()))
            .CategoriesAr
            .toString();
  }

  String getDepartmentForFullText(
      BuildContext context,
      CoreMainModel coreMainModel,
      GSpecialLocalDataProvider gSpecialLocalDataProvider) {
    String str = '';
    SettingDepartmentModel settingDepartmentModel =
        gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere(
            (elementDepartment) =>
                elementDepartment.Department.toString() ==
                coreMainModel.DepartmentId,
            orElse: () => new SettingDepartmentModel.fromMap(
                SettingDepartmentModel.staticToJsonID()));
    return str = (settingDepartmentModel.DepartmentEn.toString().trim() +
            ' ' +
            settingDepartmentModel.DepartmentAr.toString().trim() +
            ' ' +
            settingDepartmentModel.DepartmentKr.toString().trim() +
            ' ')
        .toString()
        .trim();
  }

  String getCategoriesForFullText(
      BuildContext context,
      CoreMainModel coreMainModel,
      GSpecialLocalDataProvider gSpecialLocalDataProvider) {
    String str = '';
    SettingCategoriesModel settingCategoriesModel =
        gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere(
            (elementCategories) =>
                elementCategories.Categories.toString() ==
                coreMainModel.CategoryId.toString(),
            orElse: () => new SettingCategoriesModel.fromMap(
                SettingCategoriesModel.staticToJsonID()));
    return str = (settingCategoriesModel.CategoriesEn.toString().trim() +
            ' ' +
            settingCategoriesModel.CategoriesAr.toString().trim() +
            ' ' +
            settingCategoriesModel.CategoriesKr.toString().trim() +
            ' ')
        .toString()
        .trim();
  }
}
