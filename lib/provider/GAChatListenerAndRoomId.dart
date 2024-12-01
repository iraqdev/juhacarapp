//GAChatListenerAndRoomId

import 'dart:async';

import 'package:flutter/material.dart';

class GAChatListenerAndRoomId extends ChangeNotifier {


  String _roomIdChat='';
  String get roomIdChat => _roomIdChat;

  set_roomIdChat(String rid){
    _roomIdChat = rid;
    // Use addPostFrameCallback to update the state after the frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }
  int _isOpenNu = 0;
  int get isOpenNu =>_isOpenNu;


  bool _isOpen = false;
  bool get isOpen =>_isOpen;

  SetIsOpenVal(bool isopenVal,String rid){
    _isOpen = isopenVal;
    _roomIdChat = rid;
    if(isopenVal==true){
      _isOpenNu+=1;
    }else{
      _isOpenNu-=1;
      if(_isOpenNu<0){
        _isOpenNu=0;
      }
    }

    // Use addPostFrameCallback to update the state after the frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

}