import 'package:flutter/material.dart';

class AskCoreBtnBar_provider extends ChangeNotifier {

  int _indBtn=100;

  int get indBtn => _indBtn;

  void setIndexMenu(int indBtn) {
    _indBtn = indBtn;
    notifyListeners();
  }

  void clearIndexMenu() {
    _indBtn = 0;
    notifyListeners();
  }


}