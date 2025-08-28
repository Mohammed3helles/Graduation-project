import 'dart:convert';

import 'package:flutter/material.dart';

 import '../../../constant.dart';
import '../../../showMessageApp.dart';


//ignore: must_be_immutable
class ShowImageReading extends StatelessWidget {
   String? image;
  String? imageCropper;

  ShowImageReading({super.key, required this.image,required this.imageCropper});


  @override
  Widget build(BuildContext context) {
     // print('show image passing for me======================${image!.length}=======================${imageCropper!.length}');
    return image != 'null'||imageCropper!='null'
        ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.max,
                children: [
                  const Text(
                    ':  صورة القراءة الجديدة',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                        fontFamily: 'mohammedFont',
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.bold),
                  ),
                  InkWell(
                   onTap: (){
                    showImageReading(context,convertStringToImage(image.toString()));
                   },
                    child: Container(
                      width: getMediaQueryWidth(context: context, value: 200),
                      height: getMediaQueryHeight(context: context, value: 50),
                      padding: const EdgeInsets.all(0.8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: primaryColor2, width: 2.5),
                      ),
                      child: image!.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              clipBehavior: Clip.antiAlias,
                              child: convertStringToImage(imageCropper.toString()),
                            )
                          : const SizedBox(),
                    ),
                  ),
                ],
              )
        : const SizedBox();
  }

  Image convertStringToImage(String image) {
    return Image.memory(
      base64Decode(image),
       fit: BoxFit.cover

    );
  }
}
