
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/juhacarModels/Updatelogtable.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
abstract class BaseModel {
  String? get id;
  String nameCollection();
  List<String> headerToLight();
  Map<String, dynamic> toLightJson();
  Map<String, dynamic> toLightJsonID();
  BaseModel fromMap(Map<String, dynamic> map);
  BaseModel fromMapID(String id, Map<String, dynamic> map);
  static String staticNameCollection() {
    // TODO: implement staticNameCollection
    throw UnimplementedError();
  }
  static List<String> staticHeaderToLight() {
    // TODO: implement staticHeaderToLight
    throw UnimplementedError();
  }
  static Map<String, dynamic> staticToLightJsonID() {
    // TODO: implement staticToLightJsonID
    throw UnimplementedError();
  }
}

class JuhaDataBase {
  static final JuhaDataBase instance = JuhaDataBase._internal();
  static Database? _database;

  JuhaDataBase._internal();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'juhacarssqllite.db');
    return await openDatabase(
      path,
      version: 5, // يجب أن تقوم بزيادة رقم النسخة
      onCreate: _createDatabase,
      onUpgrade: _upgradeDatabase, // هنا نقوم بتحديد عملية الترقية
    );
  }

  // Handle database upgrades
  Future<void> _upgradeDatabase(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 5) {
      // Drop the old NotificationModel table if it exists
      await db.execute('DROP TABLE IF EXISTS NotificationModel');

      try {
        await createTableForModel(db,NotificationModel());
        print("ConvMessageModel created successfully");
      } catch (e) {
        print("Error creating ConvMessageModel: $e");
      }
      print('NotificationModel table recreated with mediaObject as TEXT');
    }
  }

  Future<void> _createDatabase(Database db, _) async {
    print('begin create');
    // You can create tables for specific models here

    try {
      await createTableForModel(db,ConvMessageModel());
      print("ConvMessageModel created successfully");
    } catch (e) {
      print("Error creating ConvMessageModel: $e");
    }
    try {
      await createTableForModel(db, Updatelogtable());
      print("Updatelogtable created successfully");
    } catch (e) {
      print("Error creating Updatelogtable: $e");
    }
    try {
      await createTableForModel(db,NotificationModel());
      print("ConvMessageModel created successfully");
    } catch (e) {
      print("Error creating ConvMessageModel: $e");
    }

  }

  Future<void> createTableForModel<T extends BaseModel> (Database db, T model) async {
    final fields = model.headerToLight();
    final tableName = model.nameCollection();
    final fieldTypes = model.toLightJsonID();

    final createTableStatement = '''
      CREATE TABLE $tableName (
        ${fields.map((field) {
      final fieldType = fieldTypes[field].runtimeType;

      if (fieldType == String) {
        return '$field TEXT';
      } else if (fieldType == int) {
        return '$field INTEGER';
      } else if (fieldType == double) {
        return '$field REAL';
      } else if (fieldType == bool) {
        return '$field INTEGER';
      } else if (fieldType == DateTime) {
        return '$field TEXT';
      } else if (fieldType == List || fieldType == Map) {
        return '$field TEXT';
      } else {
        throw Exception('Unsupported field type: $fieldType');
      }
    }).join(',\n')}
      )
    ''';
    print("Executing SQL: $createTableStatement"); // Logging the SQL statement

    await db.execute(createTableStatement);
  }

  Future<T> create<T extends BaseModel>(T model) async {
    final db = await instance.database;
    final id = await db.insert(model.nameCollection(), model.toLightJsonID());
    return model.fromMapID(id.toString(), model.toLightJsonID()) as T;
  }

  Future<T?> read<T extends BaseModel>(String id, T model) async {
    final db = await instance.database;
    final maps = await db.query(
      model.nameCollection(),
      columns: model.headerToLight(),
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return model.fromMap(maps.first) as T;
    } else {
      return null; // Or throw an exception if you prefer
    }
  }
  Future<void> checkTable<T extends BaseModel>(List<T> ListModel)  async {
    final db = await instance.database;
    var result = await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table'");
    List<String> existingTables = result.map((table) => table['name'] as String).toList();

    // Loop through the models in ListModel and check if their table exists
    for (var model in ListModel) {
      String tableName = model.nameCollection();
      if (!existingTables.contains(tableName)) {
        print('Table $tableName is missing. Creating it now.');
        await createTableForModel(db, model);  // Create the missing table
      } else {
        print('Table $tableName exists.');
      }
    }
  }
  Future<List<T>> readAll<T extends BaseModel>(T model) async {
    final db = await instance.database;
    // var result = await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table'");
    // print("readAll ${   model.nameCollection()} : $result");

    try{
      final resultAll = await db.query(
          model.nameCollection(),
          columns:  model.headerToLight()//['id'] +
      );
      // print("resultAll: $resultAll");

      return resultAll.map((json) => model.fromMap(json) as T).toList();
    }catch(exp){
      print('error  readAll  ${   model.nameCollection()} : ${exp.toString()}');
      return [];
    }

  }

  Future<int> update<T extends BaseModel>(T model) async {
    final db = await instance.database;
    return db.update(
      model.nameCollection(),
      model.toLightJson(),
      where: 'id = ?',
      whereArgs: [model.id],
    );
  }

  Future<int> delete<T extends BaseModel>(String id, T model) async {
    final db = await instance.database;
    return await db.delete(
      model.nameCollection(),
      where: 'id = ?',
      whereArgs: [id],
    );
  }
  // New method to delete all records from a specified table
  Future<int> deleteAll<T extends BaseModel>(T model) async {
    final db = await instance.database;
    final tableName = model.nameCollection();

    // Execute the delete operation
    final result = await db.delete(tableName);
    print('All records deleted from $tableName');

    return result;
  }
  Future<int> deleteByCoreIdFN_And_Id_ConversationFN(String CoreIdFN,String Id_ConversationFN) async {
    final db = await instance.database;
    return await db.delete(
      ConvMessageModel.staticNameCollection(),
      where: '${ConvMessageModel.CoreIdFN()} = ? and ${ConvMessageModel.Id_ConversationFN()} = ?',
      whereArgs: [CoreIdFN,Id_ConversationFN],
    );
  }
  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}


