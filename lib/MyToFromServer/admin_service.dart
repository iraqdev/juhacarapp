import 'dart:async';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/firebase_schema.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class Admin_Services {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  String _collection(String name) => mapCollectionName(name);

  List<UserApp> _mapUsers(List<QueryDocumentSnapshot<Map<String, dynamic>>> docs) {
    return docs.map((d) {
      final data = d.data();
      data['id'] ??= d.id;
      return UserApp.fromMap(data);
    }).toList();
  }


  //add list with id parent
  Future<Map<String,dynamic>> getAllUserDynInit(context,collection,int limite,Map<String,dynamic> sort,String token) async {

    List<UserApp> lu =[];
    int countDocs=0;
    try{
      final col = _firestore.collection(_collection(collection));
      final all = await col.get();
      countDocs = all.docs.length;
      final docs = all.docs.take(limite).toList();
      lu = _mapUsers(docs);
      Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu) ;
    }catch(exp){
      print(exp.toString());
    }
    return {"countDocs":countDocs,"lu":lu};
  }

  Future<Map<String,dynamic>> getAllUserDynSearch(context,collection, doc,String role,Map<String,dynamic> sort,int page ,int limite,String searchText,Map<String,dynamic>? searchExpr,String token) async {

    List<UserApp> lu =[];
    int countDocs=0;
    try{
      Query<Map<String, dynamic>> q = _firestore.collection(_collection(collection));
      if (role.isNotEmpty) {
        q = q.where('role', isEqualTo: role);
      }
      final all = await q.get();
      final filtered = all.docs.where((d) {
        final text = d.data().toString().toLowerCase();
        return searchText.trim().isEmpty || text.contains(searchText.toLowerCase());
      }).toList();
      countDocs = filtered.length;
      lu = _mapUsers(filtered.skip(page * limite).take(limite).toList());
      Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu) ;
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
    int countDocs = 0;
    try {
      final result = await getAllUserDynSearch(
        context,
        collection,
        doc,
        role,
        {'sort': sort},
        page,
        limite,
        searchText,
        null,
        token,
      );
      lu = List<UserApp>.from(result['lu'] ?? []);
      countDocs = result['countDocs'] ?? 0;
    } catch (exp) {
      print('Exception in getAllUserDyn: ${exp.toString()}');
    }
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
      final all = await _firestore.collection(_collection(collection)).get();
      final filtered = all.docs.where((d) {
        final data = d.data();
        final email = (data['EmailUser'] ?? '').toString();
        final name = (data['NameUser'] ?? '').toString();
        final okEmail = searchTermEmailUser.isEmpty || email.contains(searchTermEmailUser);
        final okName = searchTermNameUser.isEmpty || name.contains(searchTermNameUser);
        return okEmail && okName;
      }).toList();
      lu = _mapUsers(filtered.skip(page).take(limite).toList());
      Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false).setalluser(lu) ;
    }catch(exp){
      print(exp.toString());
    }
    return lu;
  }
  //add list with id parent
  Future<UserApp?> getOnceUser(context,collection, String id,String token) async {

    UserApp? userForEdit;
    try{
      final doc = await _firestore.collection(_collection(collection)).doc(id).get();
      if (doc.exists) {
        final data = doc.data() ?? <String, dynamic>{};
        data['id'] ??= doc.id;
        userForEdit = UserApp.fromMap(data);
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
    try {
      final ref = _firestore.collection(_collection(collection)).doc();
      final data = Map<String, dynamic>.from(doc);
      data['id'] ??= ref.id;
      await ref.set(data, SetOptions(merge: true));
      showSnackBar(context, 'User Added Successfully!');
      return ref.id;
    } catch (_) {
      return '';
    }
  }

  //update list
  Future<String> UpdateUserWithOutAvatar(collection,String  id, doc,String token,BuildContext context) async {

    try {
      await _firestore.collection(_collection(collection)).doc(id).set(
        Map<String, dynamic>.from(doc),
        SetOptions(merge: true),
      );
      showSnackBar(context, 'User Update Successfully!');
      return id;
    } catch (_) {
      return '';
    }
  }
  Future<String> UpdateUserImageB64SDBColUser(collection,String  id, doc,String token,String blop,String filename,String mime,int filesize,BuildContext context) async {

    try {
      final bytes = base64Decode(blop);
      final storagePath = 'users/$id/avatar/$filename';
      final ref = _storage.ref().child(storagePath);
      await ref.putData(bytes, SettableMetadata(contentType: mime));
      final url = await ref.getDownloadURL();
      await _firestore.collection(_collection(collection)).doc(id).set({
        'urlImageAvatar': {
          'filename': filename,
          'mime': mime,
          'filesize': filesize,
          'url': url,
          'path': storagePath,
        }
      }, SetOptions(merge: true));
      return id;
    } catch (_) {
      return '';
    }
  }

  //delete list
  Future<bool> DeleteUser( String id,String token,BuildContext context) async{

    bool itsdel=false;
    try{
      await _firestore.collection(FirebaseSchema.users).doc(id).delete();
      showSnackBar(context, 'User deleted Successfully!');
      itsdel=true;
    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }

  Future<bool> ResetPasswordUser( String id,String token,BuildContext context) async{

    bool itsdel=false;
    try{
      await _firestore.collection(FirebaseSchema.users).doc(id).set({
        'forceResetPassword': true,
        'lastchangesession': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));
      showSnackBar(context, 'User Reset Password Successfully!');
      itsdel=true;
    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }



}
