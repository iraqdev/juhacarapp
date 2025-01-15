import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'AddEditSupProperty/SupAddEditPage.dart';
import 'addEditDataPak/mainAddEditUploadPage.dart';
import 'mainViewDataPAk/MainViewDataAndSearchPage.dart';
class MainWorkStageATitlePropertyForAllAppModelPage extends StatelessWidget {
  const MainWorkStageATitlePropertyForAllAppModelPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  if (cart.viewATitlePropertyForAllAppModelAddEdit==0)
                    Expanded(
                        flex: 6,
                        child:   MainViewDataAndSearchATitlePropertyForAllAppModelPage()
                    ),

                  // On Mobile means if the screen is less than 850 we dont want to show it
                  if (cart.viewATitlePropertyForAllAppModelAddEdit>0 && cart.viewATitlePropertyForAllAppModelAddEdit<3)
                    MainAddEditUploadATitlePropertyForAllAppModelPage(),
                  if(cart.viewATitlePropertyForAllAppModelAddEdit==3)
                   ListSubAddEditPage(),//اضافة مواصفات
                  //  uploadFileCSVWid()//
                  // if(cart.viewATitlePropertyForAllAppModelAddEdit==4)
                  //   ListSubAddEditPage()//اعادة ترتيب
                ],
              );
          });

  }
}


