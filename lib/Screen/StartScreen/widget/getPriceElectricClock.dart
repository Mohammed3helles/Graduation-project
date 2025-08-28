
import 'package:flutter/material.dart';

import '../../../FunctionWidget.dart';
import '../../../constant.dart';

//ignore: must_be_immutable
class GetPriceElectricClock extends StatelessWidget {
   double selectedPrice;
   ValueChanged<double?> onChanged;

   GetPriceElectricClock({super.key, required this.selectedPrice,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SizedBox(
        width: getMediaQueryWidth(
            context: context, value: MediaQuery.of(context).size.width),
        child: DropdownButtonHideUnderline(
          child: Container(
            constraints: const BoxConstraints(minHeight: 62),
            // width: deviceSize.width,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1),
              borderRadius: const BorderRadius.all(Radius.circular(25)),
              color: treeColor,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Icon(
                    Icons.monetization_on,
                    color: primaryColor2,
                  ),
                ),
                SizedBox(
                  // margin:const EdgeInsets.only(left: 23),
                  width: getMediaQueryWidth(context: context, value: 260),
                  child: DropdownButton(
                      alignment: Alignment.center,
                      menuMaxHeight:
                          getMediaQueryHeight(context: context, value: 250),
                      isExpanded: true,
                      value: selectedPrice,
                      iconEnabledColor: primaryColor2,
                      isDense: true,
                      padding: EdgeInsets.zero,
                      borderRadius: BorderRadius.circular(10),
                      elevation: 8,
                      items: List<double>.generate(20, (i) => i / 2 + 0.5)
                          .map((value) => DropdownMenuItem(
                              alignment: Alignment.center,
                              value: value,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  textDirection: TextDirection.rtl,
                                  children: [
                                    textApp("سعر الكيلو وات", Colors.black, 24),
                                    textApp("$value شيكل ", Colors.black, 24),
                                  ],
                                ),
                              )))
                          .toList(),
                    onChanged: onChanged,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
