import 'dart:async';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:electric_clock/Screen/ScreenView.dart';
import 'package:electric_clock/Screen/SettingsScreen/HowUseApp.dart';
import 'package:electric_clock/Screen/SettingsScreen/widget/AnotherUser.dart';
import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Model/ControllerOperation.dart';
import '../../StateManagement/DataProvider.dart';
import '../../mobile_ADS/banner_ad_model.dart';
import '../../showMessageApp.dart';
import '../StartScreen/StartScreen.dart';
import 'SettingsUser.dart';
import 'constant.dart';

class SettingScreen extends StatefulWidget {
  static const roteName = "screen settings";

  const SettingScreen({Key? key}) : super(key: key);

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool showAntherAccount = false;

  @override
  void initState() {
    ControllerOperation.readUser().then((value) => setState(() {
          //this condition to allow appear another User
          showAntherAccount = value.length <= 1 ? false : true;
        }));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DataStorage>(builder: (context, dataStorage, _) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: barForApp(ctx: context, title: 'الأعدادت'),
          body: NotificationListener<OverscrollIndicatorNotification>(
            onNotification: (overscroll) {
              overscroll.disallowIndicator();
              return true;
            },
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                top: getMediaQueryHeight(context: context, value: 90),
                bottom: getMediaQueryHeight(context: context, value: 70),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleSetting("الحساب"),
                  //user selected
                  listTile(
                    title: dataStorage.userSelected.nUser,
                    iconData: Icons.person_outline,
                    onTap: () {
                      Navigator.pushNamed(context, SettingsUser.roteName);
                    },
                  ),
                  const Divider(thickness: 10, height: 25),
                  //Another account
                  showAntherAccount
                      ? const ListAnotherUser()
                      : const SizedBox(),
                  titleSetting("الاعدادات"),
                  listTile(
                    title: 'أضافة مستخدم',
                    iconData: Icons.person_add_alt,
                    onTap: () {
                      dataStorage.showButtonBack = true;
                      Navigator.pushNamedAndRemoveUntil(
                          context, StartScreen.roteName, (route) => false);
                    },
                  ),
                  listTile(
                    title: 'حذف كل الحسابات',
                    iconData: Icons.delete_outline,
                    onTap: () async {
                      showMassageWarningToCheckValue(
                          context: context,
                          message:
                              "هل تريد حذف كل البيانات بما فيها جميع الحسابات؟؟",
                          isThereNumberInMessage: '',
                          onAgree: () {
                            Navigator.pop(context);
                            showCircularProgressIndicator(context);
                            Timer(const Duration(seconds: 2), () async {
                              Navigator.pushNamedAndRemoveUntil(context,
                                  ScreenView.roteName, (route) => false);
                              await dataStorage.deleteAllData();
                            });
                          },
                          btnOkText: 'تأكيد',
                          btnCancelText: 'رجوع',
                          typeDialog: DialogType.ERROR);
                    },
                  ),

                  const Divider(thickness: 10, height: 25),
                  titleSetting("المساعدة"),
                  listTile(
                    title: 'كيفية الاستخدام',
                    iconData: Icons.verified_user_outlined,
                    onTap: () =>
                        Navigator.pushNamed(context, HowUseApp.roteName),
                  ),
                  listTile(
                    title: "تواصل معنا",
                    iconData: Icons.call_outlined,
                    onTap: () async {
                      final Uri url = Uri.parse('https://t.me/mohammedRhelles');
                      if (!await launchUrl(url,
                          mode: LaunchMode.externalApplication)) {
                        throw 'Can not launch url $url';
                      }
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        vertical:
                            getMediaQueryHeight(context: context, value: 40)),
                    child: const Align(
                        alignment: Alignment.bottomCenter, child: AdBanners()),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
