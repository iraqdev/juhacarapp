import 'package:flutter/material.dart';

class ViewEditAvatarProvider extends ChangeNotifier {
  bool _vieweditFlage=false;

  bool get vieweditFlage => _vieweditFlage;

  void setVieweditFlage(bool vieweditFlage) {
    _vieweditFlage = vieweditFlage;
    notifyListeners();
  }

  void clearVieweditFlage() {
    _vieweditFlage = false;
    notifyListeners();
  }
}