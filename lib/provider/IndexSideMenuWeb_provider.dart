import 'package:flutter/material.dart';

class IndexSideMenuWebProvider extends ChangeNotifier {
  int _index_Menu=1;
  
  
 

  int get index_Menu => _index_Menu;



  void setIndexMenu(int index_Menu) {
    _index_Menu = index_Menu;
    notifyListeners();
  }

  void clearIndexMenu() {
    _index_Menu = 0;
    notifyListeners();
  }


  double fixWidDra=300;
  double _widthDrawer=300; 
  double get widthDrawer => _widthDrawer;

  void setwidthDrawer(double widthDrawer,bool isFinsh) {
    _widthDrawer = widthDrawer;
    _isFinsh = isFinsh;
    notifyListeners();
  }

  void clearwidthDrawer() {
    _widthDrawer = 300;
    _isFinsh = true;
    notifyListeners();
  }


  bool _isFinsh=true;
  bool get isFinsh=> _isFinsh; 
  void setisFinsh(bool isFinsh) {
    _isFinsh = isFinsh;
    notifyListeners();
  }

  void clearisFinsh() {
    _isFinsh = true;
    notifyListeners();
  }


  int _onHover=-1;
  int get onHover=> _onHover;
  void setonHover(int onHover) {
    _onHover = onHover;
    notifyListeners();
  }

  void clearonHover() {
    _onHover = -1;
    notifyListeners();
  }
}