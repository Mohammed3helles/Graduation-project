import 'package:electric_clock/FunctionWidget.dart';
import 'package:electric_clock/Screen/HomeScreen/widget/ContainerBottomSheet.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:electric_clock/constant.dart';
import 'package:provider/provider.dart';

import '../../StateManagement/DataProvider.dart';
import 'constant.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);
  static const roteName = "HomePage page (main page)";

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  int countRecord = 0;
  String dateTimeToday = '';

  @override
  void initState() {
    //TODO: implement initState
    _controller.selection =
        TextSelection.collapsed(offset: _controller.text.length);
    DateTime today = DateTime.now();
    dateTimeToday = "${today.year}-${today.month}-${today.day}";

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: barForApp(ctx: context,title: 'حاسبة عداد الكهرباء'),
        body: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                width: getMediaQueryWidth(
                    context: context, value: double.infinity),
                height: getMediaQueryWidth(context: context, value: 350),
                child: Lottie.asset(
                  "assets/Image/electric.json",
                ),
              ),
              Card(
                margin: EdgeInsets.only(
                    bottom: getMediaQueryHeight(context: context, value: 60),
                    right: 30,
                    left: 30),
                elevation: 5,
                shadowColor: overlayColor,
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${context.watch<DataStorage>().userSelected.nUser}\t :',
                          style: const TextStyle(
                            fontFamily: 'ArefRuqaa',
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          )),
                      textApp(
                          'لحساب عداد الكهرباء أفتح الكاميرا'
                          ' وألتقط صورة وتأكد بانها تحتوي على رقم العداد فقط او من خلال لوحة المفاتيح.',
                          Colors.black,
                          25),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 60,
                width: getMediaQueryWidth(
                    context: context, value: double.infinity),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    buttonForMyApp(
                      context: context,
                      name: 'أفتح الكاميرا',
                      iconData: Icons.camera_alt,
                      onTap: () {
                        showModalBottomSheet(
                            barrierColor: Colors.black.withOpacity(0.3),
                            backgroundColor: Colors.transparent,
                            context: context,
                            isDismissible: false,
                            builder: (_) {
                              //to insert counter from camera and gallery
                              return ContainerBottomSheet(
                                controller: _controller,
                                ctx: context,
                              );
                            });
                      },
                    ),
                    VerticalDivider(
                      color: verticalDivider,
                      thickness: 0.8,
                      endIndent: 10,
                      indent: 10,
                    ),
                    buttonForMyApp(
                      context: context,
                      name: 'لوحة المفاتيح',
                      iconData: Icons.keyboard,
                      onTap: () async {
                        //to insert counter from keyboard
                        insertCounterFromKeyboard(
                          context: context,
                          controller: _controller,
                          timeForNow: dateTimeToday,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
