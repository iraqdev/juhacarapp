// import 'dart:io';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'dart:async';
// import 'package:firebase_storage/firebase_storage.dart';
//
//  class  CrudMethod {
//
//
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   late User _huser;
//   late User CurrentUser; //static
//   Future<bool> isLoggedIn() async{
//     _huser = (await _auth.currentUser)!;
//     if(_huser !=null)
//     {return true;}
//     else
//         {return false;}
//   }
//
//   Future<User> getCurrentUser() async {
//     CurrentUser = (await _auth.currentUser)!;
//     return CurrentUser;
//
//   }
//
//   Future<void> signOut() async {
// //    await _googleSignIn.disconnect();
// //    await _googleSignIn.signOut();
//
//       User? user = await _auth.currentUser;
//       // game.send('offline', user.uid);
//
//     return await _auth.signOut();
//   }
//
//   Future<void> AddInfoUser(userData) async{
//
//     if(await isLoggedIn()){
// //      print('_huser.uid ${_huser.uid}');
//       FirebaseFirestore.instance.collection('usersapp').doc(_huser.uid)
//           .set(userData);
//       FirebaseFirestore.instance.collection('userstatus').doc(_huser.uid)
//           .set({
//         'conneected':DateTime.now().toLocal().toIso8601String(),
//         'online' : true
//       });
//     }else{
//       print('You need to login');
//     }
//   }
//   Future<void> UpdateInfoUser(userData) async{
//
//     if(await isLoggedIn()){
//       FirebaseFirestore.instance.collection('usersapp').doc(_huser.uid)
//           .update(userData);
//     }else{
//       print('You need to login');
//     }
//   }
//
//
//   Future<void> AddInfobasic(collection,data) async{
//
//     if(await isLoggedIn()){
//       FirebaseFirestore.instance.collection(collection).add(data);
//     }else{
//       print('You need to login');
//     }
//   }
//   Future<void> UpdateInfoBasic(data) async{
//
//     if(await isLoggedIn()){
//       FirebaseFirestore.instance.collection('usersapp').doc(_huser.uid)
//           .update(data);
//     }else{
//       print('You need to login');
//     }
//   }
//
//   // Stream<List<Book>> get books {
//   //   return _firestore.collection("books").snapshots().map((event) => event.documents
//   //       .map((DocumentSnapshot documentSnapshot) => Book(name: documentSnapshot.data["name"]))
//   //       .toList());
//   // }
// }
//
