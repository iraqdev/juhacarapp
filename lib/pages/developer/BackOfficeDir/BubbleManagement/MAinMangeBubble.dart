import 'package:flutter/material.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:provider/provider.dart';

import 'AddEditBubble.dart';
import 'ListBubble.dart';

class MAinMangeBubble extends StatefulWidget {
  const MAinMangeBubble({super.key});

  @override
  State<MAinMangeBubble> createState() => _MAinMangeBubbleState();
}

class _MAinMangeBubbleState extends State<MAinMangeBubble> {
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
                  cart.viewBubbleItemModelAddEdit==0?
                  Expanded(
                      flex: 5,
                      child:  ListBubbleItem())
                      :
                  Expanded(
                      flex: 1,
                      child: MainAddEditBubbleItemModelPage())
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
