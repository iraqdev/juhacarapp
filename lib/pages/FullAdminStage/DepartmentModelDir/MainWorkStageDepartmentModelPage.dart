import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'addEditDataPak/mainAddEditUploadPage.dart';
import 'mainViewDataPAk/MainViewDataAndSearchPage.dart';
class MainWorkStageSettingDepartmentModelPage extends StatelessWidget {
  const MainWorkStageSettingDepartmentModelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  if (cart.viewSettingDepartmentModelAddEdit==0)
                    Expanded(
                        flex: 6,
                        child:   MainViewDataAndSearchSettingDepartmentModelPage()),

                  // On Mobile means if the screen is less than 850 we dont want to show it
                  if (cart.viewSettingDepartmentModelAddEdit>0)
                    MainAddEditUploadSettingDepartmentModelPage(),
                ],
              );
          });

  }
}


