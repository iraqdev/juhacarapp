import 'package:juhacar/model/otherClass/OtherRoleJuhacarModel.dart';
import 'package:juhacar/pages/developer/ActivitiesModelDir/MainWorkStageActivitiesModelPage.dart';
import 'package:juhacar/pages/developer/BackOfficeDir/ZFullSearchForFeedBackDir/FullSearchForFeedBackPage.dart';
import 'package:juhacar/pages/developer/CateguraiesModelDir/MainWorkStageCateguraiesModelPage.dart';
import 'package:juhacar/pages/developer/DepartmentModelDir/MainWorkStageDepartmentModelPage.dart';
import 'package:juhacar/pages/developer/HierarchyProView/MainHierarchyProView.dart';
import 'package:juhacar/pages/developer/OperationModelDir/MainWorkStageOperationModelPage.dart';
import 'package:juhacar/pages/developer/SchemaModelDir/SchemaASK/MainSchemaASKModelPage.dart';
import 'package:juhacar/pages/developer/SchemaModelDir/SchemaCore/MainSchemaCoreModelPage.dart';
import 'package:juhacar/provider/IndexSideMenuWeb_provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'AdvanceCodeGenderationPak/MainGenerateFileDash.dart';
import 'BackOfficeDir/AskOfficeDir/MainAskManagement.dart';
import 'BackOfficeDir/Dashbord/dashbordStage.dart';
import 'BackOfficeDir/MobiSender/MobiSenderPage.dart';
import 'BackOfficeDir/ReelsOfficeDir/ManageReelsMain.dart';
import 'BackOfficeDir/BannerManagement/MAinMangeBanner.dart';
import 'BackOfficeDir/BubbleManagement/MAinMangeBubble.dart';
import 'BackOfficeDir/CoreManagement/MainCoreManagement.dart';
import 'BackOfficeDir/StoreMAnagementDir/StoreMapPage.dart';
import 'ManageUserPAk/MainUserPage.dart';
import 'BasicInfoParentValuePro/MainWorkStageATitlePropertyForAllAppModelPage.dart';
import 'BackOfficeDir/StoreMAnagementDir/BOStores.dart';
import 'SubLinkManagment/MainWorkStageSubLinkModelPage.dart';
import 'headerpak/header.dart';
import 'BackOfficeDir/newManageadminUsersPak/manageadminUsersPage.dart';
import 'settingadminPag/settingadminpage.dart';

class DashboardScreen extends StatelessWidget {
  // Helper function to check if the user has access to a specific role
  bool hasRole(String role, List<OtherRoleJuhacarModel>? otherRoleJuhacar) {
    return otherRoleJuhacar?.any((item) => item.role == role && item.status) ??
        false;
  }

  // Modify the switch case to include role checks
  Widget switchCase(int ind, MyUsersApp_Provider userProvider) {
    var otherRoleJuhacar = userProvider.userApp.otherRoleJuhacar;

    switch (ind) {
      case 4:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('FeedBack', otherRoleJuhacar)) {
          return FullSearchForFeedBackPage();
        }
      case 10:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('DashBord', otherRoleJuhacar)) {
          return dashbordStage();
        }
        break;
      case 320:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('ManageUsers', otherRoleJuhacar)) {
          return NewManageAdminUsersPageGCES();
        }
        break;
      case 331:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('manageStores', otherRoleJuhacar)) {
          return BOStoresScreen();
        }
        break;
      case 332:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('ManageStores', otherRoleJuhacar)) {
          return StoreMapPage();
        }
        break;
      case 340:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('ManageAsks', otherRoleJuhacar)) {
          return MainAskManagement();
        }
        break;
      case 350:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('ManageCores', otherRoleJuhacar)) {
          return MainCoreManagement();
        }
        break;
      case 360:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('ManageReels', otherRoleJuhacar)) {
          return MaangaeReelsAdmin();
        }
        break;
      case 370:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('ManageBanners', otherRoleJuhacar)) {
          return MAinMangeBanner();
        }
        break;
      case 380:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('ManageBubbles', otherRoleJuhacar)) {
          return MAinMangeBubble();
        }
        break;
      case 390:
        if (hasRole('developer', otherRoleJuhacar) ||
            hasRole('BackOffice', otherRoleJuhacar) ||
            hasRole('MobiSender', otherRoleJuhacar)) {
          return MobiSenderpage();
        }
        break;
      //Mobisenderpage
      // Other cases where you can check roles as required
      case 40:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainAdvanceCodeGenerationPAge();
        }
        break;
      case 50:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainWorkStageATitlePropertyForAllAppModelPage();
        }
        break;
      case 51:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainHierarchyProView();
        }
        break;
      case 52:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainWorkStageSubLinkModelPage();
        }
        break;
      case 53:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainWorkStageSettingOperationModelPage();
        }
        break;
      case 54:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainWorkStageSettingDepartmentModelPage();
        }
        break;
      case 55:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainWorkStageSettingCategoriesModelPage();
        }
        break;
      case 56:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainWorkStageSettingActivitiesModelPage();
        }
        break;
      case 60:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainSchemaCoreModelPage();
        }
        break;
      case 61:
        if (hasRole('developer', otherRoleJuhacar)) {
          return MainSchemaASKModelPage();
        }
        break;
      case 100:
        if (hasRole('developer', otherRoleJuhacar)) {
          return SettingAdminAageGCES();
        }
        break;

      default:
        return MainUserPage(); //StageAllWidgetDashbord();
    }

    // If no role is matched or the user doesn't have permission
    return Center(
        child: Text("You do not have permission to access this page"));
  }

  @override
  Widget build(BuildContext context) {
    // Get the user provider
    var myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            HeaderCBI(),
            Consumer<IndexSideMenuWebProvider>(
              builder: (context, cart, child) {
                // Pass the user provider to the switchCase method
                return switchCase(cart.index_Menu, myUsersApp_Provider);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// class DashboardScreen extends StatelessWidget {
//
//   // var pageselect =
//   // [
//   //  StageAllWidgetDashbord()
//   // ,ManageAdminOrganizationsPage()
//   // ,ManageAdminUsersPage()
//   // ,ManageAdminFileAndSaveGeneratePage()
//   // ,ManageAdminNotiPage()
//   // ,SettingAdminAage()
//   // ];
//
//
//   Widget switchCase (int ind){
//
//     switch (ind){
//       // case 10: return MainReportBankPage();
//       case 320 : return NewManageAdminUsersPageGCES();
//       case 331 : return BOStoresScreen();
//       case 332 : return StoreMapPage();
//       case 340: return MainAskManagement();
//       case 350 : return MainCoreManagement();
//       case 360 : return MaangaeReelsAdmin();
//       case 370: return MAinMangeBanner();
//       case 380: return MAinMangeBubble();
//
//       case 40  : return MainAdvanceCodeGenerationPAge();
//       case 50  : return MainWorkStageATitlePropertyForAllAppModelPage();
//       case 51  : return MainHierarchyProView();
//       case 52  : return MainWorkStageSubLinkModelPage();
//
// //supply and demand
//       case 53: return MainWorkStageSettingOperationModelPage();
//       case 56: return MainWorkStageSettingActivitiesModelPage();
//       case 54: return MainWorkStageSettingDepartmentModelPage();
//       case 55: return MainWorkStageSettingCategoriesModelPage();
//
//       case 60: return MainSchemaCoreModelPage();
//       case 61: return MainSchemaASKModelPage();
//
//
//       case 100: return SettingAdminAageGCES();
//
//       default: return MainUserPage();//StageAllWidgetDashbord();
//
//     }
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: SingleChildScrollView(
//         // padding: EdgeInsets.all(defaultPadding),
//         child: Column(
//           children: [
//             HeaderCBI(),
//             // SizedBox(height: defaultPadding/4),
//             Consumer<IndexSideMenuWebProvider>(
//               builder: (context, cart, child) {
//                 return switchCase(cart.index_Menu);//[];
//               },
//             ),
//
//
//           ],
//         ),
//       ),
//     );
//   }
// }
