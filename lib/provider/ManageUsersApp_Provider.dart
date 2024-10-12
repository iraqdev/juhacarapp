
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/model/userapp.dart';

class ManageUsersAppAddEditBuffer_Provider extends ChangeNotifier {



  clearAllValueMediaManager(){

    this._UserApp = new UserApp.fromMapID('', UserApp.staticToJsonID());
    this._viewMainAddEdit = 0;

    notifyListeners();
  }

  // DocumentSnapshot<Object?>? _dso ;
  // DocumentSnapshot<Object?>? get DSO => _dso;
  // setDSO( DocumentSnapshot<Object?>? dso){
  //   this._dso=dso;
  //   notifyListeners();
  // }
  int _viewMainAddEdit =0;
  int get viewMainAddEdit => _viewMainAddEdit;
  UserApp _UserApp = new UserApp.fromMapID('', UserApp.staticToJsonID());
  UserApp get userApp => _UserApp;
  List<UserApp> _LUserApp = [];
  List<UserApp> get lUserApp => _LUserApp;

  setalluser( List<UserApp> luserAppMod){
    this._LUserApp=luserAppMod;
    notifyListeners();
  }


  setViewMainAddEdit(int v,UserApp userAppMod){
    this._viewMainAddEdit=v;

    this._UserApp=userAppMod;
    notifyListeners();
  }

  setUserApp(UserApp userAppMod){
    this._UserApp=userAppMod;
    notifyListeners();
  }


  // deleteUserApp(UserApp userAppMod) async{
  //
  //   this._LUserApp.remove(userAppMod);
  //   notifyListeners();
  // }
  deleteUserAppTrue(UserApp userAppMod) async{

    this._UserApp=userAppMod;
    this._UserApp.isBusyForDelete=true;
    notifyListeners();

  }
  deleteUserAppFalse(UserApp userAppMod) async{

    this._UserApp=userAppMod;
    this._UserApp.isBusyForDelete=false;
    notifyListeners();

  }
  getNodeUserApp(UserApp userAppMod,bool isBusyForDelete) async{

    this._UserApp=userAppMod;
    this._UserApp.isBusyForDelete=isBusyForDelete;
    notifyListeners();

  }
}