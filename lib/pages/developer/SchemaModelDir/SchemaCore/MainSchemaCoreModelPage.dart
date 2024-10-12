import 'package:juhacar/pages/developer/SchemaModelDir/SchemaCore/addEditDataPak/mainAddEditUploadPage.dart';
import 'package:juhacar/pages/developer/SchemaModelDir/SchemaCore/mainViewDataPAk/MainViewDataAndSearchPage.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class MainSchemaCoreModelPage extends StatelessWidget {
  const MainSchemaCoreModelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  if (cart.viewSettingSchemaModelAddEdit==0)
                    Expanded(
                        flex: 6,
                        child:   MainViewDataAndSearchSettingSchemaModelPage()),
                  if (cart.viewSettingSchemaModelAddEdit>0)
                    Expanded(
                        flex: 6,
                        child:   MainAddEditUploadSettingSchemaModelPage(),),
                  // On Mobile means if the screen is less than 850 we dont want to show it


                ],
              );
          });

  }
}


