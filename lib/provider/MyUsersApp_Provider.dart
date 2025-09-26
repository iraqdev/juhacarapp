import 'package:juhacar/model/userapp.dart';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:cloud_functions/cloud_functions.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class MyUsersApp_Provider extends ChangeNotifier {
  bool _isAlreadyAuthenticated = false;
  bool get IsAlreadyAuthenticated => _isAlreadyAuthenticated;

  setisAlreadyAuthenticated(String token) {
    token.isNotEmpty
        ? _isAlreadyAuthenticated = true
        : _isAlreadyAuthenticated = false;

    notifyListeners();
  }

  clearAllValueMediaManager() {
    this._UserApp = new UserApp.fromMapID('', UserApp.staticToJsonID());
    this._viewMainAddEdit = 0;

    notifyListeners();
  }

  int _viewMainAddEdit = 0;
  int get viewMainAddEdit => _viewMainAddEdit;
  UserApp _UserApp = new UserApp.fromMapID('', UserApp.staticToJsonID());
  UserApp get userApp => _UserApp;

  setViewMainAddEdit(int v, UserApp userAppMod) {
    this._viewMainAddEdit = v;
    this._UserApp = userAppMod;
    notifyListeners();
  }

  setFCMtoUserApp(UserApp userAppMod, String FCMtoken) async {
    this._UserApp = userAppMod;
    this._UserApp.tokenFMC = FCMtoken;

    notifyListeners();
  }

  setUserApp(UserApp userAppMod, String token) {
    this._UserApp = userAppMod;
    this._UserApp.token = token;
    notifyListeners();
  }

  setUserAppImageStore(Map<String, dynamic> storeImgUrl) {
    this._UserApp.StoreUrlLogo = storeImgUrl;
    notifyListeners();
  }

  setUserAppImageAvatar(Map<String, dynamic> storeImgUrl) {
    this._UserApp.urlImageAvatar = storeImgUrl;
    notifyListeners();
  }

  beginEditUserApp(UserApp userAppMod, bool statusEdit) async {
    this._UserApp = userAppMod;
    this._UserApp.isBusyForDelete = statusEdit;
    notifyListeners();
  }

  deleteUserApp(UserApp userAppMod) async {
    this._UserApp = userAppMod;
    this._UserApp.isBusyForDelete = true;
    notifyListeners();

    // HttpsCallable callable = FirebaseFunctions.instance.httpsCallable(
    //     'deleteInfoUserAuth',
    //     options: HttpsCallableOptions(timeout: Duration(seconds: 20)));
    // try {
    //   final HttpsCallableResult result = await callable.call(<String,dynamic>{
    //     'uid':userAppMod.id.toString()
    //   });
    //   print(result.data);
    //
    //   // provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
    //   this._UserApp.isBusyForDelete=false;
    //   this._UserApp=new UserApp.fromMapID('', UserApp.staticToJsonID());
    // } on FirebaseFunctionsException catch (e) {
    //   print('caught firebase functions exception');
    //   print(e.code);
    //   print(e.message);
    //   print(e.details);
    // } catch (e) {
    //   print('caught generic exception');
    //   print(e);
    // }

    notifyListeners();
  }

  getNodeUserApp(UserApp userAppMod, bool isBusyForDelete) async {
    this._UserApp = userAppMod;
    this._UserApp.isBusyForDelete = isBusyForDelete;
    notifyListeners();
  }
}
