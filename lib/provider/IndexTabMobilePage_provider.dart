import 'package:flutter/material.dart';

class IndexTabMobilePageprovider extends ChangeNotifier {
  int _index_page=2;

  int get index_page => _index_page;

  void setIndexPage(int index_page) {
    _index_page = index_page;
    notifyListeners();
  }

  void clearIndexPage() {
    _index_page = 2;
    notifyListeners();
  }
}
