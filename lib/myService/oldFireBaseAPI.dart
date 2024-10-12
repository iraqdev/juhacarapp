//
//
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/foundation.dart';
//
// class FireBaseAPI {
//
//   static UploadTask? UploadFile( String destnation, var FileData){
//     try{
//       print('auth');
//       print(FirebaseAuth.instance.currentUser!.uid);
//         final ref = FirebaseStorage.instance.ref(destnation);
//         if(kIsWeb==true){
//           return ref.putData(FileData);
//         }
//         return ref.putFile(FileData);
//     }on FirebaseException catch(e){
//       print('not auth');
//       print(e.message);
//       return null;
//     }
//   }
// }
//
