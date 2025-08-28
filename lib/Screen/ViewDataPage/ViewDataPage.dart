import 'package:electric_clock/Model/Record.dart';
import 'package:electric_clock/Screen/ViewDataPage/widget/ContainerRowAboveImage.dart';
import 'package:electric_clock/Screen/ViewDataPage/widget/ShowIMageReading.dart';
import 'package:electric_clock/Screen/ViewDataPage/widget/ViewData.dart';
import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';

class ViewDataPage extends StatefulWidget {
  const ViewDataPage({Key? key}) : super(key: key);
  static const roteName = "View Data Page";

  @override
  State<ViewDataPage> createState() => _ViewDataPageState();
}

class _ViewDataPageState extends State<ViewDataPage> {
  dependOnInheritedElement() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  @override
  Widget build(BuildContext context) {
    Record mapData = ModalRoute.of(context)!.settings.arguments as Record;
    int oldReadingToContainerImage =
        int.tryParse(mapData.newReading.toString()) ?? 00;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: barForApp(ctx: context,title: " ناتج شهر ${date[(mapData.noMonth) - 1]}"),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: getMediaQueryHeight(context: context, value: MediaQuery.of(context).size.height*0.45),
                child: Stack(
                  children: [
                    Hero(
                      tag: mapData.id,
                      transitionOnUserGestures: true,
                      child: Image.asset(
                        "assets/Image/counterClocke.png",
                        width: double.infinity,
                        fit: BoxFit.contain,
                        isAntiAlias: true,
                        alignment: Alignment.bottomRight,
                      ),
                    ),
                    Positioned(
                        right: getMediaQueryWidth(context: context, value: 100),
                        top: getMediaQueryHeight(context: context, value: 120),
                        child: ContainerRowAboveImage(
                          num1: oldReadingToContainerImage ~/ 100000,
                          num2: (oldReadingToContainerImage ~/ 10000) % 10,
                          num3: (oldReadingToContainerImage ~/ 1000) % 10,
                          num4: (oldReadingToContainerImage ~/ 100) % 10,
                          num5: (oldReadingToContainerImage ~/ 10) % 10,
                          num6: oldReadingToContainerImage % 10,
                        )),
                  ],
                ),
              ),
              // Text(dataStore.dataRegister[dataStore.numberPage].readCamera),
              Column(
                children: [
                  ShowImageReading(
                    image: mapData.image,
                    imageCropper: mapData.imageCropper,
                  ),
                  ViewDataWidget(
                    title: ':  القيمة السابقة',
                    value:
                        ((int.tryParse(mapData.oldReading.toString()) ?? 0) ~/
                                10)
                            .toString(),
                    subtitle: 'كيلو وات/ساعة',
                  ),
                  ViewDataWidget(
                    title: ": قيمة الاستهلاك",
                    value: mapData.consumption.toString(),
                    subtitle: 'كيلو وات/ساعة',
                  ),
                  ViewDataWidget(
                    title: ": السعر",
                    value: mapData.fPrice.toString(),
                    subtitle: "شيكل",
                  ),
                  ViewDataWidget(
                      title: ": التاريخ",
                      value: mapData.dataAdded.toString(),
                      subtitle: "ميلادي"),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: buttonForMyApp(
                      context: context,
                      name: 'حفظ',
                      iconData: Icons.save,
                      onTap: () {
                        try {} catch (e) {
                          //nothing to do
                        } finally {
                          Navigator.pop(context);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
