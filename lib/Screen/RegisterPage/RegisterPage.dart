import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:electric_clock/FunctionWidget.dart';
import 'package:electric_clock/Model/Record.dart';
import 'package:electric_clock/Screen/RegisterPage/widget/CardRegister.dart';
import 'package:electric_clock/Screen/SettingsScreen/HowUseApp.dart';
import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Model/ControllerOperation.dart';
import '../../StateManagement/DataProvider.dart';
import '../../showMessageApp.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);
  static const roteName = "Register Page";

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _controller = TextEditingController();

  List<String> errorText = [
    'القيمة الجديدة فارغة!',
    'القيمة الجديدة اقل من القديمة!',
    'القيمة التي ادخلتها تحتوي على . او -!',
  ];

  // Future<List<Record>> get _futureBuilder async {
  //   ///if happen any problem will occur because of the provider
  //   List<Record> listRecord=
  //    await ControllerOperation.readRecordPerUser(
  //       Provider.of<DataStorage>(context).userSelected.id);
  //   setState(() {
  //     context.read<DataStorage>().listRecordLength=listRecord.length;
  //   });
  //   return listRecord;
  // }
  @override
  void initState() {
    // TODO: implement initState
    ControllerOperation.readRecordPerUser(
        context.read<DataStorage>().userSelected.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {


    print('reg ${context.read<DataStorage>().listRecordLength} 😯');

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: barForApp(ctx: context, title: "سجل القراءات"),
        body: context.read<DataStorage>().listRecordLength <=1
            ?  Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                     width: 20,
                     height: 20,
                      decoration:BoxDecoration(

                      ),
                    ),
                    Text(
                      'سجل القراءات فارغ حالياً 😴😴',
                      style: TextStyle(fontSize: 19),
                    ),
                    Text('يمكنك تجربة حساب عداد الكهراء.'),
                  ],
                ),
              )
            : NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (overscroll) {
                  overscroll.disallowIndicator();
                  return true;
                },
                child: FutureBuilder(
                    future: ControllerOperation.readRecordPerUser(
                        Provider.of<DataStorage>(context).userSelected.id),
                    builder: (context, AsyncSnapshot<List<Record>> snapshot) {
                      if (snapshot.hasData) {
                        return SingleChildScrollView(
                          reverse: false,
                          child: ListView.builder(
                            padding:
                                const EdgeInsets.only(top: 100, bottom: 50),
                            itemCount: snapshot.data!.length,
                            reverse: true,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Hero(
                                tag: snapshot.data![index].id,
                                transitionOnUserGestures: true,
                                child: Dismissible(
                                  key: ValueKey<int>(snapshot.data![index].id),
                                  resizeDuration: const Duration(seconds: 4),
                                  movementDuration: const Duration(seconds: 4),
                                  behavior: HitTestBehavior.translucent,
                                  confirmDismiss:
                                      (DismissDirection direction) async {
                                    if (direction ==
                                        DismissDirection.startToEnd) {
                                      await deleteItemRecord(
                                          snapshot.data![index]);
                                    }
                                    if (direction ==
                                        DismissDirection.endToStart) {
                                      updateItemRecord(snapshot.data![index]);
                                    }
                                    context.read<DataStorage>().refreshRecord();
                                  },
                                  background: Container(
                                    color: Colors.red,
                                    padding: const EdgeInsets.only(right: 15),
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: ListTile(
                                        horizontalTitleGap: 0,
                                        leading: const Icon(
                                          Icons.delete,
                                          size: 35,
                                          color: Colors.white,
                                        ),
                                        title: textApp('حذف', Colors.white, 25),
                                      ),
                                    ),
                                  ),
                                  secondaryBackground: Container(
                                    color: Colors.green,
                                    padding: const EdgeInsets.only(left: 15),
                                    child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          textDirection: TextDirection.ltr,
                                          children: [
                                            const Icon(
                                              Icons.edit,
                                              size: 35,
                                              color: Colors.white,
                                            ),
                                            textApp('تعديل', Colors.white, 25),
                                          ],
                                        )),
                                  ),
                                  child: CardRegister(
                                      snapshot: snapshot.data![index]),
                                ),
                              );
                            },
                          ),
                        );
                      }
                      return const Center(
                        child: CircularProgressIndicator(
                          color: primaryColor2,
                        ),
                      );
                    }),
              ),
      ),
    );
  }

  Future deleteItemRecord(Record record) async {
    final shouldDismiss = await showMassageWarningToCheckValue(
      context: context,
      message: 'هل تريد حزف قراءة شهر ${date[(record.noMonth) - 1]}؟؟ ',
      btnOkText: 'تأكيد',
      btnCancelText: 'تراجع',
      isThereNumberInMessage: '',
      typeDialog: DialogType.WARNING,
      onAgree: () async {
        Navigator.of(context).pop(true); // Confirm dismiss
        await ControllerOperation.deleteRecord(deleteID: record.id);
      },
    );
    if (shouldDismiss) {
      setState(() {
        showSnackBar(context, 'تم حذف هذا الشهر بنجاح!', Icons.delete);
      });
    }
    return shouldDismiss;
  }

  Future updateItemRecord(Record record) async {
    final dataStorage = context.read<DataStorage>();
    int newReading = 0;
    _controller.text = record.newReading.toString();
    final shouldDismiss = await showMassageToEditeData(
        context: context,
        title: 'هل تريد تعديل هذه القراءة ؟',
        hintText: ' القراءة الجديدة   :',
        maxLength: 6,
        typeDialog: DialogType.INFO_REVERSED,
        animType: AnimType.LEFTSLIDE,
        controller: _controller,
        textType: TextInputType.number,
        onAgree: () async {
          //to covert controller.text to int
          newReading = int.tryParse(_controller.text.toString()) ?? 1;
          if (_controller.text == '') {
            dataStorage.setMessageError(errorText[0]);
          } else if (record.oldReading >= newReading) {
            dataStorage.setMessageError(errorText[1]);
          } else if ((_controller.text.contains('.') |
              _controller.text.contains('-'))) {
            dataStorage.setMessageError(errorText[2]);
          } else {
            //to edite operation calculate Counter value
            dataStorage.editeCalculateCounterValue(
                _controller.text, record.oldReading);
            //after update Record add update to database
            await ControllerOperation.updateItemRecordForUser(
              updateID: record.id,
              newReading: newReading,
              consumption:
                  dataStorage.resultCalculationCounter['consumption']!.toInt(),
              fPrice: dataStorage.resultCalculationCounter['finalPrice']!
                  .toDouble(),
            );
            record.newReading = newReading;
            //update primary value meter
            dataStorage.userSelected.pvMeter = newReading;
            dataStorage.setUserSelected(dataStorage.userSelected);
            //after update primary value meter add update to database
            // dataStorage.fetchUserSelected(dataStorage.firstUserSelected);
            _controller.clear();
            setState(() {
              Navigator.of(context).pop(true);
            });
          }
        });
    if (shouldDismiss) {
      setState(() {
        showSnackBar(context, 'تم تحديث هذا الشهر بنجاح!', Icons.update);
      });
    }
    return shouldDismiss;
  }
}
