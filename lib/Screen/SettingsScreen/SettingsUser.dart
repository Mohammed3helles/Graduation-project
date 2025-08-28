import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:electric_clock/Model/ControllerOperation.dart';
import 'package:electric_clock/Screen/ViewAllScreen.dart';
import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Model/User.dart';
import '../../StateManagement/DataProvider.dart';
import '../../mobile_ADS/banner_ad_model.dart';
import '../../showMessageApp.dart';
import '../StartScreen/StartScreen.dart';
import 'constant.dart';

class SettingsUser extends StatefulWidget {
  const SettingsUser({Key? key}) : super(key: key);

  static const roteName = 'Settings user';

  @override
  State<SettingsUser> createState() => _SettingsUserState();
}

class _SettingsUserState extends State<SettingsUser> {
  final _controllerName = TextEditingController();
  bool showError = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<DataStorage>(builder: (context, dataStorage, _) {
      return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar:
                barForApp(ctx: context, title: dataStorage.userSelected.nUser),
            body: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleSetting('اعدادات الحساب'),
                  //edite Name user
                  listTile(
                    title: 'تعديل اسم المستخدم',
                    iconData: Icons.mode_edit_outlined,
                    onTap: () {
                      _controllerName.text = dataStorage.userSelected.nUser;
                      showMassageToEditeData(
                          context: context,
                          title: "أدخل اسم المستخدم الجديد :",
                          hintText: "اسم المستخدم....",
                          maxLength: 20,
                          typeDialog: DialogType.NO_HEADER,
                          animType: AnimType.LEFTSLIDE,
                          controller: _controllerName,
                          textType: TextInputType.text,
                          onAgree: () async {
                            if (_controllerName.text.isNotEmpty) {
                              Navigator.pop(context);
                              showSnackBar(context,
                                  'تم تعديل أسم المستخدم بنجاح!', Icons.edit);
                              dataStorage.userSelected.nUser =
                                  _controllerName.text;
                              dataStorage
                                  .setUserSelected(dataStorage.userSelected);
                              await ControllerOperation.updateUser(
                                  dataStorage.userSelected);
                              _controllerName.clear();
                            }
                            // value.setTextError('اسم المستخدم فارغ!');
                          });
                    },
                  ),
                  //edite reading counter
                  listTile(
                    title: 'تعديل سعر الكيلو وات',
                    iconData: Icons.edit_note,
                    onTap: () {
                      showMassageToEditePriceClock(
                          context: context,
                          title: "أختر سعر الكيلو وات الجديد :",
                          onChanged: (price) {
                            dataStorage.userSelected.priceClock = price;
                            ControllerOperation.updateUser(
                                dataStorage.userSelected);
                            Navigator.pop(context);
                            showSnackBar(context,
                                'تم تعديل سعر الكيلو وات بنجاح!', Icons.edit);
                          });
                    },
                  ),
                  //result last month
                  listTile(
                    title: 'الناتج الكلي لهذا شهر',
                    iconData: Icons.add_circle_outline,
                    onTap: () async {
                      showResultMonth(
                        context: context,
                        monthData: await dataStorage.resultThisMonth(),
                        priceClock: dataStorage.userSelected.priceClock,
                      );
                    },
                  ),

                  //delete user
                  listTile(
                    title: 'حذف المستخدم',
                    iconData: Icons.delete_outlined,
                    onTap: () async {
                      showMassageWarningToCheckValue(
                        context: context,
                        message:
                            'هل انت متأكد من حذف ${dataStorage.userSelected.nUser}'
                            ' لن تستطيع التراجع عن هذه العملية!',
                        isThereNumberInMessage: '',
                        onAgree: _deleteUser,
                        btnOkText: 'تأكيد',
                        btnCancelText: 'ألغاء',
                        typeDialog: DialogType.QUESTION,
                      );
                    },
                  ),

                  SizedBox(
                    height: 200,
                    child: Center(
                      child: buttonForMyApp(
                        name: 'رجوع',
                        iconData: Icons.login_outlined,
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).removeCurrentSnackBar();
                        },
                        context: context,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            bottomSheet: SizedBox(
              height: getMediaQueryHeight(context: context, value: 60),
              child: const Align(
                  alignment: Alignment.bottomCenter,
                  child: AdBanners()),
            ),
          ));
    });
  }

  void _deleteUser() async {
    DataStorage dataStorage = context.read<DataStorage>();
    List<User> listUser = await ControllerOperation.readUser();
    if (listUser.length <= 1) {
      dataStorage.deleteAllData();
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
            context, StartScreen.roteName, (route) => false);
      }
      // showMassageSuccessfully(context: context, message: 'تم حذف ${value.firstUserSelected.nUser} بنجاح',);
    } else {
      if (mounted) {
        Navigator.pushReplacementNamed(context, ViewAllScreen.roteName);
        showMassageSuccessfullyOrWarning(
          context: context,
          typeDialog: DialogType.SUCCES,
          message: 'تم حذف ${dataStorage.userSelected.nUser} بنجاح',
        );
      }
      await ControllerOperation.deleteUser(
          deleteID: dataStorage.userSelected.id);
      await ControllerOperation.deleteAllRecordForUserId(
          deleteUserID: dataStorage.userSelected.id);
      dataStorage.setUserSelected(listUser.first);
      await dataStorage.setIdSharedPreferences(listUser.first.id);
    }
  }
}
