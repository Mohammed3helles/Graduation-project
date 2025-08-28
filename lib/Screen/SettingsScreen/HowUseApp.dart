
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:electric_clock/FunctionWidget.dart';
import 'package:electric_clock/Screen/HomeScreen/constant.dart';
import 'package:electric_clock/constant.dart';
import 'package:electric_clock/image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class HowUseApp extends StatefulWidget {
  const HowUseApp({Key? key}) : super(key: key);
  static const roteName = 'how use this app';

  @override
  State<HowUseApp> createState() => _HowUseAppState();
}

class _HowUseAppState extends State<HowUseApp> {

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: barForApp(ctx: context,title: 'كيفية الاستخدام'),
        body: SingleChildScrollView(
          padding: EdgeInsets.only(
              left: 10,
              right: 10,
              top: getMediaQueryHeight(context: context, value: 90),
              bottom: getMediaQueryHeight(context: context, value: 80)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,
            children: [
              titleApp('أهم التعليمات التي يجب معرفتها؟', overlayColor,isScreenView: false),
              textApp(
                  'بعد الانتهاء من تسجيل الدخول كمستخدم جديد , كل عداد كهرباء يحتاج مستخدم جديد (حساب خاص) وانت تستطيع إضافة عدد لا محدود من المستخدمين .',
                  Colors.black,
                  23),
              titleApp('كيفية قراءة عداد الكهرباء', overlayColor,isScreenView:false),
              textApp(
                  'هناك طريقتين لقراءة عداد الكهرباء : \n', Colors.black, 22),
              textApp('الطريقة الاولى :\n', primaryColor1, 22),
              textApp(
                  'القراءة من خلال ادخال قيمة عداد الكهرباء وتعتبر ابسط طريقة.',
                  Colors.black,
                  22),
              const SizedBox(width: double.infinity),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                child: Image.asset('assets/Image/read.png'),
              ),
              textApp('الطريقة الثانية :\n', primaryColor1, 22),
              textApp(
                'القراءة من خلال تصورير عداد الكهرباء او أختيار صورة من الاستوديو وتحديد فقط محتوى القيمة كما في الصورة التالية:',
                Colors.black,
                23,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Image.asset('assets/Image/readCamera.jpg'),
              ),
              textApp(
                  'في هذه الخاصية تعتمد على الذكاء الاصطناعي لقراءة الصور لذالك عند قص الصورة يجب التأكد من عدم وجود كلمات او ارقام غير مطلوبة مثل الارقام اسفل التحديد بالاعلى وتمتاز هذه الطريقة بحفظ الصورة التي قمت بألتقاطها .',
                  Colors.black,
                  23),
              titleApp('!! تنبيه', Colors.red,isScreenView: false),
              textApp(
                  'يرجى عدم قراءة اكثر من عداد على نفس المستخدم لان العملية الحسابية تعتمد على القراءة السابقة والجديدة لكل عداد على حدا ',
                  Colors.black,
                  23),
              const SizedBox(height: 30),
              textApp('للمزيد من التفاصيل : ', Colors.red, 18),
        //      textApp(context.read<DataStorage>().showImage.toString(),Colors.black,25),

              InkWell(
                  onTap: () async {
                    final Uri url = Uri.parse('https://t.me/mohammedRhelles');
                    if (!await launchUrl(url,
                        mode: LaunchMode.externalApplication)) {
                      throw 'Can not launch url $url';
                    }

                  },
                  child: textApp(
                      'يمكنك التواص معنا عبر التلغرام.. ', primaryColor2, 20)),
              convertStringToImage(image),
              Image.memory(base64Decode(imageLength)),


            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: primaryColor1,
          onPressed: () => Navigator.pop(context),
          isExtended: true,
          elevation: 10,
          tooltip: 'رجوع',
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: const BorderSide(color: Colors.white, width: 1.5)),
          child: const Icon(
            Icons.arrow_circle_right_outlined,
            size: 35,
          ),
        ),
      ),
    );
  }

}
void printFullText(String text) {
  final pattern = RegExp('.{1,800}');
  pattern.allMatches(text).forEach((element) => debugPrint(element.group(0)));
}
Image convertStringToImage(String image) {

  String imageT=base64UrlEncode(File(image).readAsBytesSync());
  print(imageT.length);
  printFullText('=====================>$image<========================');
  return Image.memory(
      base64Decode(imageT),
      fit: BoxFit.cover

  );
}