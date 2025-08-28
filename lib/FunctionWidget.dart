import 'package:flutter/material.dart';
import 'constant.dart';

Padding titleApp(String title, Color color, {required bool isScreenView}) {
  return Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Text(
      title,
      style: TextStyle(
        fontFamily: isScreenView ? 'ArefRuqaa' : '',
        wordSpacing: 5,
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    ),
  );
}

Padding textApp(String title, Color color, double fontSize) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
    child: Text(
      title,
      textDirection: TextDirection.rtl,
      style: TextStyle(
          fontFamily: 'mohammedFont',
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.bold),
    ),
  );
}

SizedBox sizedButton({
  required BuildContext context,
  required String name,
  required Color color,
  required double btnWidth,
  required VoidCallback? onTap,
}) {
  return SizedBox(
    width: getMediaQueryWidth(context: context, value: btnWidth),
    height: getMediaQueryHeight(context: context, value: 40),
    child: TextButton(
      onPressed: onTap,
      style: ButtonStyle(
        alignment: Alignment.center,
        padding:
            const MaterialStatePropertyAll(EdgeInsets.only(bottom: 10, top: 5)),
        overlayColor: MaterialStatePropertyAll(
            name.contains('تأكيد') ? splashColor : overlayColor),
        elevation: const MaterialStatePropertyAll(8),
        backgroundColor: MaterialStatePropertyAll(color),
        foregroundColor: const MaterialStatePropertyAll(Colors.white),
        shape: MaterialStatePropertyAll(RoundedRectangleBorder(
          borderRadius: color == primaryColor2
              ? const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                  bottomLeft: Radius.circular(30),
                )
              : const BorderRadius.only(
                  topRight: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                  bottomLeft: Radius.circular(30),
                ),
        )),
      ),
      child: Text(
        name,
        textAlign: TextAlign.center,
        style: const TextStyle(
            fontFamily: 'MohammedFont',
            fontSize: 22,
            fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Widget textFieldForDialog({
  required TextEditingController controller,
  required String hintText,
  required String? massageError,
  required int maxLength,
  required TextInputType textType,
}) {
  return Padding(
    padding: const EdgeInsets.only(left: 15, right: 10),
    child: TextFormField(
      autofocus: true,
      cursorColor: primaryColor2,
      controller: controller,
      maxLength: maxLength,
      contextMenuBuilder: null,
      keyboardType: textType,
      textCapitalization: TextCapitalization.none,
      textDirection: TextDirection.rtl,
      mouseCursor: MouseCursor.uncontrolled,
      style: const TextStyle(
          decoration: TextDecoration.none,
          fontSize: 18,
          fontWeight: FontWeight.bold),
      decoration: InputDecoration(
          //to show error
          errorText: massageError,
          errorMaxLines: 2,
          counterStyle: const TextStyle(color: Colors.black),
          isCollapsed: true,
          contentPadding:
              const EdgeInsets.only(top: 15, bottom: 15, right: 10, left: 2),
          isDense: true,
          filled: true,
          hintText: hintText,
          fillColor: treeColor,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.white, width: 1)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.white, width: 1)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.white, width: 1)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.white, width: 1))),
    ),
  );
}

ElevatedButton btnClose(BuildContext context) {
  return ElevatedButton(
      onPressed: () => Navigator.pop(context),
      style: ButtonStyle(
        overlayColor: const MaterialStatePropertyAll(Colors.red),
        shape: const MaterialStatePropertyAll(
          RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          )),
        ),
        backgroundColor: MaterialStatePropertyAll(primaryColor1),
      ),
      child: textApp('الغاء', Colors.white, 25));
}
