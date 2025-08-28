
import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:electric_clock/StateManagement/DataProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'FunctionWidget.dart';
 import 'constant.dart';

Future showMassageSuccessfullyOrWarning({
  required BuildContext context,
  required DialogType typeDialog,
  required String message,
}) async {
  AwesomeDialog(
    context: context,
    dialogType: typeDialog,
    animType: AnimType.RIGHSLIDE,
    useRootNavigator: true,
    desc: message,
    descTextStyle: const TextStyle(
      fontFamily: 'MohammedFont',
      color: Colors.black,
      fontSize: 25,
      shadows: [BoxShadow(color: primaryColor2, offset:  Offset(-0.5, 1))],
      fontWeight: FontWeight.bold,
    ),
    autoHide: const Duration(seconds: 3),
  ).show();
}

Future showMassageWarningToCheckValue({
  required BuildContext context,
  required String message,
  required String btnOkText,
  required String btnCancelText,
  required DialogType typeDialog,
  required String isThereNumberInMessage,
  required VoidCallback? onAgree,
}) async {
  return AwesomeDialog(
    context: context,
    dialogType: typeDialog,
    animType: AnimType.TOPSLIDE,
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
    dismissOnTouchOutside: false,
    body: Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Text.rich(
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          maxLines: 3,
          softWrap: true,
          TextSpan(children: [
            TextSpan(
                text: '$message\t',
                style:  TextStyle(
                  fontFamily: 'MohammedFont',
                  color: Colors.black,
                  fontSize: 25,
                  shadows: [
                    BoxShadow(color:coinsColor, offset:const Offset(-0.5, 1))
                  ],
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(
                    spellOut: false,
                    text: isThereNumberInMessage,
                    style: const TextStyle(
                        color: primaryColor2,
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500),
                  ),
                ])
          ])),
    ),
    btnCancel:  sizedButton(
            context: context,
            name: 'تأكيد',
            btnWidth: 80,
            onTap: onAgree,
            color: primaryColor2),

    btnOk: sizedButton(
                context: context,
                name: 'رجوع',
                btnWidth: 80,
                onTap: () => Navigator.of(context).pop(false),
                color: borderImage),

  ).show();
}

Future showMassageToEditeData({
  required BuildContext context,
  required String title,
  required String hintText,
  required int maxLength,
  required DialogType typeDialog,
  required AnimType animType,
  required TextEditingController controller,
  required TextInputType textType,
  required VoidCallback onAgree,

}) async {
  bool showError = false;
  return AwesomeDialog(
    context: context,
    dialogType: typeDialog,
    animType: animType,
    padding: const EdgeInsets.only(top: 0, right: 15, left: 15, bottom: 5),
    dismissOnTouchOutside: false,
    body: Directionality(
      textDirection: TextDirection.rtl,
      child: StatefulBuilder(builder: (context, setState) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Icon(
                      Icons.insert_chart,
                      color: primaryColor1,
                      size: 35,
                    ),
                    const SizedBox(width: 10),
                    textApp(title, Colors.black, 23),
                  ],
                ),
              ),

              textFieldForDialog(
                controller: controller,
                hintText: hintText,
                massageError:
                    showError ? context.watch<DataStorage>().messageError : null,
                maxLength: maxLength,
                textType: textType,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  sizedButton(
                    context: context,
                    name: 'رجوع',
                    btnWidth: 100,
                    color: borderImage,
                    onTap: () {
                      Navigator.of(context).pop(false);
                      controller.clear();
                      showError = false;
                    },
                  ),
                  const SizedBox(width: 10),
                  sizedButton(
                    context: context,
                    name: 'تأكيد',
                    btnWidth: 100,
                    color: primaryColor2,
                    onTap: () {
                      if (controller.text == '') {
                        setState(() {
                          showError = true;
                        });
                      }
                      if (textType == TextInputType.number) {
                        int newReading = int.tryParse(controller.text) ?? 0;
                        if (context.read<DataStorage>().userSelected.pvMeter >= newReading) {
                          setState(() {
                            showError = true;
                          });
                        }
                      }
                      onAgree();
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    ),
  ).show();
}

//to edite price counter
Future showMassageToEditePriceClock({
  required BuildContext context,
  required String title,
  required Function(double) onChanged,
}) async {
  return AwesomeDialog(
    context: context,
    dialogType: DialogType.INFO,
    animType: AnimType.LEFTSLIDE,
    padding: const EdgeInsets.only(top: 0, right: 5, left: 5),
    isDense: false,
    dismissOnTouchOutside: true,
    body: Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Row(
              children: [
                Icon(
                  Icons.insert_chart,
                  color: primaryColor1,
                  size: 35,
                ),
                const SizedBox(width: 10),
                textApp(title, Colors.black, 23),
              ],
            ),
          ),
          SizedBox(
            height: getMediaQueryHeight(context: context, value: 260),
            child: NotificationListener<OverscrollIndicatorNotification>(
              onNotification: (overscroll) {
                overscroll.disallowIndicator();
                return true;
              },
              child: ListView(
                padding: EdgeInsets.zero,
                children: List<double>.generate(20, (i) => i / 2 + 0.5)
                    .map((value) => Padding(
                          padding: EdgeInsets.zero,
                          child: Card(
                            elevation: 4,
                            borderOnForeground: true,
                            margin: const EdgeInsets.all(4),
                            child: InkWell(
                             splashColor: primaryColor2,
                              onTap:() {
                               onChanged(value);
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  textDirection: TextDirection.rtl,
                                  children: [
                                    textApp("سعر الكيلو وات", Colors.black, 24),
                                    textApp("$value شيكل ", Colors.black, 24),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    ),
    btnCancelOnPress: () {},
    btnCancelText: 'الغاء',
    btnCancelColor: primaryColor2,
  ).show();
}

Future showCircularProgressIndicator(BuildContext context) {
  return showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.75),
      barrierDismissible: false,
      builder: (_) => Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child:const Center(child: CircularProgressIndicator(color: primaryColor2)),
            ),
          ));
}
Future showImageReading(BuildContext context,Widget showIMage){
  return   showDialog(context: context,
      barrierDismissible: false,
      barrierColor: Colors.black87,
      builder: (_){
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin:const EdgeInsets.all(10),
                padding:const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
                width: getMediaQueryWidth(context: context, value: double.infinity),
                // height: getMediaQueryHeight(context: context, value: 510),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                  border: Border.all(
                      width: 0.5,
                      color: primaryColor1,
                      strokeAlign: BorderSide.strokeAlignCenter),
                ),
                child:Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                        padding:const EdgeInsets.symmetric(vertical: 10),
                        child: textApp('صورة القراءة',primaryColor2, 30)),

                    InteractiveViewer(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: ClipRRect(
                            borderRadius:  BorderRadius.circular(10),
                            child: showIMage),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 10, right: 40, left: 40),
                width: getMediaQueryWidth(context: context, value: double.infinity),
                height: getMediaQueryHeight(context: context, value: 50),
                child: btnClose(context),
              ),
            ],
          ),
        );
      });
}
//This message is to verify the value converted from image to text
showMessageToConfirmReadingAndSaveImage({
  required BuildContext context,
  required TextEditingController controller,
  required VoidCallback onAgree,
  required String? imageCropper,
}) {

  bool showError = false;
  return AwesomeDialog(
    context: context,
    dialogType: DialogType.NO_HEADER,
    animType: AnimType.TOPSLIDE,
    // padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
    padding: const EdgeInsets.only(top: 0, right: 15, left: 15, bottom: 5),
    dismissOnTouchOutside: false,
    body: Directionality(
      textDirection: TextDirection.rtl,
      child: StatefulBuilder(builder: (context, setState) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          // height: getMediaQueryHeight(context: context, value: 180),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.insert_chart,
                          color: primaryColor1,
                          size: 35,
                        ),
                        const SizedBox(width: 10),
                        textApp('تأكيد القراءة', Colors.black, 23),
                      ],
                    ),
                    Container(
                      width: getMediaQueryWidth(context: context, value: 220),
                      height: getMediaQueryHeight(context: context, value: 80),
                      padding: const EdgeInsets.all(0.8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white, width: 2.5),
                      ),
                      child: Image.file(File(imageCropper.toString()),
                      width: getMediaQueryWidth(context: context, value: 200),
                        height: 80,
                      ),
                    )
                  ],
                ),
              ),
              textFieldForDialog(
                controller: controller,
                hintText: 'خطأ في قراءة الصورة',
                massageError: showError ? context.watch<DataStorage>().messageError : null,
                maxLength: 6,
                textType: TextInputType.number,
              ),
             context.watch<DataStorage>().imageIsConverted?const CircularProgressIndicator(color: primaryColor2):Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  sizedButton(
                    context: context,
                    name: 'رجوع',
                    btnWidth: 100,
                    color: Colors.grey,
                    onTap: () {
                      Navigator.of(context).pop(false);
                      controller.clear();
                      showError = false;
                    },
                  ),
                  const SizedBox(width: 10),
                  sizedButton(
                    context: context,
                    name: 'تأكيد',
                    btnWidth: 100,
                    color: primaryColor2,
                    onTap: () {
                      if (controller.text == '') {
                        setState(() {
                          showError = true;
                        });
                      }
                        int newReading = int.tryParse(controller.text) ?? 0;
                        if (context.read<DataStorage>().userSelected.pvMeter >= newReading) {
                          setState(() {
                            showError = true;
                          });

                      }
                      onAgree();
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    ),
  ).show();
}

