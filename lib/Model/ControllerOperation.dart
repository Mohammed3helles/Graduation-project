
import 'package:electric_clock/Model/Record.dart';
import 'package:electric_clock/Model/sqldb.dart';
import 'package:electric_clock/constant.dart';
import 'package:provider/provider.dart';

import '../StateManagement/DataProvider.dart';
import 'User.dart';

class ControllerOperation {
  static final SqlDatabase _sqlDb = SqlDatabase();



//this function to insert data for user
  static Future<int> insertUser(User user) async {
    int response = await _sqlDb.insertData('''
    INSERT INTO "${User.nameTable}" (id,nameUser,PVMeter,priceClock)
    VALUES (${user.id},"${user.nUser}",${user.pvMeter},${user.priceClock})
    ''');
    return response;
  }

// this function to read data for user
  static Future<List<User>> readUser() async {
    List<Map<String, Object?>> maps =
        await _sqlDb.readData('SELECT * FROM "${User.nameTable}"');
    return List.generate(maps.length, (index) {
      return User(
          id: maps[index]['id'] as int,
          nUser: maps[index]['nameUser'] as String,
          pvMeter: maps[index]['PVMeter'] as int,
          priceClock: maps[index]['priceClock'] as double);
    });
  }

//this function to delete data for user
  static Future<int> deleteUser({required int deleteID}) async {
    int response = await _sqlDb
        .deleteData('DELETE FROM "${User.nameTable}" WHERE id = $deleteID');
    print(
        'User Is Deleted======================================================>$deleteID');
    return response;
  }

 static Future<int> updateUser(User user) async {
    int response = await _sqlDb.updateData('''UPDATE "${User.nameTable}" SET
          "nameUser" = "${user.nUser}" , 
          "PVMeter" = "${user.pvMeter}" , 
          "priceClock" = "${user.priceClock}" 
          WHERE id = ${user.id}''');
    print(
        'User Is Updated======================================================>${user.id}');
    return response;

    //UPDATE "user_table" SET "nameUser" = 'منتصر مرحبا' WHERE "id" = 200201
  }

///////////////////////////////operation for record////////////////////////////

//this function to insert data for record
  static Future<int> insertRecord(Record record) async {
    int response = await _sqlDb.insertData(
        ''' INSERT INTO "${Record.nameTable}" (id,noMonth,consumption,dateAdded,fPrice,oldReading,newReading,image,imageCropper,userId)
        VALUES (${record.id},${record.noMonth},${record.consumption},"${record.dataAdded}",${record.fPrice},${record.oldReading},${record.newReading},"${record.image}","${record.imageCropper}",${record.userId})
        ''');

    return response;
  }

//this function to read data for record
  static Future<List<Record>> readRecord() async {
    List<Map<String, Object?>> maps =
        await _sqlDb.readData('SELECT * FROM "${Record.nameTable}"');
    return List.generate(
        maps.length,
        (index) => Record(
              id: maps[index]['id'] as int,
              noMonth: maps[index]['noMonth'] as int,
              consumption: maps[index]['consumption'] as int,
              dataAdded: maps[index]['dateAdded'].toString(),
              fPrice: maps[index]['fPrice'] as double,
              oldReading: maps[index]['oldReading'] as int,
              newReading: maps[index]['newReading'] as int,
              image: maps[index]['image'].toString(),
              imageCropper: maps[index]['imageCropper'].toString(),
              userId: maps[index]['userId'] as int,
            ));
  }

//this function to read data for record per user
  static Future<List<Record>> readRecordPerUser(int userId) async {
    List<Map<String, Object?>> maps =
        //DELETE FROM "user" WHERE "id"=$deleteID
        await _sqlDb.readData(
            'SELECT * FROM "${Record.nameTable}" WHERE userId = $userId');
    print("before =>${maps.length}");

    return List.generate(
        maps.length,
        (index) => Record(
              id: maps[index]['id'] as int,
              noMonth: maps[index]['noMonth'] as int,
              consumption: maps[index]['consumption'] as int,
              dataAdded: maps[index]['dateAdded'].toString(),
              fPrice: maps[index]['fPrice'] as double,
              oldReading: maps[index]['oldReading'] as int,
              newReading: maps[index]['newReading'] as int,
              image: maps[index]['image'].toString(),
              imageCropper: maps[index]['imageCropper'].toString(),
              userId: maps[index]['userId'] as int,
            ));
  }

  static Future<int> deleteRecord({required int deleteID}) async {
    return await _sqlDb
        .deleteData('DELETE FROM "${Record.nameTable}" WHERE "id"=$deleteID');
  }

  static Future<int> deleteAllRecordForUserId({required int deleteUserID}) async {
    print('data is deleted');
    return await _sqlDb.deleteData(
        'DELETE FROM "${Record.nameTable}" WHERE "userId"=$deleteUserID');
  }

  static Future<int> updateItemRecordForUser(
      {required int updateID,
      required int newReading,
      required int consumption,
      required double fPrice}) async {
    return await _sqlDb.updateData(
        'UPDATE "${Record.nameTable}" SET "newReading" = "$newReading" , "consumption" = "$consumption" , "fPrice" = "$fPrice"  WHERE id=$updateID');
    //'UPDATE "${User.nameTable}" SET "nameUser" = "$newName" WHERE id = $updateID'
  }
}
