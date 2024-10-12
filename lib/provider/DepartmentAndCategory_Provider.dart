//DepartmentAndCategory_Provider

import 'package:flutter/material.dart';

class DepartmentAndCategory_Provider extends ChangeNotifier {
  int _topButton = 0;

  int get TopButton => _topButton;


  setTopButton(int topButton) {
    this._topButton = topButton;
    notifyListeners();
  }

}