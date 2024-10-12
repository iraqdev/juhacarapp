// import 'package:juhacar/model/userapp.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:cloud_functions/cloud_functions.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
//
// class UsersAppAddEditBuffer_Provider extends ChangeNotifier {
//   int _viewMainAddEdit =0;
//   int get viewMainAddEdit => _viewMainAddEdit;
//   UserApp _UserApp = new UserApp.fromMapID('', UserApp.staticToJsonID());
//   UserApp get userApp => _UserApp;
//
//   setViewMainAddEdit(int v,UserApp userAppMod){
//     this._viewMainAddEdit=v;
//     this._UserApp=userAppMod;
//     notifyListeners();
//   }
//
//   setUserApp(UserApp userAppMod){
//     this._UserApp=userAppMod;
//     notifyListeners();
//   }
//
//
//   // deleteFileCloudFun(UserApp userAppMod) async{
//   //
//   //   this._UserApp=userAppMod;
//   //   this._UserApp.isBusyForDelete=true;
//   //   notifyListeners();
//   //   HttpsCallable callable = FirebaseFunctions.instance.httpsCallable(
//   //       'deleteFileAuth',
//   //       options: HttpsCallableOptions(timeout: Duration(seconds: 20)));
//   //   try {
//   //     final HttpsCallableResult result = await callable.call(<String,dynamic>{
//   //       'path':"profilepersonalfiles/208359539_565918418116705_3322969911053674141_n.jpeg",
//   //       'urlImageAvatar':"https://firebasestorage.googleapis.com/v0/b/cimaline-7aca1.appspot.com/o/profilepersonalfiles%2F208359539_565918418116705_3322969911053674141_n.jpeg?alt=media&token=92f29ab5-682a-431c-84c8-b84e6f1beaf4",
//   //
//   //     });
//   //     print(result.data);
//   //
//   //     // provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
//   //     this._UserApp.isBusyForDelete=false;
//   //     this._UserApp=new UserApp.fromMapID('', UserApp.staticToJsonID());
//   //   } on FirebaseFunctionsException catch (e) {
//   //     print('caught firebase functions exception');
//   //     print(e.code);
//   //     print(e.message);
//   //     print(e.details);
//   //   } catch (e) {
//   //     print('caught generic exception');
//   //     print(e);
//   //   }
//   //
//   //   notifyListeners();
//   // }
//   deleteUserApp(UserApp userAppMod) async{
//
//     this._UserApp=userAppMod;
//     this._UserApp.isBusyForDelete=true;
//     notifyListeners();
//     // print("begin file!");
//     //
//     // try{
//     //   await FirebaseStorage.instance.refFromURL(userAppMod.urlImageAvatar.toString()).delete();
//     // }catch(exp){
//     //
//     // }
//     //
//     // print("success file!");
//     // print("begin doc!");
//     // try{
//     // await FirebaseFirestore.instance
//     //     .collection(UserApp.staticNameCollection())
//     //     .doc(userAppMod.id)
//     //     .delete();
//     // }catch(exp){
//     //
//     // }
//     // print("success! doc");
//     HttpsCallable callable = FirebaseFunctions.instance.httpsCallable(
//         'deleteInfoUserAuth',
//         options: HttpsCallableOptions(timeout: Duration(seconds: 20)));
//     try {
//       final HttpsCallableResult result = await callable.call(<String,dynamic>{
//         'uid':userAppMod.id.toString()
//       });
//       print(result.data);
//
//       // provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
//       this._UserApp.isBusyForDelete=false;
//       this._UserApp=new UserApp.fromMapID('', UserApp.staticToJsonID());
//     } on FirebaseFunctionsException catch (e) {
//       print('caught firebase functions exception');
//       print(e.code);
//       print(e.message);
//       print(e.details);
//     } catch (e) {
//       print('caught generic exception');
//       print(e);
//     }
//
//     notifyListeners();
//   }
//   getNodeUserApp(UserApp userAppMod,bool isBusyForDelete) async{
//
//     this._UserApp=userAppMod;
//     this._UserApp.isBusyForDelete=isBusyForDelete;
//     notifyListeners();
//
//   }
// }