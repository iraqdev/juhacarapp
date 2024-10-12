import 'package:flutter/material.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:provider/provider.dart';

import 'AddEditBanner.dart';
import 'ListBanner.dart';

class MAinMangeBanner extends StatefulWidget {
  const MAinMangeBanner({super.key});

  @override
  State<MAinMangeBanner> createState() => _MAinMangeBannerState();
}

class _MAinMangeBannerState extends State<MAinMangeBanner> {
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
                  cart.viewBannerItemModelAddEdit==0?
                  Expanded(
                      flex: 5,
                      child:  ListBannerItem())
                      :
                  Expanded(
                      flex: 1,
                      child: MainAddEditBannerItemModelPage())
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
