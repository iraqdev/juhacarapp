import 'dart:convert';

import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';



class TableRecordModel implements BaseModel {
  String nameCollection() => 'TableRecordModel';

  List<String> headerToLight() => [
    'id',
    'tableName',
    'tableContent',
    'haveChange',
    'dateCreate',
  ];

  Map<String, dynamic> toLightJsonID() => _itemtoLightJsonID(this);
  Map<String, dynamic> _itemtoLightJsonID(TableRecordModel instance) {
    return <String, dynamic>{
      'id': instance.id ?? '',
      'tableName': instance.tableName,
      'tableContent': jsonEncode(instance.tableContent),
      'haveChange': instance.haveChange,
      'dateCreate': instance.dateCreate != null ? instance.dateCreate!.toIso8601String() : '',
    };
  }

  Map<String, dynamic> toLightJson() => _itemtoLightJson(this);
  Map<String, dynamic> _itemtoLightJson(TableRecordModel instance) {
    return <String, dynamic>{
      'tableName': instance.tableName,
      'tableContent': jsonEncode(instance.tableContent),
      'haveChange': instance.haveChange,
      'dateCreate': instance.dateCreate != null ? instance.dateCreate!.toIso8601String() : '',
    };
  }

  TableRecordModel fromMapLight(Map<String, dynamic> map) {
    return TableRecordModel.fromMapLight(map);
  }

  TableRecordModel fromMapIDLight(String id, Map<String, dynamic> map) {
    this.id = id;
    return TableRecordModel.fromMapIDLight(id, map);
  }

  TableRecordModel({
    this.id,
    required this.tableName,
    required this.tableContent,
    this.haveChange = false, // Default value for haveChange
    this.dateCreate,
  });

  String? id;
  String? tableName;
  Map<String, dynamic>? tableContent;
  bool? haveChange;
  DateTime? dateCreate;

  // ... (Your existing code for photoF, datatoUpload, etc.)

  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }

  static String staticNameCollection() {
    return 'TableRecordModel';
  }

  static String idFN() {
    return 'id';
  }

  static String tableNameFN() {
    return 'tableName';
  }

  static String tableContentFN() {
    return 'tableContent';
  }

  static String haveChangeFN() {
    return 'haveChange';
  }

  static String dateCreateFN() {
    return 'dateCreate';
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'tableName': '',
      'tableContent': null,
      'haveChange': false,
      'dateCreate': DateTime.now().toIso8601String(),
    };
  }

  Map<String, dynamic> toJson() => _itemtoJson(this);
  Map<String, dynamic> _itemtoJson(TableRecordModel instance) {
    return <String, dynamic>{
      'tableName': instance.tableName,
      'tableContent': instance.tableContent,
      'haveChange': instance.haveChange,
      'dateCreate': instance.dateCreate != null ? instance.dateCreate!.toIso8601String() : '',
    };
  }

  Map<String, dynamic> toJsonID() => _itemtoJsonID(this);
  Map<String, dynamic> _itemtoJsonID(TableRecordModel instance) {
    return <String, dynamic>{
      'id': instance.id ?? '',
      'tableName': instance.tableName,
      'tableContent': instance.tableContent,
      'haveChange': instance.haveChange,
      'dateCreate': instance.dateCreate != null ? instance.dateCreate!.toIso8601String() : '',
    };
  }

  TableRecordModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.tableName = mapData['tableName'] ?? '';
    this.tableContent = mapData['tableContent'] != null
        ? jsonDecode(mapData['tableContent'])
        : {}; // Use jsonDecode for tableContent
    this.haveChange = mapData['haveChange'] ?? false;
    this.dateCreate = mapData['dateCreate'] == null ? null : DateTime.parse(mapData['dateCreate']);
  }

  // Example: fromMapLight() method
  TableRecordModel.fromMapLight(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.tableName = mapData['tableName'] ?? '';
    this.tableContent = mapData['tableContent'] != null
        ? jsonDecode(mapData['tableContent'])
        : {}; // Use jsonDecode for tableContent
    this.haveChange = mapData['haveChange'] ?? false;
    this.dateCreate = mapData['dateCreate'] == null ? null : DateTime.parse(mapData['dateCreate']);
  }

  // Example: fromMapIDLight() method
  TableRecordModel.fromMapIDLight(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.tableName = mapData['tableName'] ?? '';
    this.tableContent = mapData['tableContent'] != null
        ? jsonDecode(mapData['tableContent'])
        : {}; // Use jsonDecode for tableContent
    this.haveChange = mapData['haveChange'] ?? false;
    this.dateCreate = mapData['dateCreate'] == null ? null : DateTime.parse(mapData['dateCreate']);
  }
 

  TableRecordModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.tableName = mapData['tableName'] ?? '';
    this.tableContent = mapData['tableContent'] != null
        ? jsonDecode(mapData['tableContent'])
        : {}; // Use jsonDecode for tableContent
    this.haveChange = mapData['haveChange'] ?? false;
    this.dateCreate = mapData['dateCreate'] == null ? null : DateTime.parse(mapData['dateCreate']);

  }
}