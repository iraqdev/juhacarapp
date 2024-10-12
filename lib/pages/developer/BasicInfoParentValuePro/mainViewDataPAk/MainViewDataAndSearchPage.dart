


import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import 'ListViewPage.dart';
class MainViewDataAndSearchATitlePropertyForAllAppModelPage extends StatelessWidget {
  const MainViewDataAndSearchATitlePropertyForAllAppModelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            // flex: 5,
            child: Column(
              children: [
                SizedBox(height: defaultPadding*2),
                // ATitlePropertyForAllAppModelManagertitle(),
                // SizedBox(height: defaultPadding),
                ListViewDataATitlePropertyForAllAppModelPage(),
              ],
            ),
          ),

        ],
      );
  }
}


