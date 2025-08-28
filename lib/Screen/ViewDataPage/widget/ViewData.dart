import 'package:flutter/material.dart';

import '../../../constant.dart';


//ignore: must_be_immutable
class ViewDataWidget extends StatelessWidget {
  String title;
  String value;
  String subtitle;

  ViewDataWidget(
      {super.key,
      required this.title,
      required this.value,
      required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 10,
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _text(subtitle, Colors.black),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            width: getMediaQueryWidth(context: context, value: 100),
            height: getMediaQueryHeight(context: context, value: 38),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderImage, width: 2.5),
            ),
            child: Center(child: _text(value, Colors.white)),
          ),
          _text(title, Colors.black)
        ],
      ),
    );
  }

  Padding _text(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Text(
        title,
        textDirection: TextDirection.ltr,
        style: TextStyle(
            fontFamily: 'mohammedFont',
            color: color,
            fontSize: title.length <= 2 ? 30 : 25,
            fontWeight: FontWeight.bold),
      ),
    );
  }
}
