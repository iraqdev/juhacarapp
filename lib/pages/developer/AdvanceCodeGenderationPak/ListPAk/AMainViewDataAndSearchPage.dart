
import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import 'EAddFileAndSavePageTitle.dart';
import 'TabResult.dart';
class MainAddFileAndSaveGenerateTitle extends StatelessWidget {
  const MainAddFileAndSaveGenerateTitle({Key? key}) : super(key: key);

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
                // SizedBox(height: defaultPadding*2),
                SizedBox(
                    height:300,
                    child: EAddFileAndSavePageTitle()),
                SizedBox(height: defaultPadding),
                // SizedBox(
                //     height: MediaQuery.of(context).size.height/2,
                //     child: ListViewUserManagerPage()),
                TabResult(),
              ],
            ),
          ),

        ],
      );
  }
}
