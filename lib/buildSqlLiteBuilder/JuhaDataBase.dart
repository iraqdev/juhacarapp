
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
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
  BaseModel fromMapLight(Map<String, dynamic> map);
  BaseModel fromMapIDLight(String id, Map<String, dynamic> map);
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
      version: 9, // Incremented version for new changes
      onCreate: _createDatabase,
      onUpgrade: _upgradeDatabase,
    );
  }

  // Handle database upgrades
  Future<void> _upgradeDatabase(Database db, int oldVersion, int newVersion) async {
    // if (oldVersion < 2) {
    //   // Add the new column
    //   await db.execute('ALTER TABLE YourTableName ADD COLUMN receiver_id TEXT');
    // }
    // if (oldVersion < 9) {
    //   await db.execute(
    //       'ALTER TABLE ${Updatelogtable().nameCollection()} ADD COLUMN table_content TEXT'
    //   );
    //   print('🌱 Added column table_content');
    // }
    // final db = await JuhaDataBase.instance.database;
    // print('PRAGMA');
    // final info = await db.rawQuery("PRAGMA table_info('Updatelogtable')");
    // print(info);
    // print('end PRAGMA');
    if (oldVersion < 7) {
      // Drop the old ConversationsModel table if it exists
      await db.execute('DROP TABLE IF EXISTS NotificationModel');

      // Recreate ConversationsModel table
      try {
        await createTableForModel(db, NotificationModel());
        print("NotificationModel table recreated successfully");
      } catch (e) {
        print("Error creating NotificationModel: $e");
      }
    }
  }


  // // Handle database upgrades
  // Future<void> _upgradeDatabaseUnder6(Database db, int oldVersion, int newVersion) async {
  //   if (oldVersion < 6) {
  //     // Drop the old ConversationsModel table if it exists
  //     await db.execute('DROP TABLE IF EXISTS ConversationsModel');
  //
  //     // Recreate ConversationsModel table
  //     try {
  //       await createTableForModel(db, ConversationsModel());
  //       print("ConversationsModel table recreated successfully");
  //     } catch (e) {
  //       print("Error creating ConversationsModel: $e");
  //     }
  //   }
  // }

  Future<void> _createDatabase(Database db, int version) async {
    print('Begin creating tables');

    // Create ConvMessageModel table
    try {
      await createTableForModel(db, ConvMessageModel());
      print("ConvMessageModel created successfully");
    } catch (e) {
      print("Error creating ConvMessageModel: $e");
    }

    // Create Updatelogtable
    try {
      await createTableForModel(db, Updatelogtable());
      print("Updatelogtable created successfully");
    } catch (e) {
      print("Error creating Updatelogtable: $e");
    }

    // Create NotificationModel table
    try {
      await createTableForModel(db, NotificationModel());
      print("NotificationModel created successfully");
    } catch (e) {
      print("Error creating NotificationModel: $e");
    }

    // Create ConversationsModel table
    try {
      await createTableForModel(db, ConversationsModel());
      print("ConversationsModel created successfully");
    } catch (e) {
      print("Error creating ConversationsModel: $e");
    }
  }

  Future<void> createTableForModel<T extends BaseModel>(Database db, T model) async {
    final fields = model.headerToLight();
    final tableName = model.nameCollection();
    final fieldTypes = model.toLightJsonID();

    final createTableStatement = '''
    CREATE TABLE $tableName (
      ${fields.map((field) {
      final dynamic fieldType = fieldTypes[field]?.runtimeType;

      if (fieldType == String) {
        return '$field TEXT';
      } else if (fieldType == int) {
        return '$field INTEGER';
      } else if (fieldType == double) {
        return '$field REAL';
      } else if (fieldType == bool) {
        return '$field INTEGER'; // SQLite does not support boolean directly, so it's typically stored as INTEGER (1/0)
      } else if (fieldType == DateTime) {
        return '$field TEXT'; // Store DateTime as TEXT in ISO8601 format
      } else if (fieldType == List || fieldType == Map) {
        return '$field TEXT'; // JSON serialization to store complex data structures
      } else {
        // Handle null field types, default to TEXT
        return '$field TEXT';
      }
    }).join(',\n')}
    )
  ''';

    print("Executing SQL: $createTableStatement");

    await db.execute(createTableStatement);
  }
  // Future<void> createTableForModel<T extends BaseModel> (Database db, T model) async {
  //   final fields = model.headerToLight();
  //   final tableName = model.nameCollection();
  //   final fieldTypes = model.toLightJsonID();
  //
  //   final createTableStatement = '''
  //     CREATE TABLE $tableName (
  //       ${fields.map((field) {
  //     final fieldType = fieldTypes[field].runtimeType;
  //
  //     if (fieldType == String) {
  //       return '$field TEXT';
  //     } else if (fieldType == int) {
  //       return '$field INTEGER';
  //     } else if (fieldType == double) {
  //       return '$field REAL';
  //     } else if (fieldType == bool) {
  //       return '$field INTEGER';
  //     } else if (fieldType == DateTime) {
  //       return '$field TEXT';
  //     } else if (fieldType == List || fieldType == Map) {
  //       return '$field TEXT';
  //     } else {
  //       throw Exception('Unsupported field type: $fieldType');
  //     }
  //   }).join(',\n')}
  //     )
  //   ''';
  //   print("Executing SQL: $createTableStatement"); // Logging the SQL statement
  //
  //   await db.execute(createTableStatement);
  // }

  Future<T> create<T extends BaseModel>(T model) async {
    final db = await instance.database;
    final id = await db.insert(model.nameCollection(), model.toLightJsonID());
    return model.fromMapIDLight(id.toString(), model.toLightJsonID()) as T;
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
      return model.fromMapLight(maps.first) as T;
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

      return resultAll.map((json) => model.fromMapLight(json) as T).toList();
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
  Future<int> updateNotificationStatusToSeenByCoreIdFN_And_Id_ConversationFN(String CoreIdFN, String Id_ConversationFN) async {
    final db = await instance.database;
    return await db.update(
      NotificationModel.staticNameCollection(), // Replace with your table name
      {
        'status': 'seen', // Update the status field to 'seen'
        'seen_at': DateTime.now().toUtc().toIso8601String(), // Update the seen_at field
      },
      where: 'idObject = ? AND titleObject = ?',
      whereArgs: [CoreIdFN, Id_ConversationFN],
    );
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}


