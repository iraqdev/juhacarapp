import 'package:flutter/cupertino.dart';

class SearchProvider extends ChangeNotifier {
  bool isCategory = true;

  /// this function for change search from الاقسام  to  سجل البحث and revers
  changeSearchCategory({@required isPressCategory}) {
    isCategory = isPressCategory;
    notifyListeners();
  }
}
