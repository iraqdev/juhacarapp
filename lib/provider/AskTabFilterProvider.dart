import 'package:flutter/foundation.dart';

class AskTabFilterProvider extends ChangeNotifier {
  /// 0 = All, 1 = تخصصك, 2 = اجوبتك
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  void selectIndex(int i) {
    if (i != _selectedIndex) {
      _selectedIndex = i;
      notifyListeners();
    }
  }
}
