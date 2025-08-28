import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

import '../../FunctionWidget.dart';
import '../../constant.dart';

Material listTile({
  required String title,
  required IconData iconData,
  required GestureTapCallback? onTap,
}) {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      splashColor: treeColor,
      onTap: onTap,
      child: ListTile(
        dense: true,
        iconColor: Colors.white,
        contentPadding: const EdgeInsets.only(right: 20),
        title: Text(
          title,
          textDirection: TextDirection.rtl,
          style: const TextStyle(
              fontFamily: 'mohammedFont',
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.w500,
              height: 0.2),
        ),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(width: 0.5, color: primaryColor2)),
          child: Icon(
            iconData,
            color: coinsColor,
            size: 25,
            textDirection: TextDirection.ltr,
          ),
        ),
        trailing: const Padding(
          padding: EdgeInsets.only(left: 10),
        ),
        subtitle: const Padding(
          padding: EdgeInsets.only(top: 5),
          child: Divider(thickness: 1),
        ),
      ),
    ),
  );
}

Padding titleSetting(String title) {
  return Padding(
    padding: const EdgeInsets.only(top: 20, right: 20),
    child: Text(
      title,
      style: const TextStyle(
          fontFamily: 'ArefRuqaa',
          color: Colors.black,
          fontSize: 23,
          shadows: [
            BoxShadow(
                color: primaryColor2,
                offset: Offset(-0.5, 1.5),
                blurStyle: BlurStyle.inner,
                blurRadius: 8),
          ]),
    ),
  );
}

Future showResultMonth(
    {required BuildContext context,
    required Map<String, dynamic> monthData,
    required double priceClock}) {
  return AwesomeDialog(
          context: context,
          dialogType: DialogType.NO_HEADER,
          animType: AnimType.RIGHSLIDE,
          title: 'الناتج الكلي لهذا شهر',
          body: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListTile(
                  dense: true,
                  iconColor: primaryColor2,
                  contentPadding: const EdgeInsets.only(right: 5),
                  horizontalTitleGap: 0,
                  title: textApp('الناتج الكلي لهذا شهر :', Colors.black, 23),
                  trailing: const Icon(
                    Icons.insert_chart,
                    size: 35,
                  ),
                ),
                _showData(
                    context: context,
                    title: 'قيمة الاستهلاك :',
                    value: monthData['sumValue'].toString(),
                    subtitle: 'كيلو وات/ساعة'),
                _showData(
                    context: context,
                    title: 'سعر الساعة :',
                    value: priceClock.toString(),
                    subtitle: 'شيكل \t \t' '\t\t\t\t'),
                _showData(
                    context: context,
                    title: 'السعر الكلي :',
                    value: monthData['sumPrice'].toStringAsFixed(1).toString(),
                    subtitle: 'شيكل \t \t' '\t\t\t\t'),
              ],
            ),
          ),
          onDissmissCallback: (type) {
            debugPrint('Dialog Dismiss from callback $type');
          },
          btnOkText: 'إلغاء',
          btnOkColor: primaryColor2,
          btnOkOnPress: () {})
      .show();
}

Padding _showData(
    {required BuildContext context,
    required String title,
    required String value,
    required String subtitle}) {
  return Padding(
    padding: const EdgeInsets.only(
      top: 10,
    ),
    child: Row(
      textDirection: TextDirection.ltr,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        textApp(subtitle, Colors.black, 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          width: getMediaQueryWidth(context: context, value: 75),
          height: getMediaQueryHeight(context: context, value: 30),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderImage, width: 2.5),
          ),
          child: Center(child: textApp(value, Colors.white, 23)),
        ),
        textApp(title, Colors.black, 20),
      ],
    ),
  );
}
