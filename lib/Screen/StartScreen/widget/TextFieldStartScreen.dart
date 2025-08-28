import 'package:flutter/material.dart';

import '../../../constant.dart';

class TextFeildStartScreen extends StatelessWidget {
  final int maxLength;
  final String nameTF;
  final String hintText;
  final IconData iconData;
  final ValueChanged<String>? onChanged;

  const TextFeildStartScreen({
    super.key,
    required this.maxLength,
    required this.nameTF,
    required this.hintText,
    required this.iconData,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: primaryColor2,
      onChanged: onChanged,
      restorationId: nameTF,
      maxLength: maxLength,
      contextMenuBuilder: null,
      keyboardType: maxLength <= 6 ? TextInputType.number : TextInputType.text,
      textCapitalization: TextCapitalization.none,
      textDirection: TextDirection.rtl,
      style: const TextStyle(
          decoration: TextDecoration.none,
          fontSize: 18,
          fontWeight: FontWeight.bold),
      decoration: InputDecoration(
          counterStyle: const TextStyle(color: Colors.white),
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
          prefixIcon: Icon(
            iconData,
            color: primaryColor2,
          ),
          filled: true,
          hintText: hintText,
          fillColor: treeColor,
          border: InputBorder.none,
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.white, width: 1)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.white, width: 1.5))),
    );
  }
}
