
import 'package:flutter/material.dart';
import '../../../../constants.dart';
import 'headersettingpak/headersettingPage.dart';

class settingAdminListGC extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "اعدادات شخصية",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: defaultPadding),

          HeaderSettingPage(),//Ma
          // MainActionPage(),

        ],
      ),
    );
  }
}
