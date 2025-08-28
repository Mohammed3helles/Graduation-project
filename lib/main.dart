import 'dart:async';

import 'package:electric_clock/Model/ControllerOperation.dart';
import 'package:electric_clock/Screen/SettingsScreen/HowUseApp.dart';
import 'package:electric_clock/Screen/ViewAllScreen.dart';
import 'package:electric_clock/Screen/RegisterPage/RegisterPage.dart';

import 'package:electric_clock/Screen/StartScreen/StartScreen.dart';
import 'package:electric_clock/Screen/ViewDataPage/ViewDataPage.dart';
import 'package:electric_clock/constant.dart';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Screen/HomeScreen/HomePage.dart';
import 'Screen/ScreenView.dart';
import 'Screen/SettingsScreen/SettingsUser.dart';
import 'Screen/SettingsScreen/settingScreen.dart';
import 'StateManagement/DataProvider.dart';

Future<void> main() async {
  //this code to shrink app and compressed
  //flutter build apk --split-per-abi
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  RequestConfiguration config = RequestConfiguration(
    testDeviceIds: <String>['5ad49ad4-5a7a-4656-a70f-09710ec0184d'],
  );
  MobileAds.instance.updateRequestConfiguration(config);
  await deleteCacheDirectory();
  SharedPreferences preferences = await SharedPreferences.getInstance();
  int idSelected = preferences.getInt('id') ?? 0;
  runApp(ChangeNotifierProvider<DataStorage>(
    create: (_) => DataStorage(),
    builder: (context, _) {
      return MyApp(
        idSelected: idSelected,
      );
    },
  ));
}

//ignore:must_be_immutable
class MyApp extends StatefulWidget {
  int idSelected;

  MyApp({super.key, required this.idSelected});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await ControllerOperation.readUser().then((value) {
        for (var element in value) {
          if (element.id == widget.idSelected) {
            context.read<DataStorage>().setUserSelected(element);
          }
        }
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'حاسبة عداد الكهرباء',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          centerTitle: true,
        ),
      ),
      initialRoute:
          widget.idSelected != 0 ? ViewAllScreen.roteName : ScreenView.roteName,
      routes: {
        ScreenView.roteName: (context) => const ScreenView(),
        StartScreen.roteName: (context) => const StartScreen(),
        ViewAllScreen.roteName: (context) => const ViewAllScreen(),
        HomePage.roteName: (context) => const HomePage(),
        RegisterPage.roteName: (context) => const RegisterPage(),
        ViewDataPage.roteName: (context) => const ViewDataPage(),
        SettingScreen.roteName: (context) => const SettingScreen(),
        SettingsUser.roteName: (context) => const SettingsUser(),
        HowUseApp.roteName: (context) => const HowUseApp(),
      },
      locale: const Locale('ar'),
    );
  }
}
