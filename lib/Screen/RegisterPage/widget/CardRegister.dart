import 'package:electric_clock/Model/Record.dart';

import 'package:flutter/material.dart';

import '../../../constant.dart';
import '../../ViewDataPage/ViewDataPage.dart';

//ignore:must_be_immutable
class CardRegister extends StatelessWidget {
  Record snapshot;

  CardRegister({Key? key, required this.snapshot}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Card(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadiusDirectional.only(
              topStart: Radius.circular(70),
              bottomEnd: Radius.circular(70),
              topEnd: Radius.circular(1)),
          side: BorderSide(color: Colors.blueGrey, width: 0.5)),
      margin: const EdgeInsets.only(bottom: 20, right: 25, left: 25),
      elevation: 10,
      shadowColor: overlayColor,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        hoverColor: treeColor,
        splashColor: treeColor,
        onTap: () {
          ScaffoldMessenger.of(context).removeCurrentSnackBar();

          Navigator.pushNamed(
            context,
            ViewDataPage.roteName,
            arguments: snapshot,
          );
        },
        child: SizedBox(
            width: double.infinity,
            height: getMediaQueryHeight(context: context, value: 100),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.max,
              children: [
                _text("شهر ${date[(snapshot.noMonth) - 1]}", Colors.black),
                _text(snapshot.dataAdded, Colors.black)
              ],
            )),
      ),
    );
  }

  Padding _text(String title, Color color) {
    // print(title.contains('-'));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Text(title,
          textDirection: TextDirection.rtl,
          style: TextStyle(
              fontFamily: 'ArefRuqaa',
              color: Colors.black,
              fontSize: title.contains('-') ? 19 : 23,
              shadows: const [
                BoxShadow(
                    color: primaryColor2,
                    offset: Offset(-0.5, 1.5),
                    blurStyle: BlurStyle.inner,
                    blurRadius: 8),
              ])),
    );
  }
}
