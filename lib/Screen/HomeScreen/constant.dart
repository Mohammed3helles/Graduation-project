import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:electric_clock/Model/Record.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:electric_clock/Model/ControllerOperation.dart';
import 'package:electric_clock/StateManagement/DataProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../constant.dart';
import '../../showMessageApp.dart';
import '../ViewDataPage/ViewDataPage.dart';

Container indicatorContainer() {
  return Container(
    width: 40,
    height: 5,
    margin: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
        color: primaryColor1, borderRadius: BorderRadius.circular(20)),
  );
}

void _actionOnClick(
    {required BuildContext context,
    required TextEditingController controller,
    required String timeForNow,
    required String? image,
    required String? imageCropped}) async {
 await context.read<DataStorage>().refreshRecord();


  String? imageConvertedString;
  String? imageCropperConvertedString;
  DataStorage dataStorage = context.read<DataStorage>();
  List<String> listError = [
    'القيم يجب ألا تقل عن 6 ارقام مثال : "000500"',
    'القيمة الجديدة يجب ان تكون أكبر من القيمة القديمة = ${dataStorage.userSelected.pvMeter}',
    'القيمة الجديدة فارغة!',
  ];
  String letter = controller.text.replaceAll(RegExp(r'[0-9]'), '');
  // String number = controller.text.replaceAll(RegExp(r'[a-zA-Z]+'), '');

  if (controller.text == '') {
    dataStorage.setMessageError(listError[2]);
  } else if (controller.text.contains(RegExp(r'[a-zA-Z]+'))) {
    dataStorage.setMessageError("استبدل هذاالحرف -$letter- بالرقم المناسب!");
  } else if (!(controller.text.contains('.') | controller.text.contains('-'))) {
    if (controller.text.length < 6) {
      dataStorage.setMessageError(listError[0]);
    } else if ((dataStorage.userSelected.pvMeter >=
        int.parse(controller.text))) {
      dataStorage.setMessageError(listError[1]);
    } else {
      dataStorage.calculateCounterValue(controller.text);

      //to convert image to string to store in database
      if (image != null && imageCropped != null) {
        dataStorage.imageIsConverted = true;
        imageConvertedString = await convertImageToStringToSaveInDb(image);
        imageCropperConvertedString =
            await convertImageToStringToSaveInDb(imageCropped);
      }
      await ControllerOperation.insertRecord(Record(
        id: await dataStorage.getIdRecord(),
        noMonth: DateTime.now().month,
        consumption:
            dataStorage.resultCalculationCounter['consumption']!.toInt(),
        dataAdded: timeForNow,
        fPrice: dataStorage.resultCalculationCounter['finalPrice']!.toDouble(),
        oldReading: dataStorage.userSelected.pvMeter,
        newReading: int.tryParse(controller.text) ?? 0,
        userId: dataStorage.userSelected.id,
        image: imageConvertedString,
        imageCropper: imageCropperConvertedString,
      ));
      await ControllerOperation.readRecord().then((value) {
        Navigator.pushReplacementNamed(
          context,
          ViewDataPage.roteName,
          arguments: value.last,
        );
      });
      dataStorage.imageIsConverted = false;
      dataStorage.userSelected.pvMeter = int.tryParse(controller.text) ?? 0;
      dataStorage.setUserSelected(dataStorage.userSelected);
      controller.clear();
    }
  }
}

//to insert
insertCounterFromKeyboard({
  required BuildContext context,
  required TextEditingController controller,
  required String timeForNow,
}) async {
  showMassageToEditeData(
    context: context,
    title: 'ادخل قيمة العداد',
    hintText: "القيمة : xxx-xxx",
    maxLength: 6,
    typeDialog: DialogType.NO_HEADER,
    animType: AnimType.TOPSLIDE,
    controller: controller,
    textType: TextInputType.number,
    onAgree: () => _actionOnClick(
        context: context,
        controller: controller,
        timeForNow: timeForNow,
        image: null,
        imageCropped: null),
  );
}

String image='';
// to insert data from camera and gallery
Future insertCounterFromCameraAndGallery({
  required BuildContext context,
  required TextEditingController controller,
  required ImageSource source,
  required String timeForNow,
}) async {
  Navigator.pop(context);
  showCircularProgressIndicator(context);
  final pickedImage = await ImagePicker().pickImage(
    source: source,
    imageQuality: 50,
  );


  if (context.mounted) {
    Navigator.pop(context);
  }

  if (pickedImage != null) {
    image=pickedImage.path;
    try {
      CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
        aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9,
        ],
        // aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        maxWidth: 40,
        compressQuality: 50,
        compressFormat: ImageCompressFormat.jpg,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'قص قيمة العداد',
            toolbarColor: primaryColor2,
            toolbarWidgetColor: Colors.white,
            backgroundColor: treeColor,
            activeControlsWidgetColor: primaryColor2,
            cropGridColor: Colors.white24,
            initAspectRatio: CropAspectRatioPreset.original,
            cropFrameStrokeWidth: 5,
            showCropGrid: true,
            hideBottomControls: false,
            lockAspectRatio: false,
          ),
        ],
      );
      if (croppedFile != null) {
        //after convert image to text i set text Converted to
        // this method to execute operation
        String imageReading = await getRecognisedText(croppedFile);
        imageReading=imageReading.replaceAll(' ', '');
        imageReading=imageReading.replaceAll('.', '');
        imageReading=imageReading.replaceAll('I', '1');
        imageReading=imageReading.replaceAll('Z', '3');
        imageReading=imageReading.replaceAll('Y', '4');
        controller.text = imageReading;
        if (context.mounted) {
          showMessageToConfirmReadingAndSaveImage(
            context: context,
            controller: controller,
            imageCropper: croppedFile.path,
            onAgree: () async => _actionOnClick(
              context: context,
              controller: controller,
              timeForNow: timeForNow,
              image: pickedImage.path,
              imageCropped: croppedFile.path,
            ),
          );
        }
      }
    } catch (e) {
      log('this error appear when cropped image : $e');
    }
  }
}

//this function to extract text from image
Future<String> getRecognisedText(CroppedFile file) async {
  final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
  final RecognizedText recognizedText =
      await textRecognizer.processImage(InputImage.fromFilePath(file.path));
  return recognizedText.text;
}

//this function convert image to String to be able Storage in database
Future<String?> convertImageToStringToSaveInDb(String imagePath) async {
  File imageFile;
  Uint8List bytes;
  String? image64;
  if (imagePath.isNotEmpty) {
    imageFile = await compress(File(imagePath));
    bytes = File(imageFile.path).readAsBytesSync();
    image64 = base64Encode(bytes);
  }
  return image64;
}

//this code to compress image from 3758947 bytes to 78492
Future compress(File imageFile) async {
  var result = await FlutterImageCompress.compressAndGetFile(
    imageFile.absolute.path,
    "${imageFile.path}counterElectric.jpg",
    quality: 10,
  );
  return File(result!.path);
}
