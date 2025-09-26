//CentralGETStoresWithtypeFilter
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
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CentralGETStoresWithtypeFilter {
  int AddEditMode = 0;
  bool isNotHaveImage = false;
  var task;
  bool beginLoad = false;

  late MyUsersApp_Provider myUsersApp_Provider;
  String token = '';
  List<StoresModel> lstoresModel = [];
  void initMyClassCORE(
    context, [
    int countDoc = 0,
    int countpage = 0,
    int limit = 200,
  ]) {}

//getMyShortsData
  Future<List<StoresModel>> getStoresTable(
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
      print('lstoresModel');

      lstoresModel.clear();

      // SearchDynModel sdmReels =   addToTextExpr(
      //   nameF: StoresModel.JustReelFN(),
      //   typeF: 'string',
      //   haveRange: false,
      //   opr1: '=',
      //   valueF1: JustReelPR,
      //   opr2: '',
      //   valueF2: '',
      // );
      //
      // textExpr.removeWhere((element) => element.nameF ==  StoresModel.JustReelFN());
      // textExpr.add(sdmReels);

      if (IdStore.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: StoresModel.idFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: IdStore,
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere((element) => element.nameF == StoresModel.idFN());
        textExpr.add(sdm);
      }

      textExpr.removeWhere(
          (element) => element.nameF == StoresModel.TitleStoreFN());
      lsearchText.forEach((searchText) {
        if (searchText.isNotEmpty) {
          SearchDynModel sdm = addToTextExpr(
            nameF: StoresModel.TitleStoreFN(),
            typeF: 'string',
            haveRange: false,
            opr1: 'like', //'SIMILARITY',//
            valueF1: searchText,
            opr2: '',
            valueF2: '',
          );

          textExpr.removeWhere((element) =>
              (element.nameF == StoresModel.TitleStoreFN()) &&
              (element.valueF1 == searchText.toString()));
          textExpr.add(sdm);
        }
      });
      List<SearchDynModel>? listElementForSearch = [];
      listElementForSearch.removeWhere(
          (element) => element.nameF == StoresModel.ListAttributesFN());
      lAnyFilterModel.forEach((elementFilter) {
        print(elementFilter.TitleProperty);
        print(elementFilter.idaVAlaue);

        SearchDynModel sdm = addToTextExpr(
          nameF: StoresModel.ListAttributesFN(),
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

      //final mres = await dataBaseProvider().getStoresModelServiceFutureListDynSerch('\"Index\" DESC ', 0, limit, '', textExpr, token);
      //(sort, page, limite, searchText, searchExpr, token)h
      textExpr.addAll(otherTextExpr);
      final mres = await dataBaseProvider()
          .getStoresModelServiceFutureListDynNextPrev(
              '\"Index\" $sortDir ',
              offset,
              limit,
              '',
              textExpr,
              token,
              listElementForSearch,
              AndORSearchDyn);

      List<StoresModel>? lstoresModeltmp = mres["lu"];

      if (lstoresModeltmp!.length > 0) {
        lstoresModel = lstoresModeltmp;
        print(lstoresModel.length);
        for (int i = 0; i < lstoresModel.length; ++i) {
          lstoresModel[i].AddEditMode = 2;

          // for(int j=0;j< lstoresModel[i].L!.length;++j){
          //   lstoresModel[i].ListMedia![j].AddEditMode=2;
          // }
        }
      } else {
        lstoresModel = [];
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      lstoresModel = [];
    } finally {
      return lstoresModel;
    }
  }

  Future<StoresModel> getSingleStoresTable(
    BuildContext context,
    String CoreID,
  ) async {
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    StoresModel storesModel = StoresModel.fromMap(StoresModel.staticToJsonID());
    try {
      StoresModel? storesModeltmp = await dataBaseProvider()
          .getStoresModelServiceFutureOnceByHisID(token, CoreID);

      if (storesModeltmp != null) {
        storesModel = StoresModel.fromMap(storesModeltmp.toJsonID());
        storesModel.AddEditMode = 2;
        // for(int j=0;j< storesModel.ListMedia!.length;++j){
        //   storesModel.ListMedia![j].AddEditMode=2;
        // }
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      // lstoresModel=[];
    } finally {
      return storesModel;
    }
  }

  Future<UserApp> getSingleUserTable(
    BuildContext context,
    String UserID,
  ) async {
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    UserApp userOfJuhaProfile = UserApp.fromMap(UserApp.staticToJsonID());
    try {
      UserApp? userOfJuhaProfiletmp = await dataBaseProvider()
          .getUserAppServiceFutureOnceByHisID(token, UserID);
      if (userOfJuhaProfiletmp != null) {
        userOfJuhaProfile = UserApp.fromMap(userOfJuhaProfiletmp.toJsonID());
        userOfJuhaProfile.AddEditMode = 2;
      }

      beginLoad = false;
    } catch (exp) {
      print(exp.toString());
      beginLoad = false;
      // lstoresModel=[];
    } finally {
      return userOfJuhaProfile;
    }
  }

  /*
    UserApp? UserApptmp = await dataBaseProvider().getUserAppServiceFutureOnceByHisID( token,UserID);
      if(UserApptmp !=null){
        userOfJuhaProfile = UserApp.fromMap(UserApptmp.toJsonID());
        userOfJuhaProfile.AddEditMode=2;
        // for(int j=0;j< storesModel.ListMedia!.length;++j){
        //   storesModel.ListMedia![j].AddEditMode=2;
        // }
      }
   */
  // Future<StoresModel> updateSingleStoresTable(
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
  //     StoresModel? storesModeltmp = await dataBaseProvider().u( token,CoreID);
  //
  //
  //     if(storesModeltmp !=null){
  //       storesModel = StoresModel.fromMap(storesModeltmp.toJsonID());
  //       storesModel.AddEditMode=2;
  //       for(int j=0;j< storesModel.ListMedia!.length;++j){
  //         storesModel.ListMedia![j].AddEditMode=2;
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
  //     // lstoresModel=[];
  //   }finally{
  //     return storesModel;
  //   }
  // }

  Future<bool> deleteStoresModel(
      StoresModel storesModel, BuildContext context) async {
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();

    MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
    List<String> lImagePath = [];
    // storesModel.ListMedia!.forEach((element) {
    //   if(element.isCopy!=1){
    lImagePath.add(storesModel.StroeLogoImg!.filename.toString());
    // lImagePath.add(storesModel.!.filename.toString());

    //   }
    // });
    bool IsRemove = await mDbBasicInfoFun.deleteDocFun(
        StoresModel.staticNameCollection(),
        storesModel.id.toString(),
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
}
