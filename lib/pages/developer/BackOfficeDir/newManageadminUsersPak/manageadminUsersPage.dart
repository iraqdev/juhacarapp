import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';

import 'package:flutter/material.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';
import 'addEditUserManagerPAk/mainAddEditUploadPage.dart';
import 'mainViewDataPAk/MainViewDataAndSearchPage.dart';
class NewManageAdminUsersPageGCES extends StatelessWidget {
  const NewManageAdminUsersPageGCES({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<ManageUsersAppAddEditBuffer_Provider>(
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
                  cart.viewMainAddEdit==0?
                  Expanded(
                      flex: 5,
                      child:  MainViewDataAndSearchPage())
                      :
                  // SizedBox(width: defaultPadding),
                  // if (!Responsive.isMobile(context))
                  //   SizedBox(width: defaultPadding),
                  // // On Mobile means if the screen is less than 850 we dont want to show it
                  // if (cart.viewMainAddEdit>0)
                    MainAddEditUploadPage(),
                ],
              );
          });

  }
}
