import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'AddEditMainSupProperty/AddEditMainSubLink.dart';
// import 'AddEditMainSupProperty/OtherViewAddEditMainSubLink.dart';
class MainWorkStageSubLinkModelPage extends StatelessWidget {
  const MainWorkStageSubLinkModelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (cart.viewSubLinkModelAddEdit==0)
                  Expanded(
                      flex: 6,
                      child:     AddEditMainSubLink(),
                  ),

                  // // On Mobile means if the screen is less than 850 we dont want to show it
                  // if (cart.viewSubLinkModelAddEdit>0)
                  //   OtherViewAddEditMainSubLink(),
                ],
              );
          });

  }
}


