


// in reels
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/FeadBackPage.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/StatisticsPage.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

Widget BuildPopupMenuForFeedBack(BuildContext context, CoreMainModel coreMainModel,
    {
      Color colorP = Colors.black,
      bool expandedAsk = false,

      Function(String action, CoreMainModel model)? callback,

    }) {

  return PopupMenuButton<String>(
    color: Colors.white,
    padding: const EdgeInsets.all(0),
    icon: Icon(Icons.more_vert, color: colorP), // Changed here
    onSelected: (String value) {

      if (value == 'feedback') {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FeedBack(coreMainModel: coreMainModel),
          ),
        );
      } else if (value == 'expand'){
        // Handle expand action
        if (callback != null) {
          callback('expand', coreMainModel);
        }
      }
    },
    itemBuilder: (BuildContext context) {
      return expandedAsk==true ?
      [
        _buildPopupMenuItem('expand', Icons.expand, 'عرض التفاصيل'),
        _buildPopupMenuItem('feedback', Icons.report_problem_outlined, 'ابلاغ'),
      ]
      :
      [

        _buildPopupMenuItem('feedback', Icons.report_problem_outlined, 'ابلاغ'),
      ]
      ;
    },
  );
}
PopupMenuItem<String> _buildPopupMenuItem(
    String value, IconData icon, String text) {
  return PopupMenuItem(
    value: value,
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        children: [
          Icon(icon),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(text),
          ),
        ],
      ),
    ),
  );
}

// in reels
Widget BuildPopupMenuForReels(BuildContext context,pageKey, CoreMainModel coreMainModel, int dataIndex) {

  return PopupMenuButton<String>(
    color: Colors.white,
    padding: const EdgeInsets.all(0),
    icon: Icon(Icons.more_horiz),
    onSelected: (String value) {
      MyUsersApp_Provider userProviderTst = Provider.of<MyUsersApp_Provider>(context, listen: false);
      if(userProviderTst.userApp.id.toString().isEmpty){
        navigateGeustUserToLoginOrCreateAccount(context);
      }else

      {
        if (value == 'Edit') {
          AddRLSFunServicesG(context, 2, coreMainModel, false);
        } else if (value == 'Delete') {
          _showDeleteDialogForReels(context,pageKey, dataIndex);
        } else if (value == 'message') {
          ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
        } else if (value == 'report') {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CoreMainReportPage(coreMainModel: coreMainModel),
            ),
          );
        }
      }


    },
    itemBuilder: (BuildContext context) {
      return [
        _buildPopupMenuItem('Edit', Icons.edit, 'تعديل'),
        _buildPopupMenuItem('Delete', Icons.remove, 'حذف'),
        _buildPopupMenuItem('message', Icons.message, 'المحادثات'),
        _buildPopupMenuItem('report', Icons.report_problem_outlined, 'تقرير'),
      ];
    },
  );
}


void _showDeleteDialogForReels(BuildContext context,pageKey, int dataIndex) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('حذف المادة'),
          content: Text('هل انت متاكد من عملية الحذف؟'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('تراجع'),
            ),
            TextButton(
              onPressed: () {
                // GRefreshWidget_provider gRefreshWidget_providerProv =
                //     Provider.of<GRefreshWidget_provider>(context,
                //         listen: false);
                // gRefreshWidget_providerProv.removeItem(context, true, dataIndex);

                // if (pageKey=='reelsProfile') {
                //   GRefreshWidget_provider gRefreshWidget_providerProv =   Provider.of<GRefreshWidget_provider>(context,listen: false);
                //   gRefreshWidget_providerProv.removeItem(context,true,   dataIndex);
                //
                // }else{
                GCoreMainProvider gcProvider =   Provider.of<GCoreMainProvider>(context,listen: false);
                String idCoreForRem = gcProvider.getLocalDataCoreMainModel(pageKey).toList()[dataIndex].id.toString();

                // }
                //
                //
                // Provider.of<CountAllTypeProvider>(context, listen: false).addRemoveReels(context, -1);
                GRefreshWidget_provider gRefreshWidget_providerProv = Provider.of<GRefreshWidget_provider>(context, listen: false);
                gRefreshWidget_providerProv.removeItemFromProfile(context,  idCoreForRem);
                Provider.of<CountAllTypeProvider>(context, listen: false).addRemoveReels(context, -1);
                gcProvider.removeItem(context, pageKey, true, dataIndex);
              },
              child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
            ),
          ],
        ),
      );
    },
  );
}