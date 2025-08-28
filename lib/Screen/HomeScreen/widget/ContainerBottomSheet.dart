
import 'package:electric_clock/FunctionWidget.dart';
import 'package:flutter/material.dart';
import 'package:electric_clock/constant.dart';
import 'package:image_picker/image_picker.dart';

import '../constant.dart';

//ignore:must_be_immutable
class ContainerBottomSheet extends StatelessWidget {
  final TextEditingController controller;
  final BuildContext ctx;

  const ContainerBottomSheet(
      {super.key, required this.controller, required this.ctx});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      height: getMediaQueryHeight(context: context, value: 300),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        border: Border.all(
            width: 0.5,
            color: primaryColor1,
            strokeAlign: BorderSide.strokeAlignCenter),
      ),
      child: Column(
        children: [
          indicatorContainer(),
          btnSizedBox(ctx, 'أفتح الكاميرا', Icons.camera_alt),
          const Padding(
            padding: EdgeInsets.only(top: 10, right: 40, left: 40),
            child: Divider(thickness: 2),
          ),
          btnSizedBox(ctx, 'أفتح الاستوديو', Icons.image),
          Container(
            margin: const EdgeInsets.only(top: 30, right: 20, left: 20),
            width: getMediaQueryWidth(context: context, value: double.infinity),
            height: getMediaQueryHeight(context: context, value: 50),
            child: btnClose(context),
          ),
        ],
      ),
    );
  }

  SizedBox btnSizedBox(BuildContext context, String title, IconData icon) {
    return SizedBox(
      width: getMediaQueryWidth(context: context, value: double.infinity),
      height: getMediaQueryHeight(context: context, value: 70),
      child: Card(
        margin: const EdgeInsets.only(top: 10, right: 20, left: 20),
        color: Colors.white,
        elevation: 12,
        semanticContainer: false,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(20),
        )),
        child: InkWell(
          splashColor: overlayColor,
          overlayColor: const MaterialStatePropertyAll(overlayColor),
          onTap: () {
            DateTime today = DateTime.now();
            if (icon == Icons.camera_alt) {
              insertCounterFromCameraAndGallery(
                  context: context,
                  source: ImageSource.camera,
                  timeForNow: "${today.year}-${today.month}-${today.day}",
                  controller: controller);
            } else {
              insertCounterFromCameraAndGallery(
                  context: context,
                  source: ImageSource.gallery,
                  timeForNow: "${today.year}-${today.month}-${today.day}",
                  controller: controller);
            }
          },
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
          ),
          child: ListTile(
            iconColor: primaryColor1,
            leading: Icon(icon),
            title: textApp(title, Colors.black, 24),
          ),
        ),
      ),
    );
  }
}
