import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:electric_clock/Model/ControllerOperation.dart';
import 'package:electric_clock/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Model/User.dart';
import '../../../StateManagement/DataProvider.dart';
import '../../../showMessageApp.dart';
import '../constant.dart';

class ListAnotherUser extends StatefulWidget {
  const ListAnotherUser({Key? key}) : super(key: key);

  @override
  State<ListAnotherUser> createState() => _ListAnotherUserState();
}

///this class is not used

class _ListAnotherUserState extends State<ListAnotherUser> {
  @override
  Widget build(BuildContext context) {
    DataStorage dataStorage = context.read<DataStorage>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleSetting("الحسابات الاخرة"),
        StreamBuilder(
          stream: ControllerOperation.readUser().asStream(),
          builder: (BuildContext context, AsyncSnapshot<List<User>> snapshot) {
            if (snapshot.hasData) {
              return ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    return snapshot.data![index].id !=
                            dataStorage.userSelected.id
                        ? listTile(
                            title: snapshot.data![index].nUser,
                            iconData: Icons.person_outline,
                            onTap: () async {
                              setState(() {
                                showMassageSuccessfullyOrWarning(
                                  context: context,
                                  typeDialog: DialogType.SUCCES,
                                  message:
                                      'تم تبديل الحساب من ${dataStorage.userSelected.nUser} الى ${snapshot.data![index].nUser}',
                                );
                                dataStorage
                                    .setUserSelected(snapshot.data![index]);
                              });
                              await dataStorage.setIdSharedPreferences(snapshot.data![index].id);
                            })
                        : const SizedBox();
                  });
            }
            return const CircularProgressIndicator(
              color: primaryColor2,
            );
          },
        ),
        const Divider(thickness: 10, height: 25),
      ],
    );
  }
}
