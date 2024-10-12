
import 'package:flutter/material.dart';

import 'stageViewAction.dart';
class MainActionPage extends StatelessWidget {
  const MainActionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      stageViewActoinPage();
    //   Container(
    //       height: 400,
    //   width: 600,
    //   margin: EdgeInsets.only(top: defaultPadding),
    //   padding: EdgeInsets.all(defaultPadding),
    //   decoration: BoxDecoration(
    //     border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
    //     borderRadius: const BorderRadius.all(
    //       Radius.circular(defaultPadding),
    //     ),
    //   ),
    //   child:
    //
    //       ListView(
    //         children: ListTile.divideTiles( //          <-- ListTile.divideTiles
    //             context: context,
    //             tiles: [
    //               ListTile(
    //                 title: Text('Horse'),
    //               ),
    //               ListTile(
    //                 title: Text('Cow'),
    //               ),
    //               ListTile(
    //                 title: Text('Camel'),
    //               ),
    //
    //             ]
    //         ).toList(),
    //       )
    // );
  }
}
