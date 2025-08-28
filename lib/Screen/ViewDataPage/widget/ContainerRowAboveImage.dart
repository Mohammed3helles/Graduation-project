import 'package:flutter/material.dart';

import '../../../constant.dart';
//ignore: must_be_immutable
class ContainerRowAboveImage extends StatelessWidget {
  int num1;
  int num2;
  int num3;
  int num4;
  int num5;
  int num6;

  ContainerRowAboveImage(
      {Key? key,  required this.num1,
      required this.num2,
      required this.num3,
      required this.num4,
      required this.num5,
      required this.num6,
      }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Size deviceSize = MediaQuery.of(context).size;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 3),
          width: deviceSize.width * 0.085,
          height: deviceSize.height * 0.05,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.red, width: 2),
          ),
          child: Center(
            child: _text("$num6", Colors.red),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          width: deviceSize.width * 0.40,
          height: deviceSize.height * 0.05,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderImage, width: 2),
          ),
          child: IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              textDirection: TextDirection.ltr,
              children: [
                _row('$num1'),
                _row('$num2'),
                _row('$num3'),
                _row('$num4'),
                 Text(
                  '$num5',
                  style:const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _row(String name) {
    return name != ''
        ? Row(
            textDirection: TextDirection.rtl,
            children: [
              VerticalDivider(
                color: borderImage,
                thickness: 1,
              ),
              _text(name, Colors.white),
            ],
          )
        : const SizedBox();
  }

  Padding _text(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Text(
        title,
        textDirection: TextDirection.ltr,
        style: TextStyle(
            color: color,
            fontSize: title.length <= 2 ? 22 : 18,
            fontWeight: FontWeight.bold),
      ),
    );
  }
}
