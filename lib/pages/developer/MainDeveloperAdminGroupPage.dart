
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/provider/MenuProController.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dashboard_screen.dart';
import 'sidemenu/side_menu.dart';

class MainDeveloperAdminGroupPage extends StatefulWidget {
  const MainDeveloperAdminGroupPage({Key? key}) : super(key: key);
  @override
  _MainDeveloperAdminGroupPageState createState() => _MainDeveloperAdminGroupPageState();
}

class _MainDeveloperAdminGroupPageState extends State<MainDeveloperAdminGroupPage> with WidgetsBindingObserver{


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: context.read<MenuProController>().scaffoldKey,
      endDrawer: SideMenu(),
      //drawer
      body: SafeArea(
        child:
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Expanded(
              // It takes 5/6 part of the screen
              flex: 5,
              child: DashboardScreen(),
            ),
            // We want this side menu only for large screen
            if (Responsive.isDesktop(context))
              Expanded(
                // default flex = 1
                // and it takes 1/6 part of the screen
                child: SideMenu(),
              ),
          ],
        ),
      ),
    );
  }
  AppLifecycleState? _appLifecycleState;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    final   socketService = Provider.of<SocketService>(context, listen: false);
    socketService.connect('GroupDeveloperJuha${myUsersApp_Provider.userApp.id}',
        // "noroom",
        myUsersApp_Provider.userApp.token.toString(),
        myUsersApp_Provider.userApp.tokenFMC.toString());

  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // switch (state) {
    //   case AppLifecycleState.resumed: break;
    //   case AppLifecycleState.inactive:
    //   // Do something when the app is visible...
    //     break;
    //   case AppLifecycleState.hidden:   break;// <-- This is the new state.
    //   case AppLifecycleState.paused: break;
    //   case AppLifecycleState.detached:
    //   // Do something when the app is not visible...
    //     break;
    // }
    if(state ==AppLifecycleState.resumed){
      print('GroupDeveloperJuha resumed');
      final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
      final   socketService = Provider.of<SocketService>(context, listen: false);
      socketService.connect('GroupDeveloperJuha${myUsersApp_Provider.userApp.id}',
          // "noroom",
          myUsersApp_Provider.userApp.token.toString(),
          myUsersApp_Provider.userApp.tokenFMC.toString()
      );
    }else{
      print('GroupDeveloperJuha resumed else');
      final   socketService = Provider.of<SocketService>(context, listen: false);
      socketService.disconnect();
    }
    setState(()  {
      _appLifecycleState = state;
      print(_appLifecycleState);
    });
    //checkStatus(state);
  }


}
