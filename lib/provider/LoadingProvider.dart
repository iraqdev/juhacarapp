import 'package:flutter/material.dart';

class LoadingProvider with ChangeNotifier {
  final Map<int, bool> _loadingStates = {};

  bool isLoading(int index) => _loadingStates[index] ?? false;

  void setLoading(int index, bool isLoading) {
    _loadingStates[index] = isLoading;
    notifyListeners();
  }
}
