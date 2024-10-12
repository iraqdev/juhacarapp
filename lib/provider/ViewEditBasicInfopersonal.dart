import 'package:flutter/material.dart';

class ViewEditBasicInfopersonal extends ChangeNotifier {
  int _viewEditBasicInfoPersonalFlage=0;

  int get viewEditBasicInfoPersonalFlage => _viewEditBasicInfoPersonalFlage;

  void setviewEditBasicInfoPersonalFlage(int viewEditBasicInfoPersonalFlage) {
    _viewEditBasicInfoPersonalFlage = viewEditBasicInfoPersonalFlage;
    notifyListeners();
  }

  void clearviewEditBasicInfoPersonalFlage() {
    _viewEditBasicInfoPersonalFlage = 0;
    notifyListeners();
  }
}