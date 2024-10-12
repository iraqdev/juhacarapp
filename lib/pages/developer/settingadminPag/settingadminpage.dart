
import 'package:flutter/material.dart';

import 'components/settingAdminList.dart';
class SettingAdminAageGCES extends StatelessWidget {
  const SettingAdminAageGCES({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child:
        Column(
              children: [
               settingAdminListGC()
              ],
            ),
          ),



      ],
    );
  }
}
