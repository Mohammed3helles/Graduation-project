import 'package:electric_clock/constant.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/ControllerOperation.dart';
import '../Model/User.dart';
import '../Model/Record.dart';
import '../Model/sqldb.dart';

class DataStorage extends ChangeNotifier {
  //this boolean to change radius bar
  bool reverseRadiusBar = false;
  bool centerRadiusBar = true;

  //this boolean to show Circular progress indicator
  bool showButtonBack = false;
  bool imageIsConverted = false;
  bool showCircleIndicator = false;
  String messageError = '';
  Map<String, num> resultCalculationCounter = {};
  int listRecordLength = 1;
  User userSelected =
  User(id: 20202370, nUser: '...', pvMeter: 20202370, priceClock: 20202370);

  Future setIdSharedPreferences(int id) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setInt('id', id);
    notifyListeners();
  }

  Future refreshRecord() async {
    List<Record> listRecord=
    await ControllerOperation.readRecordPerUser(userSelected.id);
    listRecordLength=listRecord.length+1;
    print('list record => ${listRecord.length}=>$listRecordLength');
    notifyListeners();
  }

// to refresh message in Awesome Dialog
  setMessageError(String message) {
    messageError = message;
    notifyListeners();
  }

//to change radius bar
  changeRadiusBar(bool center, bool reverse) {
    centerRadiusBar = center;
    reverseRadiusBar = reverse;
    notifyListeners();
  }

  //to change User selected
  void setUserSelected(User user) {
    userSelected.toMap().clear();
    userSelected = user;
    notifyListeners();
  }

  //to calculate consumption value and price clock
  calculateCounterValue(String conText) {
    resultCalculationCounter = {
      'consumption':
      ((int.tryParse(conText) ?? 0) ~/ 10 - userSelected.pvMeter ~/ 10),
      'finalPrice': userSelected.priceClock *
          ((int.tryParse(conText) ?? 0) ~/ 10 - userSelected.pvMeter ~/ 10),
    };
    notifyListeners();
  }

  //to create new User id
  Future<int> getIdUser() async {
    int idUser = 20202370;

    // List<User> list = await _operation.readUser();
    List<User> list = await ControllerOperation.readUser();
    if (list.isEmpty) {
      idUser = 200132;
    }
    List.generate(list.length, (index) {
      idUser = list[index].id + 1;
    });
    if (list.any((element) => element.id == idUser)) {
      return idUser += 101;
    }
    return idUser;
  }

  //to show result for currently month
  Future<Map<String, dynamic>> resultThisMonth() async {
    List<Record> list = await ControllerOperation.readRecord();
    int sumValue = 0;
    double sumPrice = 0;
    for (var element in list) {
      if (element.userId == userSelected.id) {
        if (DateTime
            .now()
            .month == element.noMonth) {
          sumValue += element.consumption;
          sumPrice += element.fPrice;
        }
      }
    }
    Map<String, dynamic> map = {
      'sumValue': sumValue,
      'sumPrice': sumPrice,
    };
    return map;
  }

  ///////////////////Record function/////////////////////
  //to create new User id
  Future<int> getIdRecord() async {
    int idRecord = 20202370;
    // List<User> list = await _operation.readUser();
    List<Record> list = await ControllerOperation.readRecord();
    if (list.isEmpty) {
      idRecord = 200132;
    }
    List.generate(list.length, (index) {
      idRecord = list[index].id + 1;
    });
    if (list.any((element) => element.id == idRecord)) {
      return idRecord += 101;
    }
    return idRecord;
  }

  //to calculate consumption value and price clock
  editeCalculateCounterValue(String conText, int oldReading) {
    resultCalculationCounter = {
      'consumption': (int.tryParse(conText) ?? 0) ~/ 10 - oldReading ~/ 10,
      'finalPrice': userSelected.priceClock *
          ((int.tryParse(conText) ?? 0) ~/ 10 - oldReading ~/ 10),
    };
    notifyListeners();
  }

  //to delete all data in my app
  Future<void> deleteAllData() async {
    SqlDatabase sqlDb = SqlDatabase();
    // listOfUser.clear();
    userSelected.toMap().clear();
    notifyListeners();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.clear();
    return sqlDb.deleteMyDatabase();
  }
}
