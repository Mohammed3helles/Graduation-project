import 'package:flutter/material.dart';
//ignore: must_be_immutable
class Logo extends StatelessWidget {
  String title;

  Logo({required this.title});

  @override
  Widget build(BuildContext context) {
    final Size deviceSize = MediaQuery.of(context).size;
    return SizedBox(
      height: deviceSize.height * 0.21,
      child: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                alignment: AlignmentDirectional.center,
                image: AssetImage("assets/Image/counterClock.png"),
              ),
            ),
            padding: EdgeInsets.zero,
          ),
          Align(
            alignment: const Alignment(0, 1.2),
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontFamily: "ArefRuqaa",
                fontSize: deviceSize.height * 0.038,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.normal,
                shadows: const [
                  BoxShadow(
                      color: Colors.black,
                      offset: Offset(-3, 3),
                      blurRadius: 5,
                      blurStyle: BlurStyle.solid),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
