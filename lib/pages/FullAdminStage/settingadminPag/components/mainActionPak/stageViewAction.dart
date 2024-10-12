import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import 'setting_Actoin_card.dart';

class stageViewActoinPage extends StatelessWidget {
  const stageViewActoinPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    return
      Container(
        height: _size.width<630? 650: 400,
        width: 600,
        margin: EdgeInsets.only(top: defaultPadding),
    padding: EdgeInsets.all(defaultPadding),
    decoration: BoxDecoration(
    border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
    borderRadius: const BorderRadius.all(
    Radius.circular(defaultPadding),
    ),
    ),
    child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // SettingActionCard(
          //   svgSrc: "assets/webimg/icons/Documents.svg",
          //   iconsettingData: Icons.language,
          //   title: "App Lang",
          //   amountOfFiles: "1.3GB",
          //   indexActoin: 1,
          // ),
          SettingActionCard(
            svgSrc: "assets/images/juhaCarHidText.svg",
            iconsettingData: Icons.lock,
            title: "Change Password",
            amountOfFiles: "15.3GB",
            indexActoin: 2,
          ),
          // SettingActionCard(
          //   svgSrc: "assets/webimg/icons/folder.svg",
          //   iconsettingData: Icons.color_lens,
          //   title: "Change theme",
          //   amountOfFiles: "1.3GB",
          //   indexActoin: 3,
          // ),
          // SettingActionCard(
          //   svgSrc: "assets/webimg/icons/unknown.svg",
          //   iconsettingData: Icons.notification_important,
          //   title: "Notifaction setting",
          //   amountOfFiles: "1.3GB",
          //   indexActoin: 4,
          // ),
          SettingActionCard(
            svgSrc: "assets/images/juhaCarHidText.svg",
            iconsettingData: Icons.exit_to_app,
            title: "SignOut",
            amountOfFiles: "1.3GB",
            indexActoin: 50,
          ),

        ]))
     ;
  }
}
