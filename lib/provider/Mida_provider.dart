
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';


class Media_Provider  extends ChangeNotifier {

  String _url='';
  String get URL => _url;


  setURL(String url){
    _url = url;
    notifyListeners();
  }



}