import 'package:flutter/cupertino.dart';
import 'package:juhacar/model/generateMOd/AnyFilterModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class DeclareBasicField {
  int indexProperty;
  String? typeProperty;
  String? idProperty;
  String? titleProperty;
  bool Lock = false;

  DeclareBasicField(
      {this.idProperty,
      this.titleProperty,
      this.typeProperty,
      this.Lock = false,
      this.indexProperty = 1});

  @override
  String toString() {
    return 'DeclareBasicField{idProperty: $idProperty, titleProperty: $titleProperty, typeProperty: $typeProperty}';
  }
}

class FilterProvider extends ChangeNotifier {
  String _departmentId = '';
  String _categoryId = '';

  String get departmentId => _departmentId;
  String get categoryId => _categoryId;

  // Method to update DepartmentId and CategoryId
  void updateDepartmentAndCategory(
      String newDepartmentId, String newCategoryId) {
    _departmentId = newDepartmentId;
    _categoryId = newCategoryId;
    print('PHDepartmentIdInner $departmentId');
    print('PHCategoryIdInner $categoryId');
    // // Use SchedulerBinding to notify after the frame is built
    // if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
    //   // Directly notify if the scheduler is idle (safe to call)
    //   notifyListeners();
    // } else {
    // Add a callback to notify once the frame is done building
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_) {
      notifyListeners();
    });
    // }
  }

  // List of property titles for all app models
  List<ATitlePropertyForAllAppModel> listATitlePropertyForAllAppModel = [];

  // List of property values for all app models
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];

  // List of any filter models
  List<AnyFilterModel> listAnyListModel = [];

  // List of filtered items based on some criteria
  List<AnyFilterModel> filteredItems = [];

  // List of selected filter models
  List<AnyFilterModel> listAnyListModelSelected = [];

  List<String> _words = [];
  List<String> get words => _words;
  setWordList(List<String> _wordsp) {
    _words = _wordsp;
    notifyListeners();
  }

  removeItemWordList(int index) {
    _words.removeAt(index);
    notifyListeners();
  }

  removeItemWordListByText(String textRem) {
    _words.remove(textRem);
    notifyListeners();
  }

  String storeID = '';
  String get StoreID => storeID;

  // setStoreId(String storeIDp,String storeTitle){
  //   storeID = storeIDp;
  //   _listDeclareBasicField.add(new DeclareBasicField(idProperty: storeIDp,titleProperty: storeTitle));
  //   notifyListeners();
  // }
  setBasicInfoId(String typeProperty, String IDp, String Titlep) {
    _listDeclareBasicField.add(new DeclareBasicField(
        typeProperty: typeProperty, idProperty: IDp, titleProperty: Titlep));
    notifyListeners();
  }

  String sortDir = 'DESC';
  setSortDir() {
    sortDir = sortDir == 'DESC' ? 'ASC' : 'DESC';
    notifyListeners();
  }

  List<DeclareBasicField> _listDeclareBasicField = [];
  List<DeclareBasicField> get listDeclareBasicField => _listDeclareBasicField;
  List<SettingCategoriesModel> listCategoriesAvailable = [];
  setListCategoriesAvailable(
      List<SettingCategoriesModel> listCategoriesAvailableP) {
    listCategoriesAvailable = listCategoriesAvailableP;
    notifyListeners();
  }

  List<SearchDynModel> _otherExpr = [];
  List<SearchDynModel> get otherExpr => _otherExpr;
  setOtherExpr(int rebuild, List<SearchDynModel> otherExprP,
      List<DeclareBasicField> listDeclareBasicFieldP) {
    if (rebuild == 1) {
      reBuildFilterAndSearch();
    }
    // _listDeclareBasicField.add(new DeclareBasicField(idProperty: IDp,titleProperty: Titlep));
    _listDeclareBasicField.addAll(listDeclareBasicFieldP);
    _otherExpr.addAll(otherExprP);
    notifyListeners();
  }

  // setDeclareBasicField( List<SearchDynModel> otherExprP){
  //
  //   _otherExpr.addAll(otherExprP);
  //   notifyListeners();
  // }
  removeByObject(dynamic objRem) {
    if (objRem is String) {
      _words.remove(objRem);
      notifyListeners();
    } else if (objRem is SearchDynModel) {
      _otherExpr.remove(objRem);
      _listDeclareBasicField
          .removeWhere((element) => element.idProperty == objRem.valueF1);
      notifyListeners();
    } else if (objRem is AnyFilterModel) {
      // listAnyListModelSelected.remove(objRem);
      removeSelectedFromList(objRem.idaVAlaue.toString());
    }
  }

  removeAllFilterAndSearch() {
    reBuildFilterAndSearch();
    notifyListeners();
  }

  reBuildFilterAndSearch() {
    _listDeclareBasicField = [];
    storeID = '';
    _otherExpr.clear();
    listAnyListModelSelected.clear();
    _words.clear();
  }

  // Index of the currently selected tab property
  int selectedIndexTabProperty = 0;

  // Title of the currently selected property
  String ATitleProperty = '';

  // Selected tab property as a map
  Map<String, dynamic> selectedTabProperty = {};

  // List of tab properties with their attributes
  List<Map<String, dynamic>> _tabList = [];

  // Getter for tabList
  List<Map<String, dynamic>> get TabList => _tabList;

  // Configuration of tab properties based on input lists
  void ConfigurationTabProperty(
      List<ATitlePropertyForAllAppModel> listATitlePropertyForAllAppModelPar,
      List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelPar) {
    _tabList = [];
    listATitlePropertyForAllAppModel =
        listATitlePropertyForAllAppModelPar.toList();
    lAValuePropertyForAllAppModel = lAValuePropertyForAllAppModelPar.toList();
    listATitlePropertyForAllAppModel.forEach((element) {
      int length = lAValuePropertyForAllAppModel
          .where((eleAValueProperty) =>
              eleAValueProperty.parentPropertyID.toString() == element.id)
          .toList()
          .length;
      if (length > 0) {
        _tabList.add({
          'id': element.id,
          'ATitleProperty': element.ATitlePropertyDeclareName.toString(),
          'name': element.ATitlePropertyValAr.toString(),
          "isSelected": false,
          "isActive": true
        });
      }
      if (element.ATitlePropertyDeclareName.toString() == 'YearMake') {
        print('YearMake ConfigurationTabProperty');
        _tabList.add({
          'id': element.id,
          'ATitleProperty': element.ATitlePropertyDeclareName.toString(),
          'name': element.ATitlePropertyValAr.toString(),
          "isSelected": false,
          "isActive": true
        });
      }
    });

    notifyListeners();
  }

  // Change property based on the selected index
  void changeProperty({required int index}) {
    print(_tabList[index]["ATitleProperty"]);
    if (_tabList[index]["isActive"] == true) {
      selectedIndexTabProperty = index;
      ATitleProperty = _tabList[index]["ATitleProperty"];
      selectedTabProperty = _tabList[index];
    }
    resetListValueOfProperty(index);
    filterItems('');
  }

  // Reset the list value of the selected property
  void resetListValueOfProperty(int index) {
    listAnyListModel = [];
    List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelslice = [];
    bool itsColor = false;
    bool itsGrid = false;

    print(_tabList[index]['ATitleProperty']);
    if (_tabList[index]['ATitleProperty'].toString().trim() == 'CarColor') {
      itsColor = true;
      itsGrid = true;
    }
    bool isSelect = false;

    // If the property is 'YearMake', create a list from the current year back to 1900
    if (_tabList[index]['ATitleProperty'].toString().trim() == 'YearMake') {
      for (int i = DateTime.now().year + 1; i > 1900; i--) {
        AValuePropertyForAllAppModel aValuePropertyForAllAppModel =
            AValuePropertyForAllAppModel.fromMap(
                AValuePropertyForAllAppModel.staticToJsonID());
        aValuePropertyForAllAppModel.id = i.toString();
        aValuePropertyForAllAppModel.Index = i;
        aValuePropertyForAllAppModel.AValueDescp = i.toString();
        aValuePropertyForAllAppModel.AValueDescpAr = i.toString();
        aValuePropertyForAllAppModel.AValueDescpKr = i.toString();
        aValuePropertyForAllAppModel.AValueDescpFT = i.toString();
        lAValuePropertyForAllAppModelslice.add(aValuePropertyForAllAppModel);
      }
    } else {
      // Otherwise, filter the list based on the parent property ID
      lAValuePropertyForAllAppModelslice = lAValuePropertyForAllAppModel
          .where((elementAValue) =>
              elementAValue.parentPropertyID.toString().trim() ==
              _tabList[index]['id'].toString().trim())
          .toList();
    }

    // Create a list of AnyFilterModel based on the filtered values
    lAValuePropertyForAllAppModelslice.forEach((elementAValueSelected) {
      AnyFilterModel anyListModel =
          AnyFilterModel.fromMap(AnyFilterModel.staticToJsonID());
      anyListModel.idaVAlaue = elementAValueSelected.id.toString();
      anyListModel.Index = elementAValueSelected.Index;
      anyListModel.ValueTitle = elementAValueSelected.AValueDescpAr;
      anyListModel.FilterVal = elementAValueSelected.AValueDescpAr.toString() +
          ' ' +
          elementAValueSelected.AValueDescp.toString() +
          ' ' +
          elementAValueSelected.AValueDescpKr.toString();
      anyListModel.idProperty = _tabList[index]['id'];
      anyListModel.TitleProperty = _tabList[index]['ATitleProperty'];
      anyListModel.isSelect = isSelect;
      if (_tabList[index]['ATitleProperty'].toString().trim() == 'CarColor') {
        anyListModel.OtherValue = elementAValueSelected.OtherVal;
      }
      listAnyListModel.add(anyListModel);
    });

    // Update the selection status based on the selected list
    listAnyListModel.forEach((element) {
      listAnyListModelSelected.forEach((elementsel) {
        if (element.idaVAlaue.toString() == elementsel.idaVAlaue.toString()) {
          element.isSelect = true;
        }
      });
    });

    print(listAnyListModel.length);
  }

  // Filter items based on a query string
  void filterItems(String query) {
    if (query.isEmpty) {
      filteredItems = listAnyListModel.toList();
    } else {
      filteredItems = listAnyListModel
          .where((item) => item.ValueTitle.toString()
              .toLowerCase()
              .contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Change the selection value of an item
  void changeSelectValue(int IndexProperty, String idValue, bool selectVal) {
    listAnyListModel
        .firstWhere((element) => element.idaVAlaue.toString() == idValue)
        .isSelect = selectVal;
    filteredItems
        .firstWhere((element) => element.idaVAlaue.toString() == idValue)
        .isSelect = selectVal;
    if (selectVal == true) {
      listAnyListModelSelected
          .removeWhere((element) => element.idaVAlaue.toString() == idValue);
      listAnyListModelSelected.add(listAnyListModel
          .firstWhere((element) => element.idaVAlaue.toString() == idValue));
      print(listAnyListModelSelected.last.TitleProperty.toString());
    } else {
      listAnyListModelSelected
          .removeWhere((element) => element.idaVAlaue.toString() == idValue);
    }
    print(listAnyListModelSelected.length);

    notifyListeners();
  }

  // Remove an item from the selected list
  void removeSelectedFromList(String idValue) {
    listAnyListModel.forEach((element) {
      if (element.idaVAlaue.toString() == idValue) {
        element.isSelect = false;
      }
    });
    filteredItems.forEach((element) {
      if (element.idaVAlaue.toString() == idValue) {
        element.isSelect = false;
      }
    });
    listAnyListModelSelected
        .removeWhere((element) => element.idaVAlaue.toString() == idValue);

    notifyListeners();
  }

  // Clear all selected items
  void removeAllSelected() {
    listAnyListModelSelected.clear();
    listAnyListModelSelected = [];
    listAnyListModel.forEach((element) {
      element.isSelect = false;
    });
    filteredItems.forEach((element) {
      element.isSelect = false;
    });
    notifyListeners();
  }

  // Slider value range for filtering
  SfRangeValues values = const SfRangeValues(10000.0, 61000.0);

  // Change the value of the slider
  void sliderChangeValue({required SfRangeValues value}) {
    values = value;
    notifyListeners();
  }
}
