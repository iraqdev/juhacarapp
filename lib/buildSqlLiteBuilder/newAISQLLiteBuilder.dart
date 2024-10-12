//
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// abstract class BaseModel {
//   String? get id;
//   String nameCollection();
//   List<String> headerToLight();
//   Map<String, dynamic> toLightJson();
//   Map<String, dynamic> toLightJsonID();
//   BaseModel fromMap(Map<String, dynamic> map);
//   BaseModel fromMapID(String id, Map<String, dynamic> map);
//   static String staticNameCollection() {
//     // TODO: implement staticNameCollection
//     throw UnimplementedError();
//   }
//   static List<String> staticHeaderToLight() {
//     // TODO: implement staticHeaderToLight
//     throw UnimplementedError();
//   }
//   static Map<String, dynamic> staticToLightJsonID() {
//     // TODO: implement staticToLightJsonID
//     throw UnimplementedError();
//   }
// }
//
// class JuhaDataBase {
//   static final JuhaDataBase instance = JuhaDataBase._internal();
//   static Database? _database;
//
//   JuhaDataBase._internal();
//
//   Future<Database> get database async {
//     if (_database != null) {
//       return _database!;
//     }
//     _database = await _initDatabase();
//     return _database!;
//   }
//
//   Future<Database> _initDatabase() async {
//     final databasePath = await getDatabasesPath();
//     final path = join(databasePath, 'juhacarssqllite.db');
//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: _createDatabase,
//     );
//   }
//
//   Future<void> _createDatabase(Database db, _) async {
//     // You can create tables for specific models here
//   }
//
//   Future<void> createTableForModel<T extends BaseModel> (Database db, T model) async {
//     final fields = model.headerToLight();
//     final tableName = model.nameCollection();
//     final fieldTypes = model.toLightJsonID();
//
//     final createTableStatement = '''
//       CREATE TABLE $tableName (
//         ${fields.map((field) {
//       final fieldType = fieldTypes[field].runtimeType;
//
//       if (fieldType == String) {
//         return '$field TEXT';
//       } else if (fieldType == int) {
//         return '$field INTEGER';
//       } else if (fieldType == double) {
//         return '$field REAL';
//       } else if (fieldType == bool) {
//         return '$field INTEGER';
//       } else if (fieldType == DateTime) {
//         return '$field TEXT';
//       } else if (fieldType == List || fieldType == Map) {
//         return '$field TEXT';
//       } else {
//         throw Exception('Unsupported field type: $fieldType');
//       }
//     }).join(',\n')}
//       )
//     ''';
//
//     await db.execute(createTableStatement);
//   }
//
//   Future<T> create<T extends BaseModel>(T model) async {
//     final db = await instance.database;
//     final id = await db.insert(model.nameCollection(), model.toLightJsonID());
//     return model.fromMapID(id.toString(), model.toLightJsonID()) as T;
//   }
//
//   Future<T?> read<T extends BaseModel>(String id, T model) async {
//     final db = await instance.database;
//     final maps = await db.query(
//       model.nameCollection(),
//       columns: model.headerToLight(),
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//
//     if (maps.isNotEmpty) {
//       return model.fromMap(maps.first) as T;
//     } else {
//       return null; // Or throw an exception if you prefer
//     }
//   }
//
//   Future<List<T>> readAll<T extends BaseModel>(T model) async {
//     final db = await instance.database;
//     final result = await db.query(
//       model.nameCollection(),
//       columns: ['id'] + model.headerToLight(),
//     );
//     return result.map((json) => model.fromMap(json) as T).toList();
//   }
//
//   Future<int> update<T extends BaseModel>(T model) async {
//     final db = await instance.database;
//     return db.update(
//       model.nameCollection(),
//       model.toLightJson(),
//       where: 'id = ?',
//       whereArgs: [model.id],
//     );
//   }
//
//   Future<int> delete<T extends BaseModel>(String id, T model) async {
//     final db = await instance.database;
//     return await db.delete(
//       model.nameCollection(),
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   Future<void> close() async {
//     final db = await instance.database;
//     db.close();
//   }
// }
//
//
