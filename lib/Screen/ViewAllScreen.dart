
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import '../Screen/RegisterPage/RegisterPage.dart';
import '../constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../StateManagement/DataProvider.dart';
import 'HomeScreen/HomePage.dart';
import 'SettingsScreen/settingScreen.dart';

class ViewAllScreen extends StatefulWidget {
  static const roteName = 'main page for all pages';

  const ViewAllScreen({Key? key}) : super(key: key);

  @override
  State<ViewAllScreen> createState() => _ViewAllScreenState();
}

class _ViewAllScreenState extends State<ViewAllScreen> {
  int currentIndex = 1;
  final _screen = const [
    RegisterPage(),
    HomePage(),
    SettingScreen(),
  ];

  @override
  void initState() {
    // TODO: implement initState
    context.read<DataStorage>().refreshRecord();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: _screen
            .asMap()
            .map((index, screen) => MapEntry(
                index,
                Offstage(
                  offstage: currentIndex != index,
                  child: screen,
                )))
            .values
            .toList(),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context)
            .copyWith(iconTheme: const IconThemeData(color: Colors.white)),
        child: CurvedNavigationBar(
          index: currentIndex,
          height: 60,
          buttonBackgroundColor: coinsColor,
          backgroundColor: Colors.transparent,
          color: primaryColor1,
          animationCurve: Curves.bounceOut,
          items: [
            tooltip(),
            const Icon(Icons.home, size: 30),
            const Icon(Icons.settings, size: 30),
          ],
          onTap: (index) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();
            setState(() {
              DataStorage dataStorage = context.read<DataStorage>();
              currentIndex = index;
              switch (index) {
                case 0:
                  dataStorage.changeRadiusBar(false, true);
                  break;
                case 1:
                  dataStorage.changeRadiusBar(true, false);
                  break;
                case 2:
                  dataStorage.changeRadiusBar(false, false);
                  break;
              }
            });
          },
        ),
      ),
    );
  }

  Tooltip tooltip() {
    return Tooltip(
        verticalOffset: 30,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Colors.black45,
            border: Border.all(
                color: Colors.white,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside)),
        message:
            "عدد القراءات : ${context.watch<DataStorage>().listRecordLength}",
        child: const Icon(Icons.chrome_reader_mode_rounded, size: 30));
  }
}
