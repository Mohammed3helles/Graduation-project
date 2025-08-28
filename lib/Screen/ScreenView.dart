import 'package:electric_clock/Widget/Indecator.dart';
import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';

import '../FunctionWidget.dart';
import 'StartScreen/StartScreen.dart';

class ScreenView extends StatefulWidget {
  const ScreenView({Key? key}) : super(key: key);
  static const roteName = 'Page view';

  @override
  State<ScreenView> createState() => _ScreenViewState();
}

class _ScreenViewState extends State<ScreenView> {
  int currentIndex = 0;
  final PageController _controller = PageController(initialPage: 0);
  final List<Map<String, String>> screen = [
    {
      'image': "assets/Image/image.jpg",
      'title': "مرحبا بك في قارئ عداد الكهرباء الذكي !",
      'desc':
          "هنا تستطيع التعامل مع عدادك الحكومية والتجارية بكل سهولة كل ماعليك هو ادخال اسم العداد الحكومي او التجاري وإدخال قراءة العداد الحالية."
    },
    {
      'image': "assets/Image/imageCalculator.png",
      'title': "حساب كمية أستهلاك الكهرباء ! ",
      'desc':
          "من خلال إدخالك لقيمة عدادك تستطيع معرفة كمية استهلاكك للكهرباء خلال هذه الشهر او الاسبوع حسب وقت إدخالك لقيمة العداد.",
    },
    {
      'image': "assets/Image/imagePrice1.jpg",
      'title': "معرفة سعر كمية الكهرباء المستهلكة ! ",
      'desc':
          "يمكنك معرفة سعر الكهرباء المستهلكة سواء كانت حكومية او تجارية ( الماتور ) من خلال تحديد سعر الساعة وذالك عند تسجيل دخولك لهذا العداد.  ",
    },
    {
      'image': "assets/Image/imageLamp.jpg",
      'title': "يمكنك الان قراءة عدادك بسهولة !",
      'desc':
          "بعد مرور فترة زمنية قدرها أسبوع أو شهر يكمنك إدخال القيمة الجديدة لمعرفة كمية الكهرباء المستهلكة وسعرها كما يمكنك الاحتفاظ بصورة لقراءة العدداد ",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            PageView.builder(
                controller: _controller,
                reverse: true,
                itemCount: screen.length,
                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 50),
                        height: getMediaQueryHeight(
                            context: context,
                            value: MediaQuery.of(context).size.height * 0.5),
                        child: Image.asset(screen[index]['image'].toString()),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: titleApp(screen[index]['title'].toString(),
                                  primaryColor2,
                                  isScreenView: true)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: textApp(screen[index]['desc'].toString(),
                                fontColorStartScreen, 25),
                          ),
                        ],
                      ),
                    ],
                  );
                }),
            Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: Indicator(
                        countPage: screen.length,
                        index: currentIndex,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      width: getMediaQueryWidth(context: context, value: 300),
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            currentIndex++;
                          });
                          if (currentIndex == 4) {
                            Navigator.pushNamedAndRemoveUntil(context,
                                StartScreen.roteName, (route) => false);
                            currentIndex = 0;
                          }

                          if (_controller.hasClients) {
                            _controller.animateToPage(currentIndex,
                                duration: const Duration(milliseconds: 800),
                                curve: Curves.bounceOut);
                          }
                        },
                        style: ButtonStyle(
                          shadowColor:
                              const MaterialStatePropertyAll(overlayColor),
                          overlayColor:
                              const MaterialStatePropertyAll(overlayColor),
                          animationDuration: const Duration(minutes: 2),
                          side: const MaterialStatePropertyAll(BorderSide(
                            color: Colors.white,
                            width: 0.8,
                            // strokeAlign: StrokeAlign.inside,
                          )),
                          backgroundColor:
                              const MaterialStatePropertyAll(primaryColor2),
                          elevation: const MaterialStatePropertyAll(5),
                          shape: MaterialStateProperty.all(
                              const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(20),
                            topLeft: Radius.circular(20),
                          ))),
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.not_started_outlined,
                            color: Colors.white,
                            size: 35,
                          ),
                          minVerticalPadding: 17,
                          minLeadingWidth: 20,
                          dense: true,
                          titleAlignment: ListTileTitleAlignment.center,
                          contentPadding: const EdgeInsets.only(left: 20),
                          title: Center(
                              child: textApp(
                                  currentIndex == 3 ? 'دخول' : 'التالي',
                                  Colors.white,
                                  25)),
                        ),
                      ),
                    ),
                    InkWell(
                      radius: 20,
                      splashColor: primaryColor2,
                      onTap: () {
                        setState(() {
                          currentIndex = 3;
                          _controller.animateToPage(3,
                              duration: const Duration(milliseconds: 1000),
                              curve: Curves.easeInCubic);
                        });
                      },
                      child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: textApp('تخطى', primaryColor1, 25)),
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }

  Padding textApp(String title, Color color, double fontSize) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
      child: Text(
        title,
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        style: TextStyle(
            fontFamily: 'mohammedFont',
            color: color,
            fontSize: fontSize,
            fontWeight: FontWeight.bold),
      ),
    );
  }
}
