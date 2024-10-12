
import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/mainASKStage.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class MainAskManagement extends StatefulWidget {
  const MainAskManagement({super.key});

  @override
  State<MainAskManagement> createState() => _MainAskManagementState();
}

class _MainAskManagementState extends State<MainAskManagement> {

  late MyUsersApp_Provider myUsersApp_Provider;// =   Provider.of<MyUsersApp_Provider>(context, listen: false);
  late GRefreshWidget_provider gRefreshWidget_provider;// =   Provider.of<MyUsersApp_Provider>(context, listen: false);
  late GCoreMainProvider gCoreMainProvider;
  late GeneralProvider_provider generalProvider_provider;

  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =   Provider.of<MyUsersApp_Provider>(context, listen: false);
    gRefreshWidget_provider =   Provider.of<GRefreshWidget_provider>(context, listen: false);
    gCoreMainProvider =   Provider.of<GCoreMainProvider>(context, listen: false);
    generalProvider_provider =   Provider.of<GeneralProvider_provider>(context, listen: false);
    gRefreshWidget_provider.clearRefreshShortVideoValue();
    gCoreMainProvider.clearAllLists();
  }


  @override
  void dispose() {
    gRefreshWidget_provider.clearRefreshShortVideoValue();
    gCoreMainProvider.clearAllLists();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
            height: MediaQuery.of(context).size.height-100,
            width: (MediaQuery.of(context).size.width-300)/2,
            child:  MainAskStageCreateAndListView()),
      ],
    );
  }


}


