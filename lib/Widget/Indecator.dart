import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';

//ignore: must_be_immutable
class Indicator extends StatelessWidget {
  int index;
  int countPage;

  Indicator({Key? key, required this.index, required this.countPage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = countPage - 1; i >= 0; i--)
          _circular(index == i ? primaryColor2 : Colors.black87),
      ],
    );
  }

  Container _circular(Color color) {
    return Container(
      margin: const EdgeInsets.all(4),
      width: 11,
      height: 11,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(color: Colors.white, width: 1.5)),
    );
  }
}
