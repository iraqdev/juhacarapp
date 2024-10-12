


import 'package:collection/collection.dart';

bool compareJsonObjects(Map<String, dynamic> json1, Map<String, dynamic> json2) {
  final DeepCollectionEquality deepCollectionEquality = DeepCollectionEquality();
  return deepCollectionEquality.equals(json1, json2);
}