// import 'dart:async';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class BasicInfoFun {
//   //DocumentReference docRef = await FirebaseFirestore.instance.collection(AppItemModel.staticNameCollection()).add(appItemModel.toJson());
//
//
//   Future<String>  AddNewDataToDBAndReturnID(collection, data) async {
//
//     DocumentReference docRef = await FirebaseFirestore.instance.collection(collection).add(data);
//     return  docRef.id;
//   }
//   Future<void> AddNewDataToDBWithID(collection, data,id) async {
//     await FirebaseFirestore.instance.collection(collection).doc(id).set(data);
//   }
//   Future<void> AddNewDataToDB(collection, data) async {
//     await FirebaseFirestore.instance.collection(collection).add(data);
//   }
//
//   Future<void> UpdateDBColDocDat(collection, document, data) async {
//     await FirebaseFirestore.instance
//         .collection(collection)
//         .doc(document)
//         .update(data);
//   }
// }
