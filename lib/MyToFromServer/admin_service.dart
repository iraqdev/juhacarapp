import 'dart:async';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants/error_handling.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'dart:convert';
// import 'dart:io';
var uuid = Uuid();
class Admin_Services {


  //add list with id parent
  Future<Map<String,dynamic>> getAllUserDynInit(context,collection,int limite,Map<String,dynamic> sort,String token) async {

    List<UserApp> lu =[];
    int countDocs=0;
    try{
      // Map<String,dynamic>? searchExpr = {"online":{"$ne":true}}
      http.Response res = await http.post(
        Uri.parse(get_getuserdynInit),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode(
            {"collection":collection, "limit":limite,"sort":sort}
        ),
      );


      if (res.statusCode==200){

        final resObj = jsonDecode(res.body);
          countDocs =  resObj["resCountDocs"][0]["countdoc"];
        print(countDocs);
        final lju =  resObj["resDocs"];
        lju.forEach((ju){
          UserApp ua=  UserApp.fromMap(ju);
          lu.add(ua);
        });

        Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu) ;
      }
    }catch(exp){
      print(exp.toString());
    }



    return {"countDocs":countDocs,"lu":lu};
  }

  Future<Map<String,dynamic>> getAllUserDynSearch(context,collection, doc,String role,Map<String,dynamic> sort,int page ,int limite,String searchText,Map<String,dynamic>? searchExpr,String token) async {

    List<UserApp> lu =[];
    int countDocs=0;
    try{
      // Map<String,dynamic>? searchExpr = {"online":{"$ne":true}}
      http.Response res = await http.post(
        Uri.parse(get_getuserdynSearch),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode(
            {"collection":collection,"role":role,"page":page*limite,"limit":limite,"sort":sort,"searchText":searchText,
              "searchExpr":searchExpr}
        ),
      );


      if (res.statusCode==200){

        final resObj = jsonDecode(res.body);
        countDocs =  resObj["resCountDocs"] ;
        print(countDocs);
        final lju =  resObj["resDocs"];
        lju.forEach((ju){
          UserApp ua=  UserApp.fromMap(ju);
          lu.add(ua);
        });

        Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu) ;
      }
    }catch(exp){
      print(exp.toString());
    }



    return {"countDocs":countDocs,"lu":lu};
  }


  // تعديل الدالة لترجع Map وتحصل على countDoc
  Future<Map<String, dynamic>> getAllUserDyn(
      context, // Pass BuildContext if needed for Provider or error handling
      String collection,
      UserApp doc, // This 'doc' parameter seems unused here? Verify its purpose.
      String role,
      String sort,
      int page,
      int limite,
      String searchText, // If using searchExpr, is searchText still needed? Maybe pass ''?
      List<SearchDynModel>? searchExpr,
      String token) async {

    List<UserApp> lu = [];
    int countDocs = 0; // القيمة الافتراضية

    try {
      // تأكد من أن 'page' هنا هو رقم الصفحة (0, 1, 2...) وليس الـ offset المحسوب
      // الـ offset سيتم حسابه في الباك إند إذا لزم الأمر، أو أنك ترسله محسوبًا
      // الكود الأصلي كان يرسل page * limite، تأكد من اتساق هذا
      // بناءً على كود الباك إند، يبدو أنه يتوقع الـ offset (page * limite)
      int offset = page * limite;

      print('Calling getAllUserDyn: page=$page, limit=$limite, offset=$offset');

      http.Response res = await http.post(
        Uri.parse(get_getuserdyn), // نقطة النهاية التي تم تعديلها
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({
          "collection": collection,
          "role": role,
          "page": offset, // أرسل الـ offset المحسوب
          "limit": limite,
          "sort": sort,
          // "searchText": searchText, // قد لا تكون ضرورية إذا كان searchExpr يحتوي على البحث
          "searchExpr": searchExpr?.map((e) => e.toJson()).toList() // تأكد من تحويل searchExpr إلى JSON إذا لزم الأمر
        }),
      );

      print('Response Status Code: ${res.statusCode}');
      // print('Response Body: ${res.body}'); // للتحقق من الرد

      if (res.statusCode == 200) {
        final resObj = jsonDecode(res.body);

        // --- الحصول على العدد الإجمالي ---
        // تحقق من النوع قبل التحويل لـ int بأمان
        if (resObj["resCountDocs"] != null) {
          if (resObj["resCountDocs"] is int) {
            countDocs = resObj["resCountDocs"];
          } else if (resObj["resCountDocs"] is String) {
            countDocs = int.tryParse(resObj["resCountDocs"]) ?? 0;
          } else {
            countDocs = 0; // قيمة افتراضية إذا كان النوع غير متوقع
          }
        } else {
          countDocs = 0; // قيمة افتراضية إذا كان المفتاح غير موجود
        }
        print('Parsed Count Docs: $countDocs');
        // --- ---

        // --- الحصول على قائمة المستخدمين ---
        if (resObj["resDocs"] != null && resObj["resDocs"] is List) {
          final List lju = resObj["resDocs"];
          lu = lju.map((ju) => UserApp.fromMap(ju as Map<String, dynamic>)).toList();
        }
        // --- ---

        // لا تقم بتحديث الـ Provider هنا، اتركه للصفحة لتفعله
        // Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu);

      } else {
        // التعامل مع الأخطاء الأخرى (مثل 4xx, 5xx)
        print('Error from backend: ${res.statusCode} - ${res.body}');
        // يمكنك إظهار رسالة خطأ للمستخدم هنا إذا أردت
      }
    } catch (exp) {
      print('Exception in getAllUserDyn: ${exp.toString()}');
      // التعامل مع استثناءات الشبكة أو التحويل
      // يمكنك إظهار رسالة خطأ للمستخدم هنا
    }

    // إرجاع الخريطة التي تحتوي على القائمة والعدد
    return {'lu': lu, 'countDoc': countDocs};
  }
  //add list with id parent
  // Future<List<UserApp>> getAllUserDyn(context,collection, doc,String role,String sort,int page ,int limite,String searchText,List<SearchDynModel>? searchExpr,String token) async {
  //
  //   List<UserApp> lu =[];
  //   try{
  //     // Map<String,dynamic>? searchExpr = {"online":{"$ne":true}}
  //     http.Response res = await http.post(
  //       Uri.parse(get_getuserdyn),
  //       headers: {
  //         'Content-Type': 'application/json; charset=UTF-8',
  //         'x-auth-token': token,
  //       },
  //       body: jsonEncode(
  //           {"collection":collection,"role":role,"page":page*limite,"limit":limite,"sort":sort,"searchText":searchText, "searchExpr":searchExpr}
  //       ),
  //     );
  //
  //
  //     if (res.statusCode==200){
  //
  //       print('return users');
  //       // final lju =  jsonDecode(res.body['resDocs']);
  //       // lju.forEach((ju){
  //       //   UserApp ua=  UserApp.fromMap(ju);
  //       //   lu.add(ua);
  //       // });
  //       final resObj = jsonDecode(res.body);
  //      int  countDocs =  resObj["resCountDocs"] ;
  //       print(countDocs);
  //       final lju =  resObj["resDocs"];
  //       lju.forEach((ju){
  //         UserApp ua=  UserApp.fromMap(ju);
  //         lu.add(ua);
  //       });
  //       Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu) ;
  //     }
  //   }catch(exp){
  //     print(exp.toString());
  //   }
  //
  //
  //
  //   return lu;
  // }



  //add list with id parent
  Future<List<UserApp>> getAllUser(context,collection, doc,String sort,int page ,int limite,String searchTermEmailUser,String searchTermNameUser,String token) async {

    List<UserApp> lu =[];
    try{
      // String colData = jsonEncode({'collection':collection});
      http.Response res = await http.post(
        Uri.parse(get_userApp),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({"collection":collection,"role":"developer","page":page,"limit":limite,"sort":sort,"searchTermEmailUser":searchTermEmailUser,"searchTermNameUser":searchTermNameUser}),
      );


      if (res.statusCode==200){

        final lju =  jsonDecode(res.body);
        lju.forEach((ju){
          UserApp ua=  UserApp.fromMap(ju);
          lu.add(ua);
        });

        Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu) ;
      }
    }catch(exp){
      print(exp.toString());
    }



    return lu;
  }
  //add list with id parent
  Future<UserApp?> getOnceUser(context,collection, String id,String token) async {

    UserApp? userForEdit;
    try{
      // String colData = jsonEncode({'collection':collection});
      http.Response res = await http.post(
        Uri.parse(get_OnceuserApp),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({"collection":collection,"id":id}),
      );


      if (res.statusCode==200){

        // print('get once');
        // print(res.body);
        // userForEdit =UserApp.fromMap(jsonDecode(res.body[0]))  ;

        // Decode the response as a list
        List<dynamic> decodedResponse = jsonDecode(res.body);

        // Check if the list has at least one element
        if (decodedResponse.isNotEmpty) {
          // Get the first element and map it to your UserApp model
          userForEdit = UserApp.fromMap(decodedResponse[0]);
        }
      }
    }catch(exp){
      print(exp.toString());
    }



    return userForEdit;
  }


  //add list
  //add list with id parent
  Future<String> AddNewUser(String collection, doc,String token,List<Map<String,dynamic>> listimage, BuildContext context) async {
    // Product product = Product(
    //   name: name,
    //   description: description,
    //   quantity: quantity,
    //   images: imageUrls,
    //   category: category,
    //   price: price,
    // );
    // String colData = jsonEncode({'collection':collection,'doc':doc});
    String id='';
    String colData = jsonEncode({'collection':collection,'doc':doc, 'listimage':listimage});
    http.Response res = await http.post(
      Uri.parse(add_userApp),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );

    httpErrorHandle(
      response: res,
      context: context,
      onSuccess: () {
        showSnackBar(context, 'User Added Successfully!');

      },
    );
    if(res.statusCode==200){
      print(res.body);
      // final data = jsonDecode(res.body);
      // final  socketService = Provider.of<SocketService>(context, listen: false);
      // id = data['id'];
      // socketService.socket.emit('manageuser',
      //     //collection,doc,id,typeAct,typeOpj,sender
      //     {
      //       'collection': UserApp.staticNameCollection(),
      //       'doc': doc, // User Id
      //       'id':id, // Room Id
      //       'typeAct': 'Add',
      //       'typeOpj': UserApp.staticNameCollection(),
      //       'sender':token,
      //     }
      // );
      return id;
    }else{
      return '';
    }

  }

  //update list
  Future<String> UpdateUserWithOutAvatar(collection,String  id, doc,String token,BuildContext context) async {


    String colData = jsonEncode({'collection':collection,'doc':doc,'id':id});
    http.Response res = await http.post(
      Uri.parse(update_userApp),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );

    httpErrorHandle(
      response: res,
      context: context,
      onSuccess: () {
        showSnackBar(context, 'User Update Successfully!');
        // Navigator.pop(context);
      },
    );
    if(res.statusCode==200){
      final data = jsonDecode(res.body);

      // final  socketService = Provider.of<SocketService>(context, listen: false);
      // socketService.socket.emit('manageuserGCESadmin',
      //     //collection,doc,id,typeAct,typeOpj,sender
      //     {
      //       'collection': UserApp.staticNameCollection(),
      //       'doc': doc, // User Id
      //       'id': id, // Room Id
      //       'typeAct': 'update',
      //       'typeOpj': UserApp.staticNameCollection(),
      //       'sender':token,
      //     }
      // );


      return id = '';
    }else{
      return '';
    }
  }
  Future<String> UpdateUserImageB64SDBColUser(collection,String  id, doc,String token,String blop,String filename,String mime,int filesize,BuildContext context) async {

    String id='';
    String colData = jsonEncode({'collection':collection,'id':id,'doc':doc,'blop':blop,'filename':filename,'mime':mime,'filesize':filesize});
    http.Response res = await http.post(
      Uri.parse(UpdateUserImageB64SDBColUserRoute),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );
    if(res.statusCode==200){
      final data = jsonDecode(res.body);

      final  socketService = Provider.of<SocketService>(context, listen: false);
        socketService.socket.emit('manageuserGCESadmin',
            //collection,doc,id,typeAct,typeOpj,sender
            {
              'collection': UserApp.staticNameCollection(),
              'doc': doc, // User Id
              'id': id, // Room Id
              'typeAct': 'update',
              'typeOpj': UserApp.staticNameCollection(),
              'sender':token,
            }
        );
      return id = data['id'];
    }else{
      return '';
    }
    // httpErrorHandle(
    //   response: res,
    //   context: context,
    //   onSuccess: () {
    //     showSnackBar(context, 'Update image  Successfully!');
    //   },
    // );
  }

  //delete list
  Future<bool> DeleteUser( String id,String token,BuildContext context) async{

    bool itsdel=false;
    try{
      print('DeleteUser');
      print(id);
      http.Response res = await http.post(
        Uri.parse(delete_userApp),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({
          'id':id,
        }),
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          showSnackBar(context, 'User deleted Successfully!');
          // Navigator.pop(context);
        },
      );
      if(res.statusCode==200){
        itsdel=true;
        final  socketService = Provider.of<SocketService>(context, listen: false);
        socketService.socket.emit('manageuserGCESadmin',
            //collection,doc,id,typeAct,typeOpj,sender
            {
              'collection': UserApp.staticNameCollection(),
              'doc': 'userApp', // User Id
              'id': id, // Room Id
              'typeAct': 'delete',
              'typeOpj': UserApp.staticNameCollection(),
              'sender': token,
            }
        );

      }else{
        itsdel=false;
      }


    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }

  Future<bool> ResetPasswordUser( String id,String token,BuildContext context) async{

    bool itsdel=false;
    try{
      print('ResetPasswordUser');
      print(id);
      http.Response res = await http.post(
        Uri.parse(delete_userApp),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({
          'id':id,
          'newPassword':id,
          'oldPassword':id,
        }),
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          showSnackBar(context, 'User Reset Password Successfully!');
          // Navigator.pop(context);
        },
      );
      if(res.statusCode==200){
        itsdel=true;
        //most signout user here by socket

      }else{
        itsdel=false;
      }


    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }



}
