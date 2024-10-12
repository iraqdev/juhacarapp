import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'addEditDataPak/mainAddEditUploadPage.dart';
import 'mainViewDataPAk/MainViewDataAndSearchPage.dart';
class MainWorkStageSettingCategoriesModelPage extends StatelessWidget {
  const MainWorkStageSettingCategoriesModelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  if (cart.viewSettingCategoriesModelAddEdit==0)
                    Expanded(
                        flex: 6,
                        child:   MainViewDataAndSearchSettingCategoriesModelPage()),

                  // On Mobile means if the screen is less than 850 we dont want to show it
                  if (cart.viewSettingCategoriesModelAddEdit>0)
                    MainAddEditUploadSettingCategoriesModelPage(),
                ],
              );
          });

  }
}


