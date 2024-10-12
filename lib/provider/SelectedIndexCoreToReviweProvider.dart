

import 'package:flutter/widgets.dart';

class SelectedIndexCoreToReviweProvider extends ChangeNotifier {
  int _lengthList =0;
  int get lengthList => _lengthList;

  int _selectedIndexPV = 0; // Initial selected index
  int get selectedIndexPV => _selectedIndexPV;

  void setSelectedIndexPV(int index,int lengthListPar) {
    print('setSelectedIndexPV $index');
    print('lengthListPar $lengthListPar');
    _lengthList = lengthListPar;
    if(_lengthList>0){
      _selectedIndexPV = index<0 ? 0:index>(_lengthList-1)?(_lengthList-1):index;
        if(lengthListPar==1){
          _selectedIndexRS=0;
        }
    }else{
      _selectedIndexPV=0;
      _selectedIndexRS=0;
      _lengthList =0;
    }
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    // Use addPostFrameCallback to delay notifyListeners
    Future.delayed(Duration.zero, () {
      notifyListeners();
    });
    // });
  }
  void setSelectedIndexPVWitToMain(int index,int lengthListPar) {
    print('after setSelectedIndexPV $index');
    print('after setSelectedIndexPV $index');
    _lengthList = lengthListPar;
    if(_lengthList>0){
      _selectedIndexPV = index<0 ? 0:index>(_lengthList-1)?(_lengthList-1):index;
      _selectedIndexRS =  _selectedIndexPV;
    }else{
      _selectedIndexPV=0;
      _selectedIndexRS=0;
      _lengthList =0;
    }
    Future.delayed(Duration.zero, () {
      notifyListeners();
    });
  }
  void setSelectedIndexPVWitToVirtical(int index,int lengthListPar) {
    print('after setSelectedIndexPV $_selectedIndexPV');
    print('after setSelectedIndexPV $_selectedIndexRS');
    _lengthList = lengthListPar;
    if(_lengthList>0){
      _selectedIndexPV = index<0 ? 0:index>(_lengthList-1)?(_lengthList-1):index;
      if(lengthListPar==1){
        _selectedIndexRS=0;
      }
    }else{
      _selectedIndexPV=0;
      _selectedIndexRS=0;
      _lengthList =0;
    }
    // WidgetsBinding.instance.addPostFrameCallback((_) {

    // Use addPostFrameCallback to delay notifyListeners
    Future.delayed(Duration.zero, () {
      notifyListeners();
    });


    // });
  }
  int _selectedIndexRS = 0; // Initial selected index
  int get selectedIndexRS => _selectedIndexRS;

  void setSelectedIndexRS(int index) {
    _selectedIndexRS =  index;
    _selectedIndexPV=  index;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }
}