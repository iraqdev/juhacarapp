import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart' as sql;


import 'package:flutter/services.dart';


class SqliteService {
    Future<void> createTables(sql.Database database) async {
    await database.execute(
        """CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT,
        description TEXT,
        createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )
      """);
  }
// // id: the id of a item
// // title, description: name and description of your activity
// // created_at: the time that the item was created. It will be automatically handled by SQLite
//
//   static Future<sql.Database> db() async {
//     // sql.
//     return sql.openDatabase(
//       'nabindhakal.db',
//       version: 1,
//       onCreate: (sql.Database database, int version) async {
//         await createTables(database);
//       },
//     );
//   }
  Future<sql.Database> initializeDB() async {
    String databasesPath = await sql.getDatabasesPath();
    // var databasesPath = await getDatabasesPath();
    var FullDatabasesPath = join(databasesPath, "juhacarlocdb.db");



    var exists = await sql.databaseExists(FullDatabasesPath);
    if (!exists) {
      // Should happen only the first time you launch your application
      print("Creating new copy from asset");
      // Make sure the parent directory exists
      try {
        await Directory(dirname(FullDatabasesPath)).create(recursive: true);
      } catch (_) {}

      // Copy from asset
      ByteData data = await rootBundle.load(join("assets", "juhacarlocdb.db"));
      List<int> bytes =
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

      // Write and flush the bytes written
      await File(FullDatabasesPath).writeAsBytes(bytes, flush: true);
    } else {
      print("Opening existing database");
    }
// open the database
//     db = await openDatabase(path, readOnly: true);




    return sql.openDatabase(
      FullDatabasesPath,
      version: 1,
      onCreate: (sql.Database database, int version) async { await createTables(database);},
    );
  }



  // Create new item
    Future<int> createItem(String? title, String? descrption) async {
    // final db = await SqliteService.db();
    final sql.Database db = await initializeDB();
    final data = {'title': title, 'description': descrption};
    final id = await db.insert('items', data,
        conflictAlgorithm: sql.ConflictAlgorithm.replace);
    return id;
  }

  // Read all items
    Future<List<Map<String, dynamic>>> getItems() async {
      final sql.Database db = await initializeDB();
    return db.query('items', orderBy: "id");
  }

  // Get a single item by id
  //We dont use this method, it is for you if you want it.
    Future<List<Map<String, dynamic>>> getItem(int id) async {
      final sql.Database db = await initializeDB();
    return db.query('items', where: "id = ?", whereArgs: [id], limit: 1);
  }

  // Update an item by id
    Future<int> updateItem(int id, String title, String? descrption) async {
      final sql.Database db = await initializeDB();

    final data = {
      'title': title,
      'description': descrption,
      'createdAt': DateTime.now().toString()
    };

    final result =
    await db.update('items', data, where: "id = ?", whereArgs: [id]);
    return result;
  }

  // Delete
    Future<void> deleteItem(int id) async {
      final sql.Database db = await initializeDB();
    try {
      await db.delete("items", where: "id = ?", whereArgs: [id]);
    } catch (err) {
      debugPrint("Something went wrong when deleting an item: $err");
    }
  }



  // Create new item
  Future<void> createProperty(String id,String? title, String? descrption) async {
    // final db = await SqliteService.db();
    final sql.Database db = await initializeDB();
    final data = {'id':id,'ATitleProperty': title, 'ATitlePropertyTypeInpute': descrption};
    // final id =
    final result = await db.insert('ATitlePropertyForAllAppModel', data, conflictAlgorithm: sql.ConflictAlgorithm.replace);
    print(result);
    // return id;
  }

  // Read all items
  Future<List<Map<String, dynamic>>> getPropertys() async {
    final sql.Database db = await initializeDB();
    final res = db.query('ATitlePropertyForAllAppModel');
    print(res);
    return res;
  }

  // Get a single item by id
  //We dont use this method, it is for you if you want it.
  Future<List<Map<String, dynamic>>> getProperty(String id) async {
    final sql.Database db = await initializeDB();
    return db.query('ATitlePropertyForAllAppModel', where: "id = ?", whereArgs: [id], limit: 1);
  }

  // Update an item by id
  Future<int> updateProperty(String id, String title, String? descrption) async {
    final sql.Database db = await initializeDB();

    final data = {
      'ATitleProperty': title,
      'ATitlePropertyTypeInpute': descrption,
      // 'createdAt': DateTime.now().toString()
    };

    final result =
    await db.update('ATitlePropertyForAllAppModel', data, where: "id = ?", whereArgs: [id]);
    return result;
  }

  // Delete
  Future<void> deleteProperty(String id) async {
    final sql.Database db = await initializeDB();
    try {
      await db.delete("ATitlePropertyForAllAppModel", where: "id = ?", whereArgs: [id]);
    } catch (err) {
      debugPrint("Something went wrong when deleting an item: $err");
    }
  }



}