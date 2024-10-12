
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'AddEditHierar/AddEditHieraricalViewListAddEdit.dart';
import 'AddEditHierar/OtherViewHieraricalListPage.dart';

class MainHierarchyProView extends StatelessWidget {
  const MainHierarchyProView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  if (cart.viewHierarchyPropertyModelAddEdit==0)
                    AddEditHieraricalViewList(),
                    // Expanded(
                    //     flex: 6,
                    //     child:

                    // ),
                  //
                  // // On Mobile means if the screen is less than 850 we dont want to show it
                  if (cart.viewHierarchyPropertyModelAddEdit>0 && cart.viewHierarchyPropertyModelAddEdit<3)
                  // Expanded(
                  //     flex: 6,
                  //     child:
                      OtherViewHieraricalListPage(),
                  // ),

                  // if(cart.viewATitlePropertyForAllAppModelAddEdit==3)
                  // //  uploadFileCSVWid()//

                ],
              );
          });

  }
}


