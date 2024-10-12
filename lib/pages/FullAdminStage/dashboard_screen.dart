

import 'package:juhacar/pages/FullAdminStage/SchemaModelDir/MainWorkStageSchemaModelPage.dart';
import 'package:juhacar/pages/developer/ActivitiesModelDir/MainWorkStageActivitiesModelPage.dart';
import 'package:juhacar/pages/developer/CateguraiesModelDir/MainWorkStageCateguraiesModelPage.dart';
import 'package:juhacar/pages/developer/DepartmentModelDir/MainWorkStageDepartmentModelPage.dart';
import 'package:juhacar/pages/developer/HierarchyProView/MainHierarchyProView.dart';
import 'package:juhacar/pages/developer/OperationModelDir/MainWorkStageOperationModelPage.dart';
import 'package:juhacar/provider/IndexSideMenuWeb_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ManageUserPAk/MainUserPage.dart';
import 'BasicInfoParentValuePro/MainWorkStageATitlePropertyForAllAppModelPage.dart';
import 'SubLinkManagment/MainWorkStageSubLinkModelPage.dart';
import 'headerpak/header.dart';
import 'settingadminPag/settingadminpage.dart';


class DashboardScreen extends StatelessWidget {

  // var pageselect =
  // [
  //  StageAllWidgetDashbord()
  // ,ManageAdminOrganizationsPage()
  // ,ManageAdminUsersPage()
  // ,ManageAdminFileAndSaveGeneratePage()
  // ,ManageAdminNotiPage()
  // ,SettingAdminAage()
  // ];


  Widget switchCase (int ind){

    switch (ind){
      // case 10: return MainReportBankPage();
      case 30: return   MainUserPage();
      case 50: return MainWorkStageATitlePropertyForAllAppModelPage();
      case 51: return MainHierarchyProView();
      case 52: return MainWorkStageSubLinkModelPage();
//supply and demand
      case 53: return MainWorkStageSettingOperationModelPage();
      case 56: return MainWorkStageSettingActivitiesModelPage();
      case 54: return MainWorkStageSettingDepartmentModelPage();
      case 55: return MainWorkStageSettingCategoriesModelPage();

      case 57: return MainWorkStageSettingSchemaModelPage();


      case 100: return SettingAdminAageGCES();

      default: return MainUserPage();//StageAllWidgetDashbord();

    }

  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        // padding: EdgeInsets.all(defaultPadding),
        child: Column(
          children: [
            HeaderCBI(),
            // SizedBox(height: defaultPadding/4),
            Consumer<IndexSideMenuWebProvider>(
              builder: (context, cart, child) {
                return switchCase(cart.index_Menu);//[];
              },
            ),


          ],
        ),
      ),
    );
  }
}
