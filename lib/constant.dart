import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'FunctionWidget.dart';
import 'StateManagement/DataProvider.dart';
Color primaryColor1 = const Color(0xFF209052);
const Color primaryColor2 = Colors.green;
Color treeColor = const Color.fromRGBO(226, 240, 217, 1);
Color fontColorStartScreen = const Color(0xff434B89);
Color coinsColor = const Color(0xffF5BD21);
Color borderImage = const Color.fromRGBO(167, 167, 167, 1);
Color verticalDivider = const Color.fromRGBO(78, 145, 165, 0.5);
const Color overlayColor = Colors.blue;
Color splashColor = Colors.red.shade700;

List<String> date = [
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سيبتمبر',
  'أكتوبر',
  'نوفمير',
  'ديسمبر',
];

AppBar barForApp({required BuildContext ctx, required String title}) {
  DataStorage dataStorage = ctx.watch<DataStorage>();
  return AppBar(
    toolbarHeight: 70,
    elevation: 0,
    leading: const SizedBox(),
    backgroundColor: Colors.transparent,
    flexibleSpace: Container(
      decoration: BoxDecoration(
          borderRadius: dataStorage.centerRadiusBar
              ? const BorderRadius.only(
                  bottomRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20))
              : BorderRadius.only(
                  bottomLeft:
                      Radius.circular(dataStorage.reverseRadiusBar ? 70 : 0),
                  bottomRight:
                      Radius.circular(dataStorage.reverseRadiusBar ? 20 : 70)),
          color: primaryColor1),
    ),
    title: Text(
      title,
      style: const TextStyle(
          color: Colors.white,
          fontFamily: 'mohammedFont',
          fontSize: 35,
          fontWeight: FontWeight.bold,
          shadows: [
            BoxShadow(
              color: overlayColor,
              offset: Offset(-1, 3),
              blurRadius: 8,
            ),
            BoxShadow(
              color: Colors.black,
              offset: Offset(-1, 3),
              blurRadius: 8,
            ),
          ]),
    ),
  );
}

Widget buttonForMyApp({
  required BuildContext context,
  required String name,
  required IconData iconData,
  required VoidCallback? onTap,
}) {
  return ElevatedButton(
    onPressed: onTap,
    style: ButtonStyle(
      shadowColor: const MaterialStatePropertyAll(overlayColor),
      overlayColor: const MaterialStatePropertyAll(overlayColor),
      animationDuration: const Duration(minutes: 2),
      side: const MaterialStatePropertyAll(BorderSide(
        color: Colors.white,
        width: 0.8,
        strokeAlign: 12,
      )),
      foregroundColor: const MaterialStatePropertyAll(Colors.black),
      backgroundColor: MaterialStatePropertyAll(treeColor),
      elevation: const MaterialStatePropertyAll(8),
      shape: MaterialStateProperty.all(const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        bottomRight: Radius.circular(20),
        topLeft: Radius.circular(20),
      ))),
    ),
    child: SizedBox(
      width: getMediaQueryWidth(context: context, value: 100),
      child: ListTile(
        leading: Icon(
          iconData,
          color: primaryColor2,
          textDirection: TextDirection.ltr,
          size: 25,
        ),
        minVerticalPadding: 0,
        minLeadingWidth: 0,
        horizontalTitleGap: 2,
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(
          name,
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          textWidthBasis: TextWidthBasis.longestLine,
          style: TextStyle(
            fontFamily: 'mohammedFont',
            fontWeight: FontWeight.w700,
            fontSize: name.length >= 10 ? 20 : 24,
          ),
        ),
      ),
    ),
  );
}

//show snack bar for my app
void showSnackBar(BuildContext context, String title, IconData icon) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Colors.white,
    elevation: 15,
    margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 40),
    behavior: SnackBarBehavior.floating,
    duration: const Duration(milliseconds: 5500),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    dismissDirection: DismissDirection.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    clipBehavior: Clip.antiAliasWithSaveLayer,
    content: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      child: Row(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          textApp(title, Colors.black, 22),
          Icon(
            icon,
            color: primaryColor1,
            size: 28,
          ),
          // SizedBox(width: 10),
        ],
      ),
    ),
  ));
}

//to responsive according to different Screen size
double getMediaQueryHeight(
    {required BuildContext context, required num value}) {
  var size = MediaQuery.of(context).size;
  //TODO  Mention you Adobe Xd, Figma Height
  double xdHeight = 812;
  double percentage = (value / xdHeight * 100).roundToDouble() / 100;
  // log("height percentage : $percentage"); //for print
  return size.height * percentage;
}

double getMediaQueryWidth({required BuildContext context, required num value}) {
  var size = MediaQuery.of(context).size;
  //TODO Mention you Adobe Xd, Figma width
  double xdWidth = 375;
  double percentage = (value / xdWidth * 100).roundToDouble() / 100;
  // log("width percentage : $percentage"); //for print
  return size.width * percentage;
}


//to clear app cache for my app programmatically
Future<void> deleteCacheDirectory() async {
  final cacheDir = await getTemporaryDirectory();
  if (cacheDir.existsSync()) {
    cacheDir.deleteSync(recursive: true);
  }
}