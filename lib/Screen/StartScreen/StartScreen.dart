import 'dart:async';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:electric_clock/Model/ControllerOperation.dart';
import 'package:electric_clock/Model/User.dart';
import 'package:electric_clock/Screen/StartScreen/widget/TextFieldStartScreen.dart';
import 'package:electric_clock/Screen/StartScreen/widget/getPriceElectricClock.dart';
import 'package:electric_clock/Screen/ViewAllScreen.dart';
import 'package:electric_clock/Widget/Logo.dart';
import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../StateManagement/DataProvider.dart';
import '../../showMessageApp.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({Key? key}) : super(key: key);
  static const roteName = 'Screen login to get some data';

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  double selectedPrice = 0.5;
  final _controller = TextEditingController();
  String nameUser = '';
  int initialValue = 0;

  @override
  void initState() {
    // TODO: implement initState
    _controller.selection =
        TextSelection.collapsed(offset: _controller.text.length);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final DataStorage dataStorage = context.watch<DataStorage>();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          height: getMediaQueryHeight(context: context, value: double.infinity),
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: [
                    Color(0x988BF6AC),
                    Color(0xFF30AB65),
                  ],
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                  stops: [0, 1])),
          child: SingleChildScrollView(
            child: Column(
              children: [
                //padding for logo
                Padding(
                  padding: EdgeInsets.only(
                      top: getMediaQueryHeight(context: context, value: 100),
                      bottom: 30),
                  child: Logo(title: 'مرحبا بك'),
                ),
                //padding for TextField name
                Padding(
                  padding: const EdgeInsets.only(
                      top: 20, left: 20, right: 20, bottom: 10),
                  child: TextFeildStartScreen(
                    maxLength: 20,
                    nameTF: "Name User",
                    hintText: "أدخل اسمك",
                    iconData: Icons.person,
                    onChanged: (String value) {
                      setState(() {
                        nameUser = value;
                      });
                    },
                  ),
                ),

                //padding for TextField initial value
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: TextFeildStartScreen(
                    maxLength: 6,
                    nameTF: "Initial Value for counter",
                    hintText: 'أدخل القيمة الاولية لعدادك',
                    iconData: Icons.pin,
                    onChanged: (String value) {
                      try {
                        setState(() {
                          initialValue = int.parse(value);
                        });
                      } catch (e) {
                        //no thing to do
                      }
                    },
                  ),
                ),
                //padding for drop down price electric clock
                GetPriceElectricClock(
                    selectedPrice: selectedPrice,
                    onChanged: (double? nValue) {
                      setState(() => selectedPrice = nValue!.toDouble());
                    }),
                //padding for button
                Row(
                  mainAxisAlignment: dataStorage.showButtonBack
                      ? MainAxisAlignment.spaceAround
                      : MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: buttonForMyApp(
                          name: "حفظ",
                          iconData: Icons.save,
                          onTap: onSave,
                          context: context),
                    ),
                    dataStorage.showButtonBack
                        ? Padding(
                            padding: const EdgeInsets.only(top: 40),
                            child: buttonForMyApp(
                              context: context,
                              name: "رجوع",
                              iconData: Icons.settings_backup_restore_sharp,
                              onTap: () async {
                                Navigator.pushReplacementNamed(
                                    context, ViewAllScreen.roteName);
                              },
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onSave() async {
    if (nameUser.isEmpty) {
      showMassageSuccessfullyOrWarning(
        context: context,
        typeDialog: DialogType.INFO,
        message: 'اسم المستخدم يجب الا يكون فارغ!!',
      );
    } else if (initialValue.toString().length < 6) {
      if (initialValue <= 1) {
        showMassageWarningToCheckValue(
            context: context,
            message: "هل عدادك جدبد والقيمة الاولية له تساوي \t",
            isThereNumberInMessage: "0",
            onAgree: () async {
              Navigator.pop(context);
              await actionListenerCode();
            },
            btnOkText: 'نعم',
            btnCancelText: 'لأ',
            typeDialog: DialogType.QUESTION);
      } else {
        showMassageWarningToCheckValue(
            context: context,
            message: '\t هل انت متأكد أن القيمة الاولية للعدادك تساوي',
            isThereNumberInMessage: initialValue.toString(),
            onAgree: () async {
              Navigator.pop(context);
              await actionListenerCode();
            },
            btnOkText: 'نعم',
            btnCancelText: 'لأ',
            typeDialog: DialogType.QUESTION);
      }
    } else {
      await actionListenerCode();
    }
  }

  Future<void> actionListenerCode() async {
    DataStorage dataStorage = context.read<DataStorage>();
    showCircularProgressIndicator(context);
    int idUser = await dataStorage.getIdUser();
    await ControllerOperation.insertUser(User(
      id: idUser,
      nUser: nameUser,
      pvMeter: initialValue,
      priceClock: selectedPrice,
    ));

    await dataStorage.setIdSharedPreferences(idUser);

    await ControllerOperation.readUser().then((value) {
      dataStorage.setUserSelected(value.last);
    });
    Timer(const Duration(seconds: 2), () async {
      Navigator.pushNamedAndRemoveUntil(
          context, ViewAllScreen.roteName, (route) => false);
    });
  }
}
