import 'dart:developer';

import 'package:electric_clock/Model/Record.dart';
import 'package:flutter/cupertino.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import 'User.dart';

class SqlDatabase {
  static Database? _db;
  final String _fileName = 'electricCounterMohHillis';
  final int _version = 1;
  Future<Database?> get db async {
    if (_db == null) {
      _db = await initialDd();
      return _db;
    } else {
      return _db;
    }
  }

  initialDd() async {
    log("the name of Database is : $_fileName");
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, _fileName);
    Database myDb = await openDatabase(
      path,
      onCreate: _onCreate,
      version: _version,
      onUpgrade: _onUpgrade,
    );
    return myDb;
  }



  //here i created function to update all database if i want to add table
  // because _onCreate function i can't execute more than one
  // and to update all database and add table you must me to increase version
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    log("on Upgrade======================================================>Successfully");
  }




// I created the database here
  Future<void> _onCreate(Database db, int version) async {
    //create table user
    await db.execute('''
    CREATE TABLE ${User.nameTable}(
    id           INTEGER NOT NULL PRIMARY KEY,
    nameUser     TEXT NOT NULL,
    PVMeter      INTEGER NOT NULL,
    priceClock   REAL
    )
    ''');
//create table record
    await db.execute('''
   CREATE TABLE ${Record.nameTable}(
    id           INTEGER NOT NULL PRIMARY KEY,
    noMonth      INTEGER NOT NULL,
    consumption      INTEGER NOT NULL,
    dateAdded    TEXT NOT NULL,
    fPrice       REAL NOT NULL,
    oldReading   INTEGER NOT NULL,
    newReading   INTEGER NOT NULL,
    image        BLOB,
    imageCropper        BLOB,
    userId       INTEGER NOT NULL
)
''');
    debugPrint(
        'CREATE DATABASE SUCCESSFULLY======================FOR ALL TABLES');
  }



  // Read data using a transaction
  Future<List<Map<String, Object?>>> readData(String sql) async {
    Database? myDb = await db;
    List<Map<String, Object?>> response = await myDb!.transaction((txn) async {
      // Perform the database operation within the transaction
      return await txn.rawQuery(sql);
    });

    return response;
  }

  // Insert data using a transaction
  Future<int> insertData(String sql) async {
    Database? myDb = await db;
    int response = await myDb!.transaction((txn) async {
      // Perform the database operation within the transaction
      return await txn.rawInsert(sql);
    });

    return response;
  }

  // Delete data using a transaction
  Future<int> deleteData(String sql) async {
    Database? myDb = await db;
    int response = await myDb!.transaction((txn) async {
      // Perform the database operation within the transaction
      return await txn.rawDelete(sql);
    });

    return response;
  }

  // Update data using a transaction
  Future<int> updateData(String sql) async {
    Database? myDb = await db;
    int response = await myDb!.transaction((txn) async {
      // Perform the database operation within the transaction
      return await txn.rawUpdate(sql);
    });

    return response;
  }

  Future<void> deleteMyDatabase() async {
    try {
     _db!.delete(User.nameTable,where: null,whereArgs: null);
     _db!.delete(Record.nameTable,where: null,whereArgs: null);
    } catch (e) {
      log('after delete database show this error:$e');
    }
    log('DELETE DATABASE SUCCESSFULLY======================FOR ALL TABLES');
  }
}
/*//I created function to read data from database
  Future<List<Map<String, Object?>>> readData(String sql) async {
    Database? myDb = await db;

     // List<Map<String, Object?>> response = await myDb!.rawQuery(sql);
      List<Map<String, Object?>> response = await myDb!.transaction((txn) {
        txn.batch().commit(noResult: true);
        return txn.rawQuery(sql);

      });

    return response;
  }

//I created function to insert data from database
  Future<int> insertData(String sql) async {
    Database? myDb = await db;
    //int response = await myDb! .rawInsert(sql);
    int response = await myDb!.transaction((txn) {

      txn.batch().commit(noResult: true);
      return txn.rawInsert(sql);
    });

    return response;
  }

  //I created function to delete data from database
  Future<int> deleteData(String sql) async {
    Database? myDb = await db;
    // int response = await myDb!.rawDelete(sql);
    int response = await myDb!.transaction((txn) {
      txn.batch().commit(noResult: true);
      return txn.rawDelete(sql);
    });
    return response;
  }

  // I created function to update data from database
  Future<int> updateData(String sql) async {
    Database? myDb = await db;
    // int response = await myDb!.rawUpdate(sql);
    int response = await myDb!.transaction((txn) {
      txn.batch().commit(noResult: true);
      return txn.rawUpdate(sql);
    });
    return response;
  }*/