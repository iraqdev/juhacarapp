import 'package:flutter/material.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:provider/provider.dart';

import 'BOStores.dart';
import 'MainAddEditStoreItemModelPage.dart';
import 'MainListAllStore.dart';
 
class MAinMangeStore extends StatefulWidget {
  const MAinMangeStore({super.key});

  @override
  State<MAinMangeStore> createState() => _MAinMangeStoreState();
}

class _MAinMangeStoreState extends State<MAinMangeStore> {
  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Responsive.isDesktop(context) ==true?
                  // Expanded(
                  //     flex: 5,
                  //     child:  MainViewDataAndSearchPage())
                  //
                  //     :
                  cart.viewStoresModelAddEdit==0?
                  Expanded(
                      flex: 5,
                      child:  BOStoresScreen())
                      :
                  Expanded(
                      flex: 1,
                      child: MainAddEditStoreItemModelPage())
                  // SizedBox(width: defaultPadding),
                  // if (!Responsive.isMobile(context))
                  //   SizedBox(width: defaultPadding),
                  // // On Mobile means if the screen is less than 850 we dont want to show it
                  // if (cart.viewMainAddEdit>0)
                  ,
                ],
              );
          });

  }
}
