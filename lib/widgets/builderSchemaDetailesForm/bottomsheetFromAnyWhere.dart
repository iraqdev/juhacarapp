import 'package:flutter/material.dart';

Future displayBottemSheetFromANyWhere(
    BuildContext context, String titleBottem, Widget widgetchild,
    [bool havetitle = true]) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return Container(
        height: MediaQuery.of(context).size.height - 200,
        padding: EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              havetitle == true
                  ? SizedBox(
                      height: 40,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              titleBottem,
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),
                    )
                  : SizedBox.shrink(),

              //AutoComWithBottomSheetCus(
              Expanded(
                child: widgetchild,
              )
            ],
          ),
        ),
      );
    },
  );
}
