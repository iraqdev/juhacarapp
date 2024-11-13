import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/model/generateMOd/AnyFilterModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';

class CountAllTypeProvider extends ChangeNotifier {
  bool isCoreLoading = false;
  bool isAskLoading = false;
  bool isReelsLoading = false;

  int coreCount = 0;
  int askCount = 0;
  int reelsCount = 0;

  Future<void> fetchAllCounts(BuildContext context, List<SearchDynModel> otherTextExpr) async {
    await Future.wait([
      fetchCoreCount(context, otherTextExpr),
      fetchAskCount(context, otherTextExpr),
      fetchReelsCount(context, otherTextExpr),
    ]);
  }

  Future<void> fetchCoreCount(BuildContext context, List<SearchDynModel> otherTextExpr) async {
    _setLoadingState('core', true);
    coreCount = await _getCount(context, 'core', false, '', otherTextExpr, [], [], 'DESC');
    _setLoadingState('core', false);
  }
  Future<void> addRemoveCore(BuildContext context, int AddRemoveNumber) async {
    coreCount += AddRemoveNumber;
    notifyListeners();
  }

  Future<void> fetchAskCount(BuildContext context, List<SearchDynModel> otherTextExpr) async {
    _setLoadingState('ask', true);
    askCount = await _getCount(context, 'ask', false, '', otherTextExpr, [], [], 'DESC');
    _setLoadingState('ask', false);
  }
  Future<void> addRemoveAsk(BuildContext context, int AddRemoveNumber) async {
    askCount += AddRemoveNumber;
    notifyListeners();
  }
  Future<void> fetchReelsCount(BuildContext context, List<SearchDynModel> otherTextExpr) async {
    _setLoadingState('reels', true);
    reelsCount = await _getCount(context, 'core', true, '', otherTextExpr, [], [], 'DESC');
    _setLoadingState('reels', false);
  }
  Future<void> addRemoveReels(BuildContext context, int AddRemoveNumber) async {
    reelsCount += AddRemoveNumber;
    notifyListeners();
  }
  Future<int> _getCount(
      BuildContext context,
      String coreOrAsk,
      bool justReelPR,
      String idStore,
      List<SearchDynModel> otherTextExpr,
      List<String> lsearchText,
      List<AnyFilterModel> lAnyFilterModel,
      String sortDir,
      ) async {
    return await CentralGetCOREWithTypeFilter().getCountCoreMainTable(
      context,
      coreOrAsk,
      justReelPR,
      idStore,
      0,
      20,
      otherTextExpr,
      lsearchText,
      lAnyFilterModel,
      sortDir,
    );
  }

  void _setLoadingState(String type, bool isLoading) {
    switch (type) {
      case 'core':
        isCoreLoading = isLoading;
        break;
      case 'ask':
        isAskLoading = isLoading;
        break;
      case 'reels':
        isReelsLoading = isLoading;
        break;
    }
    notifyListeners();
  }
}
