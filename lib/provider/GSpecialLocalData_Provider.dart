//GSpecialProvider
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/ATypePropertyModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/BannerItemModel.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/model/juhacarModels/Updatelogtable.dart';
import 'package:juhacar/provider/JuhaDataProvider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'GCoreMainProvider.dart';

class GSpecialLocalDataProvider extends ChangeNotifier {

  String _searchToken="";
  String get SearchToken =>_searchToken;

  setSerchToken(String st)
  {

    this._searchToken=st;
    notifyListeners();
  }




 Future<void> getDataFuture(String role,String token, String UserId) async {

   print('begin date');
    print(DateTime.now());
   if(role=='store'){
     await getStoresModelFromIdUser(token,UserId);
   }
   if(role=='user' || role=='store') {
     await checkTableFun();
     await getLocalMessageModel();

     await getNotificationModelFromServerById(token, UserId);
     await GCoreMainProvider().getYoutReactOnCore(token, UserId);

   }
   await getLocalUpdateLogTable(token);
   await syncDataBasedOnUpdateStatus(token);
   getDetailesForMainValue();
   print('end date');
    print(DateTime.now());
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='BannerItemModel').checkForUpdate==true)
   // await getDataAllBanner(token.toString(),0,20,[]);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='ATitlePropertyForAllAppModel').checkForUpdate==true)
   // await getDataListAPropert(token,UserId);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='AValuePropertyForAllAppModel').checkForUpdate==true)
   // await getDataListAValue(token);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SubLinkModel').checkForUpdate==true)
   // await getDataListSubLink(token);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='ATypePropertyModel').checkForUpdate==true)
   // await getATypePropertyModel(token);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='MyVehicleModel').checkForUpdate==true)
   // // await getDataListMyVehicleModel(token,UserId);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingDepartmentModel').checkForUpdate==true)
   // await getDataListDepartment(token,UserId);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingActivitiesModel').checkForUpdate==true)
   // await getDataListActivities(token,UserId);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingOperationModel').checkForUpdate==true)
   // await getDataListOperations(token,UserId);
   // //getDataListSchema//getDataListCategories
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingCategoriesModel').checkForUpdate==true)
   // await getDataListCategories(token,UserId);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingSchemaModel').checkForUpdate==true)
   // await getDataListSchema(token,UserId);
   // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='BannerItemModel').checkForUpdate==true)
   // await getDetailesForMainValue();


  }

  Future<void> getDataFutureForSkip( String token ) async {


    await checkTableFun();
    await getLocalMessageModel();


    await getLocalUpdateLogTable(token);

    await syncDataBasedOnUpdateStatus(token);//UserId

    getDetailesForMainValue();
    print('end date');
    print(DateTime.now());
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='BannerItemModel').checkForUpdate==true)
    // await getDataAllBanner(token.toString(),0,20,[]);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='ATitlePropertyForAllAppModel').checkForUpdate==true)
    // await getDataListAPropert(token,UserId);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='AValuePropertyForAllAppModel').checkForUpdate==true)
    // await getDataListAValue(token);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SubLinkModel').checkForUpdate==true)
    // await getDataListSubLink(token);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='ATypePropertyModel').checkForUpdate==true)
    // await getATypePropertyModel(token);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='MyVehicleModel').checkForUpdate==true)
    // // await getDataListMyVehicleModel(token,UserId);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingDepartmentModel').checkForUpdate==true)
    // await getDataListDepartment(token,UserId);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingActivitiesModel').checkForUpdate==true)
    // await getDataListActivities(token,UserId);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingOperationModel').checkForUpdate==true)
    // await getDataListOperations(token,UserId);
    // //getDataListSchema//getDataListCategories
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingCategoriesModel').checkForUpdate==true)
    // await getDataListCategories(token,UserId);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingSchemaModel').checkForUpdate==true)
    // await getDataListSchema(token,UserId);
    // // if(_listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='BannerItemModel').checkForUpdate==true)
    // await getDetailesForMainValue();


  }
  Future<void> syncDataBasedOnUpdateStatus(String token) async {
    // Iterate through the list of tables and perform actions based on `checkForUpdate` status
    for (var action in _listLocalUpdatelogtable) {
      // if (action.checkForUpdate == true) {
        switch (action.table_name) {
          // case 'BannerItemModel':
          //   await getDataAllBanner(token, 0, 20, [],action.checkForUpdate);
          //   break;
          case 'ATitlePropertyForAllAppModel':
            if (action.checkForUpdate == true) {
              await getDataListAPropert(token,  action.checkForUpdate);
              // Encode the list to JSON

              print('init var 11');
              List<dynamic> ld =[];
              lATitlePropertyForAllAppModel.forEach((itemVar1){
                Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                ld.add(initVar1);
              });
              action.table_content = {'listContent':jsonEncode({"l1":ld})};

              await storeUpdateOnceLogDataLocally(action);
            } else {


              // final tmpv = _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='ATitlePropertyForAllAppModel').table_content!['listContent'];
              // final var1 = jsonDecode(tmpv)['l1'];
              // print('var 11');
              // // print(var1[0]);
              // print('----');
              // print(tmpv);
              // lATitlePropertyForAllAppModel=[];
              // var1.forEach((item){
              //   ATitlePropertyForAllAppModel itemConv = new ATitlePropertyForAllAppModel.fromMap(item as Map<String, dynamic>);
              //   lATitlePropertyForAllAppModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
              // });
              // lATitlePropertyForAllAppModel.sort((a, b) => a.Index!.compareTo(b.Index!));

// 1) جلب السجل الخاصّ بـ ATitlePropertyForAllAppModel
              final record = _listLocalUpdatelogtable
                  .firstWhere((t) => t.table_name == 'ATitlePropertyForAllAppModel');

// 2) جلب نصّ الـ JSON بأمان (قد يكون null أو غير موجود)
              final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز وبناء القائمة فقط إذا كان النص موجوداً وغير فارغ
              if (jsonString != null && jsonString.isNotEmpty) {
                // 3.1) فكّ الترميز إلى Map<String, dynamic>
                final decoded = jsonDecode(jsonString);

                // 3.2) الحصول على القائمة ضمن المفتاح "l1"
                final List<dynamic> items = decoded['l1'] as List<dynamic>;

                // 3.3) تحويل كل عنصر إلى نموذج ATitlePropertyForAllAppModel
                lATitlePropertyForAllAppModel = items
                    .map((item) => ATitlePropertyForAllAppModel.fromMap(item as Map<String, dynamic>))
                    .toList()
                // 3.4) ترتيب القائمة حسب الحقل Index
                  ..sort((a, b) => a.Index!.compareTo(b.Index!));

                print('✅ Loaded ${lATitlePropertyForAllAppModel.length} items for ATitlePropertyForAllAppModel');
              } else {
                // 4) في حال لم تكن هناك بيانات محفوظة أو كانت القيمة فارغة
                lATitlePropertyForAllAppModel = [];
                print('⚠️ لا توجد بيانات table_content لـ ATitlePropertyForAllAppModel أو أنها فارغة');
              }

            }
            break;
          case 'AValuePropertyForAllAppModel':

            {
              if(action.checkForUpdate == true){
                await getDataListAValue(token,action.checkForUpdate);
                print('init var 11');
                List<dynamic> ld =[];
            lAValuePropertyForAllAppModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                        ld.add(initVar1);
                   });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};
                await storeUpdateOnceLogDataLocally(action);
              }else{

                // final tmpv = _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='AValuePropertyForAllAppModel').table_content!['listContent'];
                // final var1 = jsonDecode(tmpv)['l1'];
                // // print(var1[0]);
                // lAValuePropertyForAllAppModel=[];
                // var1.forEach((item){
                //   AValuePropertyForAllAppModel itemConv = new AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>);
                //   lAValuePropertyForAllAppModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // lAValuePropertyForAllAppModel.sort((a, b) => a.Index!.compareTo(b.Index!));
// 1) جلب السجل الخاصّ بـ AValuePropertyForAllAppModel
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'AValuePropertyForAllAppModel');

// 2) جلب نصّ الـ JSON بأمان (قد يكون null أو غير موجود)
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز وبناء القائمة فقط إذا كان النص موجوداً وغير فارغ
                if (jsonString != null && jsonString.isNotEmpty) {
                  // 3.1) فكّ الترميز إلى Map<String, dynamic>
                  final decoded = jsonDecode(jsonString);

                  // 3.2) الحصول على القائمة ضمن المفتاح "l1"
                  final List<dynamic> items = decoded['l1'] as List<dynamic>;

                  // 3.3) تحويل كل عنصر إلى نموذج AValuePropertyForAllAppModel
                  lAValuePropertyForAllAppModel = items
                      .map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>))
                      .toList()
                  // 3.4) ترتيب القائمة حسب الحقل Index
                    ..sort((a, b) => a.Index!.compareTo(b.Index!));

                  print('✅ Loaded ${lAValuePropertyForAllAppModel.length} items for AValuePropertyForAllAppModel');
                } else {
                  // 4) في حال لم تكن هناك بيانات محفوظة أو كانت القيمة فارغة
                  lAValuePropertyForAllAppModel = [];
                  print('⚠️ لا توجد بيانات table_content لـ AValuePropertyForAllAppModel أو أنها فارغة');
                }

              }

            }
            break;
          case 'SubLinkModel':
            {
              if(action.checkForUpdate == true){
                await getDataListSubLink(token,action.checkForUpdate);

                print('init var 11');
                List<dynamic> ld =[];
                lSubLinkModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                  ld.add(initVar1);
                });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};

                await storeUpdateOnceLogDataLocally(action);
              }else{
                // final tmpv= _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SubLinkModel').table_content!['listContent'];
                // final var1 = jsonDecode(tmpv)['l1'];
                // print('var 12');
                // // print(var1[0]);
                //
                //  lSubLinkModel=[];
                // var1.forEach((item){
                //   SubLinkModel itemConv = new SubLinkModel.fromMap(item as Map<String, dynamic>);
                //   lSubLinkModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // lSubLinkModel.sort((a, b) => a.Index!.compareTo(b.Index!));
// 1) جلب السجل الخاصّ بـ SubLinkModel
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'SubLinkModel');

// 2) جلب نص JSON بأمان (String? قد يكون null أو غير موجود)
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز وبناء القائمة فقط إذا كان النص موجوداً وغير فارغ
                if (jsonString != null && jsonString.isNotEmpty) {
                  // 3.1) فكّ الترميز إلى Map
                  final decoded = jsonDecode(jsonString);

                  // 3.2) الحصول على القائمة ضمن المفتاح "l1"
                  final List<dynamic> items = decoded['l1'] as List<dynamic>;

                  // 3.3) تحويل كل عنصر إلى نموذج SubLinkModel
                  lSubLinkModel = items
                      .map((item) => SubLinkModel.fromMap(item as Map<String, dynamic>))
                      .toList()
                  // 3.4) ترتيب القائمة حسب الحقل Index
                    ..sort((a, b) => a.Index!.compareTo(b.Index!));

                  print('✅ Loaded ${lSubLinkModel.length} items for SubLinkModel');
                } else {
                  // 4) في حال لم تكن هناك بيانات محفوظة أو كانت القيمة فارغة
                  lSubLinkModel = [];
                  print('⚠️ لا توجد بيانات table_content لـ SubLinkModel أو أنها فارغة');
                }

              }

            }
            break;
          case 'ATypePropertyModel':
            {
              if(action.checkForUpdate == true){
                await getATypePropertyModel(token,action.checkForUpdate);

                print('init var 11');
                List<dynamic> ld =[];
                lATypePropertyModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                  ld.add(initVar1);
                });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};

                await storeUpdateOnceLogDataLocally(action);
              }else{
                // final tmpv= _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='ATypePropertyModel').table_content!['listContent'];
                //
                // final var1 = jsonDecode(tmpv)['l1'];
                // print('var 13');
                // // print(var1[0]);
                // lATypePropertyModel =[];
                // var1.forEach((item){
                //   ATypePropertyModel itemConv = new ATypePropertyModel.fromMap(item as Map<String, dynamic>);
                //   lATypePropertyModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // lATypePropertyModel.sort((a, b) => a.Index!.compareTo(b.Index!));
// 1) جلب السجل الخاصّ بـ ATypePropertyModel
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'ATypePropertyModel');

// 2) جلب نص JSON بأمان (قد يكون null أو غير موجود)
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز وبناء القائمة فقط إذا كان النص موجوداً وغير فارغ
                if (jsonString != null && jsonString.isNotEmpty) {
                  // 3.1) فكّ الترميز إلى Map
                  final decoded = jsonDecode(jsonString);
                  // 3.2) الحصول على القائمة ضمن المفتاح "l1"
                  final List<dynamic> items = decoded['l1'] as List<dynamic>;

                  // 3.3) تحويل كل عنصر إلى نموذج ATypePropertyModel
                  lATypePropertyModel = items
                      .map((item) => ATypePropertyModel.fromMap(item as Map<String, dynamic>))
                      .toList()
                  // 3.4) ترتيب القائمة حسب الحقل Index
                    ..sort((a, b) => a.Index!.compareTo(b.Index!));

                  print('✅ Loaded ${lATypePropertyModel.length} items for lATypePropertyModel');
                } else {
                  // 4) في حال لم تكن هناك بيانات محفوظة
                  lATypePropertyModel = [];
                  print('⚠️ لا توجد بيانات table_content لـ ATypePropertyModel أو أنها فارغة');
                }

              }
            }
            break;
          case 'SettingDepartmentModel':
            {
              if(action.checkForUpdate == true){
                await getDataListDepartment(token,  action.checkForUpdate);

                print('init var 11');
                List<dynamic> ld =[];
                listSettingDepartmentModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                  ld.add(initVar1);
                });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};

                await storeUpdateOnceLogDataLocally(action);
              }else{
                // final tmpv= _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingDepartmentModel').table_content!['listContent'];
                // final var1 = jsonDecode(tmpv)['l1'];
                // print('var 14');
                // // print(var1[0]);
                // listSettingDepartmentModel =[];
                // var1.forEach((item){
                //   SettingDepartmentModel itemConv = new SettingDepartmentModel.fromMap(item as Map<String, dynamic>);
                //   listSettingDepartmentModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // listSettingDepartmentModel.sort((a, b) => a.Index!.compareTo(b.Index!));
// 1) جلب السجل الخاصّ بـ SettingDepartmentModel
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'SettingDepartmentModel');

// 2) جلب نص JSON بأمان (قد يكون null أو غير موجود)
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز وبناء القائمة فقط إذا كان النص موجوداً وغير فارغ
                if (jsonString != null && jsonString.isNotEmpty) {
                  // 3.1) فكّ الترميز إلى Map
                  final decoded = jsonDecode(jsonString);

                  // 3.2) الحصول على القائمة ضمن المفتاح "l1"
                  final List<dynamic> items = decoded['l1'] as List<dynamic>;

                  // 3.3) تحويل كل عنصر إلى نموذج SettingDepartmentModel
                  listSettingDepartmentModel = items
                      .map((item) => SettingDepartmentModel.fromMap(item as Map<String, dynamic>))
                      .toList()
                  // 3.4) ترتيب القائمة حسب الحقل Index
                    ..sort((a, b) => a.Index!.compareTo(b.Index!));

                  print('✅ Loaded ${listSettingDepartmentModel.length} items for SettingDepartmentModel');
                } else {
                  // 4) في حال لم تكن هناك بيانات محفوظة
                  listSettingDepartmentModel = [];
                  print('⚠️ لا توجد بيانات table_content لـ SettingDepartmentModel أو أنها فارغة');
                }

              }
            }
            break;
          case 'SettingActivitiesModel':
            {
              if(action.checkForUpdate == true){
                await getDataListActivities(token,  action.checkForUpdate);

                print('init var 11');
                List<dynamic> ld =[];
                listSettingActivitiesModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                  ld.add(initVar1);
                });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};

                await storeUpdateOnceLogDataLocally(action);
              }else{
                // final tmpv= _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingActivitiesModel').table_content!['listContent'];
                // final var1 = jsonDecode(tmpv)['l1'];
                //
                // print('var 15');
                // // print(var1[0]);
                // listSettingActivitiesModel  =[];
                // var1.forEach((item){
                //   SettingActivitiesModel itemConv = new SettingActivitiesModel.fromMap(item as Map<String, dynamic>);
                //   listSettingActivitiesModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // listSettingActivitiesModel.sort((a, b) => a.Index!.compareTo(b.Index!));
// 1) جلب السجل
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'ATitlePropertyForAllAppModel');

// 2) جلب نص الـ JSON بأمان مع تحويله إلى String?
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فحص القيمة قبل فكّ الترميز
                if (jsonString != null && jsonString.isNotEmpty) {
                  final decoded = jsonDecode(jsonString);
                  final List<dynamic> listData = decoded['l1'] as List<dynamic>;
                  // تابع إعادة بناء قائمة ATitlePropertyForAllAppModel
                  lATitlePropertyForAllAppModel = listData
                      .map((item) => ATitlePropertyForAllAppModel.fromMap(item as Map<String, dynamic>))
                      .toList();
                  lATitlePropertyForAllAppModel.sort((a, b) => a.Index!.compareTo(b.Index!));
                } else {
                  // لا يوجد بيانات محفوظة، يمكنك التجاوز أو ملء القائمة فارغة
                  lATitlePropertyForAllAppModel = [];
                  print('⚠️ لا توجد table_content لـ ATitlePropertyForAllAppModel');
                }
              }
            }
            break;
          case 'SettingOperationModel':
            {
              if(action.checkForUpdate == true){
                await getDataListOperations(token,  action.checkForUpdate);

                print('init var 11');
                List<dynamic> ld =[];
                listSettingOperationModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                  ld.add(initVar1);
                });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};

                await storeUpdateOnceLogDataLocally(action);
              }else{
                // final tmpv= _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingOperationModel').table_content!['listContent'];
                // final var1 = jsonDecode(tmpv)['l1'];
                //
                // print('var 16');
                // // print(var1[0]);
                // listSettingOperationModel =[];
                // var1.forEach((item){
                //   SettingOperationModel itemConv = new SettingOperationModel.fromMap(item as Map<String, dynamic>);
                //   listSettingOperationModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // listSettingOperationModel.sort((a, b) => a.Index!.compareTo(b.Index!));

                // 1) جلب السجل الخاصّ بـ SettingOperationModel
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'SettingOperationModel');

// 2) جلب نصّ JSON بأمان (قد يكون null أو غير موجود)
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز وبناء القائمة فقط إذا كان النص موجوداً وغير فارغ
                if (jsonString != null && jsonString.isNotEmpty) {
                  // 3.1) فكّ الترميز إلى Map<String, dynamic>
                  final decoded = jsonDecode(jsonString);

                  // 3.2) الحصول على القائمة ضمن المفتاح "l1"
                  final List<dynamic> items = decoded['l1'] as List<dynamic>;

                  // 3.3) تحويل كل عنصر إلى نموذج SettingOperationModel
                  listSettingOperationModel = items
                      .map((item) => SettingOperationModel.fromMap(item as Map<String, dynamic>))
                      .toList()
                  // 3.4) ترتيب القائمة حسب الحقل Index
                    ..sort((a, b) => a.Index!.compareTo(b.Index!));

                  print('✅ Loaded ${listSettingOperationModel.length} items for SettingOperationModel');
                } else {
                  // 4) في حال لم تكن هناك بيانات محفوظة أو كانت القيمة فارغة
                  listSettingOperationModel = [];
                  print('⚠️ لا توجد بيانات table_content لـ SettingOperationModel أو أنها فارغة');
                }

              }
            }
            break;
          case 'SettingCategoriesModel':

            {
              if(action.checkForUpdate == true){
                await getDataListCategories(token,  action.checkForUpdate);
                print('init var 11');
                List<dynamic> ld =[];
                listSettingCategoriesModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                  ld.add(initVar1);
                });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};

                await storeUpdateOnceLogDataLocally(action);
              }else{
                // final tmpv= _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingCategoriesModel').table_content!['listContent'];
                // final var1 = jsonDecode(tmpv)['l1'];
                //
                // print('var 17');
                // // print(var1[0]);
                // listSettingCategoriesModel  =[];
                // var1.forEach((item){
                //   SettingCategoriesModel itemConv = new SettingCategoriesModel.fromMap(item as Map<String, dynamic>);
                //   listSettingCategoriesModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // listSettingCategoriesModel.sort((a, b) => a.Index!.compareTo(b.Index!));


// 1) جلب السجل من القائمة
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'SettingCategoriesModel');

// 2) جلب النص بأمان (String?) من table_content
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز فقط إذا النص غير null وغير فارغ
                if (jsonString != null && jsonString.isNotEmpty) {
                final decoded = jsonDecode(jsonString);
                final List<dynamic> items = decoded['l1'] as List<dynamic>;

                // 4) إعادة بناء القائمة وترتيبها
                listSettingCategoriesModel = items
                    .map((item) => SettingCategoriesModel.fromMap(item as Map<String, dynamic>))
                    .toList()
                ..sort((a, b) => a.Index!.compareTo(b.Index!));

                } else {
                // لا توجد بيانات محفوظة
                listSettingCategoriesModel = [];
                print('⚠️ لا توجد table_content لـ SettingCategoriesModel');
                }

              }
            }
            break;
          case 'SettingSchemaModel':

            {
              if(action.checkForUpdate == true){
                await getDataListSchema(token, action.checkForUpdate);
                action.table_content = {'listContent':listSettingSchemaModel};

                print('init var 11');
                List<dynamic> ld =[];
                listSettingSchemaModel.forEach((itemVar1){
                  Map<String,dynamic> initVar1 = itemVar1.toJsonID();
                  ld.add(initVar1);
                });
                action.table_content = {'listContent':jsonEncode({"l1":ld})};

                await storeUpdateOnceLogDataLocally(action);
              }else{
                // final tmpv= _listLocalUpdatelogtable.firstWhere((test)=>test.table_name.toString()=='SettingSchemaModel').table_content!['listContent'];
                // final var1 = jsonDecode(tmpv)['l1'];
                //
                // print('var 18');
                // // print(var1[0]);
                // listSettingSchemaModel =[];
                // var1.forEach((item){
                //   SettingSchemaModel itemConv = new SettingSchemaModel.fromMap(item as Map<String, dynamic>);
                //   listSettingSchemaModel.add(itemConv);// = var1.map((item) => AValuePropertyForAllAppModel.fromMap(item as Map<String, dynamic>)).toList();
                // });
                // listSettingSchemaModel.sort((a, b) => a.Index!.compareTo(b.Index!));
// 1) جلب السجل الخاصّ بـ SettingSchemaModel
                final record = _listLocalUpdatelogtable
                    .firstWhere((t) => t.table_name == 'SettingSchemaModel');

// 2) جلب نص JSON بأمان (قد يكون null أو غير موجود)
                final jsonString = record.table_content?['listContent'] as String?;

// 3) فكّ الترميز وبناء القائمة فقط إذا كان النص موجوداً وغير فارغ
                if (jsonString != null && jsonString.isNotEmpty) {
                  // 3.1) فكّ الترميز إلى Map
                  final decoded = jsonDecode(jsonString);

                  // 3.2) الحصول على القائمة ضمن المفتاح "l1"
                  final List<dynamic> items = decoded['l1'] as List<dynamic>;

                  // 3.3) تحويل كل عنصر إلى نموذج SettingSchemaModel
                  listSettingSchemaModel = items
                      .map((item) => SettingSchemaModel.fromMap(item as Map<String, dynamic>))
                      .toList()
                  // 3.4) ترتيب القائمة حسب الحقل Index
                    ..sort((a, b) => a.Index!.compareTo(b.Index!));

                  print('✅ Loaded ${listSettingSchemaModel.length} items for SettingSchemaModel');
                } else {
                  // 4) في حال لم تكن هناك بيانات محفوظة
                  listSettingSchemaModel = [];
                  print('⚠️ لا توجد بيانات table_content لـ SettingSchemaModel أو أنها فارغة');
                }

              }
            }
            break;

          default:
          // Handle unknown table names if needed
            print('No handler for table: ${action.table_name}');
        }
      // }
    }
  }

  // Future<Map<String,dynamic>> getAnyTableContent(String CoreId) async {
  //   final allMessages = await JuhaDataBase.instance.readAll(ConvMessageModel());
  //   return allMessages.where((message) => message.CoreId == CoreId).toList().cast<ConvMessageModel>();
  // }

  final JuhaDataProvider _juhaDataProvider = JuhaDataProvider();


  // Check and create missing tables
  Future<void> checkTableFun() async {
    // List of models to check for tables

    List<BaseModel> models = [ConversationsModel(),ConvMessageModel(), Updatelogtable(),NotificationModel()];
    await JuhaDataBase.instance.checkTable(models);
  }


  List<ConvMessageModel> _listLocalConvMessageModel = [];
  List<ConvMessageModel> get listLocalConvMessageModel => _listLocalConvMessageModel;
  Future<void> getLocalMessageModel() async {
    _listLocalConvMessageModel = await JuhaDataBase.instance.readAll(ConvMessageModel());
    //print('All messages: $_listLocalConvMessageModel');
    _listLocalConvMessageModel.forEach((action){
      //print(action);
    });
    notifyListeners();
  }
   ConvMessageModel  _OnceLocalConvMessageModel = new ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID());
   ConvMessageModel  get OnceLocalConvMessageModel => _OnceLocalConvMessageModel;
  int _updateCounter = 0;

  int get updateCounter => _updateCounter;
  Future<void> setOnceLocalMessageModel(ConvMessageModel  onceLocalConvMessageModelPar) async {
    _OnceLocalConvMessageModel = new ConvMessageModel.fromMap(onceLocalConvMessageModelPar.toJsonID());
    _updateCounter++;
    notifyListeners();
  }



  List<Updatelogtable> _listLocalUpdatelogtable = [];
  List<Updatelogtable> get listLocalUpdatelogtable => _listLocalUpdatelogtable;
  Future<void> getLocalUpdateLogTable(String token) async {
    _listLocalUpdatelogtable = await JuhaDataBase.instance.readAll(Updatelogtable());
    //print('All LocalUpdatelogtable: $_listLocalUpdatelogtable');
    if(_listLocalUpdatelogtable.length==0){
      List<Updatelogtable>? listLocalUpdatelogtabletmp = await dataBaseProvider().getUpdatelogtableServiceFutureList(token,0, 200, '', null);
      if(listLocalUpdatelogtabletmp != null && listLocalUpdatelogtabletmp.length>0){
        _listLocalUpdatelogtable = listLocalUpdatelogtabletmp.toList();
        _listLocalUpdatelogtable.forEach((action){
          action.checkForUpdate=true;
        });
        await storeUpdateLogDataLocally(_listLocalUpdatelogtable);
      }

    }else if(_listLocalUpdatelogtable.length>0){
      _listLocalUpdatelogtable.forEach((action){
        action.checkForUpdate=false;
      });
      List<Updatelogtable>? listLocalUpdatelogtabletmp = await dataBaseProvider().getUpdatelogtableServiceFutureList(token,0, 200, '', null);
      if(listLocalUpdatelogtabletmp != null && listLocalUpdatelogtabletmp.length>0){
        await compareAndSync(listLocalUpdatelogtabletmp.toList());
        //print('how most update');
        _listLocalUpdatelogtable.forEach((action){
          print('${action.table_name} - ${action.checkForUpdate}');
        });
      }
    }


  }
  Future<void> compareAndSync(List<Updatelogtable> serverData) async {
    for (var serverRecord in serverData) {
      // Check if the record exists locally
      var localRecord = _listLocalUpdatelogtable.firstWhere(
            (local) => local.id == serverRecord.id,
        orElse: () => Updatelogtable(), // Empty record if not found
      );

      if (localRecord.id == null) {
        // Record doesn't exist locally, insert it
        //print('Inserting new record: ${serverRecord.id}');
        await JuhaDataBase.instance.create(serverRecord);
        localRecord.checkForUpdate=true;
        _listLocalUpdatelogtable.add(localRecord);
      } else {
        // Record exists, compare fields to see if an update is needed
        if (shouldUpdateRecord(localRecord, serverRecord)) {
          //print('Updating record: ${serverRecord.id}');
          localRecord.checkForUpdate=true;
          serverRecord.checkForUpdate=true;
          await JuhaDataBase.instance.update(serverRecord);
        }
      }
    }

    // Step 4: Optionally, you can handle deletions by checking for records in the local database that no longer exist on the server
    await handleDeletions(serverData);
  }

  bool shouldUpdateRecord(Updatelogtable local, Updatelogtable server) {
    // Compare important fields
    if (local.last_updated != server.last_updated) {
      return true; // Needs an update
    }
    return false;
  }
  Future<void> handleDeletions(List<Updatelogtable> serverData) async {
    List<String> serverIds = serverData.map((e) => e.id!).toList();

    List<Updatelogtable> listForDelete=[];
    // Find records in local database that are not in the server's list
    for (var localRecord in _listLocalUpdatelogtable) {
      if (!serverIds.contains(localRecord.id)) {
        //print('Deleting stale record: ${localRecord.id}');
        listForDelete.add(localRecord);
        localRecord.checkForUpdate=false;
        await JuhaDataBase.instance.delete(localRecord.id!, localRecord);
      }
    }
    for (var localRecord in listForDelete) {
      _listLocalUpdatelogtable.remove(localRecord);
    }
  }
  Future<void> storeUpdateLogDataLocally(List<Updatelogtable> logTableList) async {
    //print('store to local');
    for (var log in logTableList) {
      //print(log.table_name.toString());
      // Assuming that you're using an upsert (insert or update) approach
      var existingLog = await JuhaDataBase.instance.read(log.id!, log); // Check if it exists in SQLite
      if (existingLog == null) {
        await JuhaDataBase.instance.create(log); // If not, insert the record
      } else {
        await JuhaDataBase.instance.update(log); // Otherwise, update the record
      }
    }
  }
  Future<void> storeUpdateOnceLogDataLocally(Updatelogtable log) async {

        print('storeUpdateOnceLogDataLocally');
      var existingLog = await JuhaDataBase.instance.read(log.id!, log); // Check if it exists in SQLite
      if (existingLog == null) {
        await JuhaDataBase.instance.create(log); // If not, insert the record
      } else {
        await JuhaDataBase.instance.update(log); // Otherwise, update the record
      }

  }


  Future<void> insertLocalMessageModel(ConvMessageModel message) async {
    await _juhaDataProvider.createConvMessageModel( message);
    await getLocalMessageModel(); // Refresh the list after insertion
  }

  Future<void> updateLocalMessageModel(ConvMessageModel message) async {
    await _juhaDataProvider.updateConvMessageModel(  message);
    await getLocalMessageModel(); // Refresh the list after update
  }

  Future<void> deleteLocalMessageModel(String id) async {
    await _juhaDataProvider.deleteConvMessageModel(  id);
    await getLocalMessageModel(); // Refresh the list after deletion
  }

  Future<ConvMessageModel?> getMessageById(String id) async {
    return await _juhaDataProvider.readConvMessageModel( id??'');
  }

  Future<List<ConvMessageModel>> getMessagesByIdCore(String CoreId) async {
    final allMessages = await JuhaDataBase.instance.readAll(ConvMessageModel());
    return allMessages.where((message) => message.CoreId == CoreId).toList().cast<ConvMessageModel>();
  }

  Future<List<ConvMessageModel>> getMessagesByIdConversation(String idConversation) async {
    final allMessages = await JuhaDataBase.instance.readAll(ConvMessageModel());
    return allMessages.where((message) => message.Id_Conversation == idConversation).toList().cast<ConvMessageModel>();
  }


  Future<void> replaceMessageIfCoreAndConversationMatch(ConvMessageModel newMessage) async {
    int countDel = await _juhaDataProvider.deleteByCoreIdFN_And_Id_ConversationFN(newMessage.CoreId.toString(),newMessage.Id_Conversation.toString());
    await insertLocalMessageModel(newMessage);
  }

  //new work in 30 11 2024 get noti from server to local then delete it
  List<NotificationModel> _listNotificationModelFromServer = [];
  List<NotificationModel> get ListNotificationModelFromServer => _listNotificationModelFromServer;

  Future<void>  getNotificationModelFromServerById(String token,String UserID) async {

    print('getNotificationModelFromServerById');
    _listNotificationModelFromServer = [];
    List<SearchDynModel> textExpr =  [];

    try {

      SearchDynModel sdm =   addToTextExpr(
        nameF:   NotificationModel.receiver_idFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: UserID,
        opr2: '',
        valueF2: '',
      );

      // textExpr!.removeWhere((element) => element.nameF.toString().trim() == MyVehicleModel.UserIdFN().toString().trim());
      // textExpr!.add(sdm);
      textExpr = [sdm];

      final mres = await dataBaseProvider()
          .getNotificationModelServiceFutureListDynSerch(
          '\"created_at\" ASC ',
          0,
          200,
          '',
          textExpr,
          token
//          myUsersApp_Provider.userApp.token.toString()
      );
      List<NotificationModel>? lNotificationModeltmp = mres["lu"];

      if (lNotificationModeltmp != null) {
        print('lNotificationModeltmp length');
        print(lNotificationModeltmp.length);
        lNotificationModeltmp.sort((a, b) {
          // Check if both `created_at` values are non-null, and compare them
          if (a.created_at != null && b.created_at != null) {
            return b.created_at!.compareTo(a.created_at!); // Sort in descending order (latest first)
          }
          return 0; // If any of the values are null, treat them as equal
        });
        int idNoti=100000;
        SharedPreferences prefs = await SharedPreferences.getInstance();
        int? valueIn = prefs.getInt('idNoti'); // Retrieve the int value
         if(valueIn!=null){
           idNoti=valueIn;
         }
        lNotificationModeltmp.forEach((element) {
          element.AddEditMode = 3;
          idNoti++ ;
          // Populate additional fields for the notification
          element.Index = idNoti;
          element.id = idNoti.toInt().toString();
          element.status = 'new';

          element.seen_at = element.created_at!.toLocal();
          element.expire_at =element.created_at!.toLocal().add(const Duration(hours: 1));

          element.created_at = element.created_at!.toLocal();

          _listNotificationModelFromServer.add(element);
        });
        await prefs.setInt('idNoti', idNoti);
        _listNotificationModelFromServer.sort((a, b) {
          // Check if both `created_at` values are non-null, and compare them
          if (a.created_at != null && b.created_at != null) {
            return b.created_at!.compareTo(a.created_at!); // Sort in descending order (latest first)
          }
          return 0; // If any of the values are null, treat them as equal
        });
        // then add to  local
        _listNotificationModelFromServer.forEach((elementTosaveToLight) async {
          final db = await JuhaDataBase.instance.database;
          await db.insert(NotificationModel().nameCollection(), elementTosaveToLight.toLightJsonID());
        });

      } else {
        _listNotificationModelFromServer=[];


      }




      // then read From  local
      _listLocalNotificationModel=[];
      _listLocalNotificationModel = await JuhaDataBase.instance.readAll(NotificationModel());
      _listLocalNotificationModel.sort((a, b) {
        // Check if both `created_at` values are non-null, and compare them
        if (a.created_at != null && b.created_at != null) {
          return b.created_at!.compareTo(a.created_at!); // Sort in descending order (latest first)
        }
        return 0; // If any of the values are null, treat them as equal
      });



      //remove noti from server
      MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();
      List<String> listimage = [];
      await basicInfoFun.deleteConditionFun(NotificationModel.staticNameCollection(), UserID.toString(), token, listimage,textExpr, 0, 200, '\"created_at\" ASC ');


    } catch (exp) {
      _listNotificationModelFromServer = [];

      // setState(() {});
    }finally{

      print('All Notifications: ${_listLocalNotificationModel.length}');
      notifyListeners();
    }
  }



  List<NotificationModel> _listLocalNotificationModel = [];
  List<NotificationModel> get listLocalNotificationModel => _listLocalNotificationModel;

  Future<void> getLocalNotificationModel() async {
    _listLocalNotificationModel=[];
    _listLocalNotificationModel = await JuhaDataBase.instance.readAll(NotificationModel());
    _listLocalNotificationModel.sort((a, b) {
      // Check if both `created_at` values are non-null, and compare them
      if (a.created_at != null && b.created_at != null) {
        return b.created_at!.compareTo(a.created_at!); // Sort in descending order (latest first)
      }
      return 0; // If any of the values are null, treat them as equal
    });
    print('All Notifications: ${_listLocalNotificationModel.length}');
   notifyListeners();

  }
  Future<void> deleteAllLocalNotificationModel() async {
    //deleteAll
    await JuhaDataBase.instance.deleteAll(NotificationModel());
    getLocalNotificationModel();

  }

  //class GSpecialLocalDataProvider extends ChangeNotifier {
  Future<void> insertLocalNotificationModel(NotificationModel Notification) async {
    await _juhaDataProvider.createNotificationModel( Notification);
    await getLocalNotificationModel(); // Refresh the list after insertion
  }
  Future<void> updateLocalNotificationModelSetSeen(String id) async {
    NotificationModel?  notificationModel =  await _juhaDataProvider.readNotificationModel( id??'');
    if(notificationModel!=null){
      notificationModel.status='seen';
      notificationModel.seen_at=DateTime.now().toUtc();

      await _juhaDataProvider.updateNotificationModel(  notificationModel);
      await getLocalNotificationModel(); // Refresh the list after update
    }

  }

  Future<void> updateLocalNotificationModel(NotificationModel Notification) async {
    await _juhaDataProvider.updateNotificationModel(  Notification);
    await getLocalNotificationModel(); // Refresh the list after update
  }

  Future<void> deleteLocalNotificationModel(String id) async {
    await _juhaDataProvider.deleteNotificationModel(  id);
    await getLocalNotificationModel(); // Refresh the list after deletion
  }

  Future<NotificationModel?> getNotificationById(String id) async {
    return await _juhaDataProvider.readNotificationModel( id??'');
  }
  
  
  

  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];
  List<ATitlePropertyForAllAppModel> get LATitlePropertyForAllAppModel => this.lATitlePropertyForAllAppModel;

  Future<void> getDataListAPropert(String token,  bool mostUpdate)async {


    try {

      // if(mostUpdate==true){
        List<ATitlePropertyForAllAppModel>? lATitlePropertyForAllAppModeltmp =
        await dataBaseProvider()
            .getATitlePropertyForAllAppModelServiceFutureList(
            token,//myUsersApp_Provider.userApp.
            0,
            200,
            '',
            null);

        if (lATitlePropertyForAllAppModeltmp != null) {
          lATitlePropertyForAllAppModel = lATitlePropertyForAllAppModeltmp;
          //print(lATitlePropertyForAllAppModel.length);
          lATitlePropertyForAllAppModel
              .sort((a, b) => a.Index!.compareTo(b.Index!));
          // print('test lATitlePropertyForAllAppModel');
          // print(lATitlePropertyForAllAppModel[0].toJson());
          notifyListeners();
          // buildlistDropDownMenuItemATitlePropertyForAllAppModel();
        } else {
          lATitlePropertyForAllAppModel = [];
          notifyListeners();
          // buildlistDropDownMenuItemATitlePropertyForAllAppModel();
        }






    } catch (exp) {

      lATitlePropertyForAllAppModel = []; 
      notifyListeners();
      // setState(() {});
    }
  }

  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];
  List<AValuePropertyForAllAppModel> get LAValuePropertyForAllAppModel => this.lAValuePropertyForAllAppModel;
 Future<void>  getDataListAValue(String token,bool mostUpdate) async {
    //print(' getDataListAValue()');

    try {
     // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

      // SearchDynModel sdm =   addToTextExpr(
      //   nameF:   'parentPropertyID',
      //   typeF: 'string',
      //   haveRange: false,
      //   opr1: '=',
      //   valueF1: ParentMainATitlePropertyForAllAppModel.id,
      //   opr2: '',
      //   valueF2: '',
      // );
      // setState(() {
      //   textExpr!.removeWhere((element) => element.nameF == 'parentPropertyID');
      //   textExpr!.add(sdm);
      // });

      final mres = await dataBaseProvider().getAValuePropertyForAllAppModelServiceFutureListDynSerch(
          '\"Index\" ASC ',
          0,
          2000,
          '',
          null,
          token
//          myUsersApp_Provider.userApp.token.toString()
      );
      List<AValuePropertyForAllAppModel>? lAValuePropertyForAllAppModeltmp =
      mres["lu"];

      //lAValuePropertyForAllAppModel = (await dataBaseProvider().getAValuePropertyForAllAppModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<AValuePropertyForAllAppModel>();
      if (lAValuePropertyForAllAppModeltmp != null) {
        //print(lAValuePropertyForAllAppModel.length);
        lAValuePropertyForAllAppModeltmp
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        lAValuePropertyForAllAppModeltmp.forEach((element) {
          element.AddEditMode = 3;
        });
        lAValuePropertyForAllAppModel = lAValuePropertyForAllAppModeltmp;
        lAValuePropertyForAllAppModel.sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
      } else {
        lAValuePropertyForAllAppModel = [];
        notifyListeners();
      }


      //print('end getDataListAValue()');


    } catch (exp) {

      lAValuePropertyForAllAppModel = []; 
      notifyListeners();
      // setState(() {});
    }
  }
  
//

  List<SubLinkModel> lSubLinkModel = [];
  List<SubLinkModel> get LSubLinkModel => this.lSubLinkModel;
  Future<void>  getDataListSubLink(String token,bool mostUpdate) async {
    //print(' getDataListAValue()');

    try {
      // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

      // SearchDynModel sdm =   addToTextExpr(
      //   nameF:   'parentPropertyID',
      //   typeF: 'string',
      //   haveRange: false,
      //   opr1: '=',
      //   valueF1: ParentMainATitlePropertyForAllAppModel.id,
      //   opr2: '',
      //   valueF2: '',
      // );
      // setState(() {
      //   textExpr!.removeWhere((element) => element.nameF == 'parentPropertyID');
      //   textExpr!.add(sdm);
      // });

      final mres = await dataBaseProvider()
          .getSubLinkModelServiceFutureListDynSerch(
          '\"Index\" ASC ',
          0,
          2000,
          '',
          null,
          token
//          myUsersApp_Provider.userApp.token.toString()
      );
      List<SubLinkModel>? lSubLinkModeltmp =
      mres["lu"];

      //lSubLinkModel = (await dataBaseProvider().getSubLinkModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SubLinkModel>();
      if (lSubLinkModeltmp != null) {
        //print(lSubLinkModel.length);
        lSubLinkModeltmp
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        lSubLinkModeltmp.forEach((element) {
          element.AddEditMode = 3;
        });
        lSubLinkModel = lSubLinkModeltmp;
        lSubLinkModel.sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
      } else {
        lSubLinkModel = [];
        notifyListeners();
      }


      //print('end getDataListAValue()');


    } catch (exp) {

      lSubLinkModel = [];
      notifyListeners();
      // setState(() {});
    }
  }



  
  List<ATypePropertyModel> lATypePropertyModel =[];
  List<ATypePropertyModel> get LATypePropertyModel => this.lATypePropertyModel;
  Future<void>  getATypePropertyModel(String token,bool mostUpdate) async {
    //print(' getATypePropertyModel()');

    try {
  

      final mres = await dataBaseProvider()
          .getATypePropertyModelServiceFutureListDynSerch(
          '\"Index\" ASC ',
          0,
          2000,
          '',
          null,
          token
//          myUsersApp_Provider.userApp.token.toString()
      );
      List<ATypePropertyModel>? lATypePropertyModeltmp =
      mres["lu"];

      //lATypePropertyModel = (await dataBaseProvider().getATypePropertyModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<ATypePropertyModel>();
      if (lATypePropertyModeltmp != null) {
        //print(lATypePropertyModel.length);
        lATypePropertyModeltmp
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        lATypePropertyModeltmp.forEach((element) {
          element.AddEditMode = 3;
        });
        lATypePropertyModel = lATypePropertyModeltmp;
        lATypePropertyModel.sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
      } else {
        lATypePropertyModel = [];
        notifyListeners();
      }

      //print('end getATypePropertyModel()');


    } catch (exp) {
      lATypePropertyModel = [];
      notifyListeners();
      // setState(() {});
    }
  }

//   List<MyVehicleModel> lMyVehicleModel = [];
//   List<MyVehicleModel> get LMyVehicleModel => this.lMyVehicleModel;
//
//   Future<void>  getDataListMyVehicleModel(String token,String UserID) async {
//     //print(' getDataListMyVehicleModel()');
//
//     List<SearchDynModel> textExpr =  [];
//
//
//     try {
//
//       SearchDynModel sdm =   addToTextExpr(
//         nameF:   MyVehicleModel.UserIdFN(),
//         typeF: 'string',
//         haveRange: false,
//         opr1: '=',
//         valueF1: UserID,
//         opr2: '',
//         valueF2: '',
//       );
//
//       textExpr.removeWhere((element) => element.nameF.toString().trim() == MyVehicleModel.UserIdFN().toString().trim());
//       textExpr.add(sdm);
//
//
//       final mres = await dataBaseProvider()
//           .getMyVehicleModelServiceFutureListDynSerch(
//           '\"Index\" ASC ',
//           0,
//           4,
//           '',
//           textExpr,
//           token
// //          myUsersApp_Provider.userApp.token.toString()
//       );
//       List<MyVehicleModel>? lMyVehicleModeltmp =
//       mres["lu"];
//
//       //lMyVehicleModel = (await dataBaseProvider().getMyVehicleModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<MyVehicleModel>();
//       if (lMyVehicleModeltmp != null) {
//         //print(lMyVehicleModel.length);
//         lMyVehicleModeltmp
//             .sort((a, b) => a.Index!.compareTo(b.Index!));
//         lMyVehicleModeltmp.forEach((element) {
//           element.AddEditMode = 3;
//         });
//         lMyVehicleModel = lMyVehicleModeltmp;
//         lMyVehicleModel.sort((a, b) => a.Index!.compareTo(b.Index!));
//         notifyListeners();
//       } else {
//         lMyVehicleModel = [];
//         notifyListeners();
//       }
//
//
//
//     } catch (exp) {
//       lMyVehicleModel = [];
//       notifyListeners();
//       // setState(() {});
//     }
//   }



  List<SettingDepartmentModel> listSettingDepartmentModel =[] ;
  List<SettingDepartmentModel> get ListSettingDepartmentModel =>this.listSettingDepartmentModel  ;
  Future<void> getDataListDepartment(String token,  bool mostUpdate)async {
    //print(' getDataListDepartment()');

    try {

      List<SettingDepartmentModel>? listSettingDepartmentModeltmp =
      await dataBaseProvider()
          .getSettingDepartmentModelServiceFutureList(
          token,//myUsersApp_Provider.userApp.
          0,
          200,
          '',
          null);

      if (listSettingDepartmentModeltmp != null) {
        listSettingDepartmentModel = listSettingDepartmentModeltmp;
        //print(listSettingDepartmentModel.length);
        listSettingDepartmentModel
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
        // buildlistDropDownMenuItemSettingDepartmentModel();
      } else {
        listSettingDepartmentModel = [];
        notifyListeners();
        // buildlistDropDownMenuItemSettingDepartmentModel();
      }


    } catch (exp) {
      listSettingDepartmentModel = [];
      notifyListeners();
      // setState(() {});
    }
  }

  List<SettingActivitiesModel> listSettingActivitiesModel =[] ;
  List<SettingActivitiesModel> get ListSettingActivitiesModel => this.listSettingActivitiesModel;
  Future<void> getDataListActivities(String token,  bool mostUpdate)async {
    //print(' getDataListActivities()');

    try {

      List<SettingActivitiesModel>? lSettingActivitiesModeltmp =
      await dataBaseProvider()
          .getSettingActivitiesModelServiceFutureList(
          token,//myUsersApp_Provider.userApp.
          0,
          200,
          '',
          null);

      if (lSettingActivitiesModeltmp != null) {
        listSettingActivitiesModel = lSettingActivitiesModeltmp;
        //print(listSettingActivitiesModel.length);
        listSettingActivitiesModel
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
        // buildlistDropDownMenuItemSettingActivitiesModel();
      } else {
        listSettingActivitiesModel = [];
        notifyListeners();
        // buildlistDropDownMenuItemSettingActivitiesModel();
      }



      // setState(() {});
    } catch (exp) {

      listSettingActivitiesModel = [];
      
      notifyListeners();
      // setState(() {});
    }
  }


  List<SettingOperationModel> listSettingOperationModel =[] ;
  List<SettingOperationModel> get ListSettingOperationModel => this.listSettingOperationModel;
  Future<void> getDataListOperations(String token,  bool mostUpdate)async {
    //print(' getDataListActivities()');

    try {

      List<SettingOperationModel>? lSettingOperationModeltmp =
      await dataBaseProvider()
          .getSettingOperationModelServiceFutureList(
          token,//myUsersApp_Provider.userApp.
          0,
          200,
          '',
          null);

      if (lSettingOperationModeltmp != null) {
        listSettingOperationModel = lSettingOperationModeltmp;
        //print(listSettingOperationModel.length);
        listSettingOperationModel
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
        // buildlistDropDownMenuItemSettingOperationModel();
      } else {
        listSettingOperationModel = [];
        notifyListeners();
        // buildlistDropDownMenuItemSettingOperationModel();
      }



      // setState(() {});
    } catch (exp) {

      listSettingOperationModel = [];

      notifyListeners();
      // setState(() {});
    }
  }


  //SettingCategoriesModel

  List<SettingCategoriesModel> listSettingCategoriesModel =[] ;
  List<SettingCategoriesModel> get ListSettingCategoriesModel => this.listSettingCategoriesModel;
  Future<void> getDataListCategories(String token,  bool mostUpdate)async {
    //print(' getDataListActivities()');

    try {

      List<SettingCategoriesModel>? lSettingCategoriesModeltmp =
      await dataBaseProvider()
          .getSettingCategoriesModelServiceFutureList(
          token,//myUsersApp_Provider.userApp.
          0,
          200,
          '',
          null);

      if (lSettingCategoriesModeltmp != null) {
        listSettingCategoriesModel = lSettingCategoriesModeltmp;
        //print(listSettingCategoriesModel.length);
        listSettingCategoriesModel
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
        // buildlistDropDownMenuItemSettingCategoriesModel();
      } else {
        listSettingCategoriesModel = [];
        notifyListeners();
        // buildlistDropDownMenuItemSettingCategoriesModel();
      }



      // setState(() {});
    } catch (exp) {

      listSettingCategoriesModel = [];

      notifyListeners();
      // setState(() {});
    }
  }

  
  
  //SettingSchemaModel


  List<SettingSchemaModel> listSettingSchemaModel =[] ;
  List<SettingSchemaModel> get ListSettingSchemaModel => this.listSettingSchemaModel;
  Future<void> getDataListSchema(String token,bool mostUpdate)async {
    //print(' getDataListActivities()');

    try {

      List<SettingSchemaModel>? lSettingSchemaModeltmp =
      await dataBaseProvider()
          .getSettingSchemaModelServiceFutureList(
          token,//myUsersApp_Provider.userApp.
          0,
          200,
          '',
          null);

      if (lSettingSchemaModeltmp != null) {
        listSettingSchemaModel = lSettingSchemaModeltmp;
        //print(listSettingSchemaModel.length);
        listSettingSchemaModel
            .sort((a, b) => a.Index!.compareTo(b.Index!));
        notifyListeners();
        // buildlistDropDownMenuItemSettingSchemaModel();
      } else {
        listSettingSchemaModel = [];
        notifyListeners();
        // buildlistDropDownMenuItemSettingSchemaModel();
      }



      // setState(() {});
    } catch (exp) {

      listSettingSchemaModel = [];

      notifyListeners();
      // setState(() {});
    }
  }


  
  Map<String,List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =  {};
  Map<String,List<AValuePropertyForAllAppModel>> get MapListAValuePropertyForAll => mapListAValuePropertyForAll;
  getDetailesForMainValue() {
    mapListAValuePropertyForAll = {};
    lATitlePropertyForAllAppModel.forEach((elementAP) {
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModeltmp  = [];
      lAValuePropertyForAllAppModeltmp  = lAValuePropertyForAllAppModel.where((elementAV) => elementAV.parentPropertyID.toString().trim() == elementAP.id.toString().trim()).toList();
      mapListAValuePropertyForAll[elementAP.ATitlePropertyDeclareName.toString().trim()] =  lAValuePropertyForAllAppModeltmp;
    });
    notifyListeners();

  }

  List<BannerItemModel> listBannerItemModel =[] ;
  List<BannerItemModel> get ListBannerItemModel => this.listBannerItemModel;
  Future<void> getDataAllBanner(String token,int page , int limit,List<SearchDynModel>? textExpr,bool mostUpdate) async {
    try{
      List<BannerItemModel> lt = [];
      final mres = await dataBaseProvider().getBannerItemModelServiceFutureListDynNextPrev('\"Index\" DESC ',page, limit, '', textExpr, token,[]);

      List<BannerItemModel>? lbannerItemModeltmp =   mres["lu"];
      if (lbannerItemModeltmp!.length>0) {
        lt = lbannerItemModeltmp;

        lt.forEach((element) {
          element.AddEditMode = 2;

        });
        listBannerItemModel =  lt;
      } else {
        listBannerItemModel =  lt;
      }

    }catch(exp){ listBannerItemModel =  [];} finally{  notifyListeners();}

  }



  StoresModel _storesModel = new StoresModel.fromMap(StoresModel.staticToJsonID());
  StoresModel get storesModel => _storesModel;
  Future<void>  getStoresModelFromIdUser(String token,String UserID) async {



    List<SearchDynModel> textExpr =  [];

    try {

      SearchDynModel sdm =   addToTextExpr(
        nameF:   StoresModel.UserIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: UserID,
        opr2: '',
        valueF2: '',
      );

      // textExpr!.removeWhere((element) => element.nameF.toString().trim() == MyVehicleModel.UserIdFN().toString().trim());
      // textExpr!.add(sdm);
      textExpr = [sdm];

      final mres = await dataBaseProvider()
          .getStoresModelServiceFutureListDynSerch(
          '\"Index\" ASC ',
          0,
          1,
          '',
          textExpr,
          token
//          myUsersApp_Provider.userApp.token.toString()
      );
      List<StoresModel>? lStoresModeltmp = mres["lu"];

      if (lStoresModeltmp != null) {
        //print('get StoresModel');
        lStoresModeltmp.sort((a, b) => a.Index!.compareTo(b.Index!));
        lStoresModeltmp.forEach((element) {element.AddEditMode = 3;});
        _storesModel = new StoresModel.fromMap(lStoresModeltmp[0].toJsonID());
        //print(_storesModel.TitleStore);
        //print(_storesModel.ListDepartmentActive);
        notifyListeners();
      } else {
        _storesModel = new StoresModel.fromMap(StoresModel.staticToJsonID());

        notifyListeners();
      }



    } catch (exp) {
      // lMyVehicleModel = [];
      notifyListeners();
      // setState(() {});
    }
  }

  void setStoreModelToLocal(StoresModel storesModeltmp){
    this._storesModel = storesModeltmp;
    notifyListeners();
  }




}