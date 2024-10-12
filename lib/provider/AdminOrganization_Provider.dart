//AdminOrganization_Provider3


import 'package:flutter/material.dart';

class AdminOrganization_Provider3 extends ChangeNotifier {
  int _topButton = 0;

  int get TopButton => _topButton;


  setTopButton(int topButton) {
    this._topButton = topButton;
    notifyListeners();
  }

}