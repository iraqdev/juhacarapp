import 'dart:io';
import 'dart:math';

// import 'package:app_version_update/app_version_update.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/ANavBarMain/MyNavBar.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditProfileScreen.dart';
import 'package:juhacar/provider/GAChatListenerAndRoomId.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';
import 'package:upgrader/upgrader.dart';
import 'home_widget/Department_widget.dart';
import 'home_widget/my_appbar_widget.dart';
import 'home_widget/sell_container_widget.dart';
import 'home_widget/shortvide_container_widget.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

import 'home_widget/slider_ads_widget.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen>
    with WidgetsBindingObserver {
  static const Key homeScreenKey = Key('MainHomeScreenKey');

  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel;
  late GeneralProvider_provider
      generalProvider; // = Provider.of<GeneralProvider_provider>(context, listen: false);
  // Socket initialization
  late SocketService socketServiceInt =
      Provider.of<SocketService>(context, listen: false);
  // AppLifecycleState? _appLifecycleState;
  @override
  void initState() {
    super.initState();
    Random random = Random();
    int randomNumber =
        random.nextInt(100); // Generates a number between 0 and 99
    print('home screen number${randomNumber}');
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Map<String, dynamic>? urlImageAvatar =
          myUsersApp_Provider.userApp.urlImageAvatar;
      String? nameUser = myUsersApp_Provider.userApp.NameUser;
      String? regionCode = myUsersApp_Provider.userApp.RegionCode;
      bool itsMostEditInfo = false;

      if (urlImageAvatar == null ||
          urlImageAvatar['filename'].toString().isEmpty) {
        print('No urlImageAvatar');
        itsMostEditInfo = true;
      }
      if (nameUser == null || nameUser.isEmpty) {
        print('No NameUser');
        itsMostEditInfo = true;
      }
      if (regionCode == null || regionCode.isEmpty) {
        print('No RegionCode');
        itsMostEditInfo = true;
      }

      if (itsMostEditInfo) {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => EditProfileScreen(
                  itsMostEditInfo: true,
                  NameUser: nameUser.toString(),
                  FileName: '',
                )));
      }
    });

    socketServiceInt = Provider.of<SocketService>(context, listen: false);
    socketServiceInt.connect(myUsersApp_Provider.userApp.token.toString(),
        myUsersApp_Provider.userApp.tokenFMC.toString());
    WidgetsBinding.instance.addObserver(this);
    // _verifyVersion();
  }
  /*
  	<key>NSAppTransportSecurity</key>
	<dict>
		<key>NSAllowsLocalNetworking</key>
		<true/>
		<key>NSAllowsArbitraryLoads</key>
		<true/>
	</dict>
   */

  // UpgradeAlert(
  // canDismissDialog: false, // يمنع المستخدم من إغلاق الإشعار
  // dialogStyle: UpgradeDialogStyle.material,
  // showIgnore: false,       // يمنع زر التجاهل
  // showLater: false,        // يمنع زر التحديث لاحقاً
  // );

  // void _verifyVersion() async {
  //   print('_verifyVersion');
  //   await AppVersionUpdate.checkForUpdates(appleId: '6504708955', playStoreId: 'com.hayderoz.juhacarapp',).then((result) async {
  //
  //     print(result.storeVersion.toString());
  //     print(result.playStoreId.toString());
  //     print(result.platform.toString());
  //
  //     if (result.canUpdate!) {
  //       // await AppVersionUpdate.showBottomSheetUpdate(context: context, appVersionResult: appVersionResult)
  //       // await AppVersionUpdate.showPageUpdate(context: context, appVersionResult: appVersionResult)
  //       // or use your own widget with information received from AppVersionResult
  //
  //       //##############################################################################################
  //       await AppVersionUpdate.showAlertUpdate(
  //         appVersionResult: result,
  //         context: context,
  //         backgroundColor: Colors.grey[200],
  //         title: 'التحقق من التحديث',
  //         titleTextStyle: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 24.0),
  //         content: 'يوجد اصدار جديد للتطبيق يرجى التحديث',
  //         contentTextStyle: const TextStyle(
  //           color: Colors.black,
  //           fontWeight: FontWeight.w400,
  //         ),
  //         updateButtonText: 'تحديث',
  //         cancelButtonText: 'تجاهل',
  //       );
  //
  //       //## AppVersionUpdate.showBottomSheetUpdate ##
  //       // await AppVersionUpdate.showBottomSheetUpdate(
  //       //   context: context,
  //       //   mandatory: true,
  //       //   appVersionResult: result,
  //       // );
  //
  //       //## AppVersionUpdate.showPageUpdate ##
  //
  //       // await AppVersionUpdate.showPageUpdate(
  //       //   context: context,
  //       //   appVersionResult: result,
  //       // );
  //     }
  //   });
  // }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    print('socketServiceInt.dispose');
    // socketServiceInt.dispose();
    super.dispose();
  }

  AppLifecycleState? _lastState;
  void handleAppPaused() {
    print('App is paused. Disconnecting socket...');
    disconnectSocket();
  }

  void handleAppResumed() {
    print('App is resumed. Reconnecting socket...');
    connectSocket();
  }

  void disconnectSocket() {
    // Add your socket disconnection logic here
    print('Socket disconnected.');
    print('GroupJuhaUsers disconnect else');
    final SocketService socketService =
        Provider.of<SocketService>(context, listen: false);
    GAChatListenerAndRoomId gaChatListenerAndRoomId =
        Provider.of<GAChatListenerAndRoomId>(context, listen: false);
    if (gaChatListenerAndRoomId.roomIdChat.isNotEmpty) {
      print('not empty disconnect from chat room');
      socketService.socket.off('online_status');
      socketService.socket
          .emit('leave_room', gaChatListenerAndRoomId.roomIdChat);
    }
    Future.delayed(Duration(milliseconds: 500), () {
      socketService.disconnect();
    });
  }

  void connectSocket() {
    // Add your socket reconnection logic here
    print('Socket connected.');
    // Future.delayed(Duration(milliseconds: 500),(){
    final myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    final SocketService socketService =
        Provider.of<SocketService>(context, listen: false);
    socketService.connect(myUsersApp_Provider.userApp.token.toString(),
        myUsersApp_Provider.userApp.tokenFMC.toString());
    GAChatListenerAndRoomId gaChatListenerAndRoomId =
        Provider.of<GAChatListenerAndRoomId>(context, listen: false);
    if (gaChatListenerAndRoomId.roomIdChat.isNotEmpty) {
      print('not empty  connect to chat room');

      socketService.socket
          .emit('join_room', gaChatListenerAndRoomId.roomIdChat);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (_lastState == state) return; // Prevent duplicate execution

    switch (state) {
      case AppLifecycleState.paused:
        handleAppPaused();
        break;
      case AppLifecycleState.resumed:
        handleAppResumed();
        break;
      default:
        break; // Handle other states only if necessary
    }

    _lastState = state;

    print('state state');
    print(state);
  }

  @override
  Widget build(BuildContext context) {
    MyUsersApp_Provider userProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    GoToASK() async {
      Navigator.of(context).pushNamed('/ASKStage');
    }

    return UpgradeAlert(
      // canDismissDialog: false, // يمنع المستخدم من إغلاق الإشعار
      // dialogStyle: UpgradeDialogStyle.material,
      // showIgnore: false,       // يمنع زر التجاهل
      // showLater: false,
      child: Scaffold(
        key: homeScreenKey,
        backgroundColor: ColorsConstant.background,
        floatingActionButton:
            // userProvider.userApp.role=='store'?
            // MakeAdsFloatButton(myUsersApp_Provider: myUsersApp_Provider, gSpecialLocalDataProvider: gSpecialLocalDataProvider, storeModel: storeModel, generalProvider: generalProvider,)
            //     :
            AskJuhaFloatButton(
          onTap: () {
            GoToASK();
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: Stack(
          children: [
            Column(
              children: [
                const MyAppBar(),
                Department(),
                // Row(
                //   children: [
                //     // AskJuhaMainContainer(),
                //     UpgradeToStoreMainContainer(),
                //     AddCoreMainContainer(),
                //   ],
                // ),
                Expanded(
                    child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.zero,
                  children: [
                    // SearchBarJuha(),

                    ShortVideos(
                      DepartmentId: '',
                      CategoryId: '',
                    ),
                    SliderWithAds(),
                    // AskJuhaButton(),

                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 8),
                    //   child:
                    //   SizedBox(
                    //     child: AskJuhaHalfButton(
                    //       onTap: GoToASK,
                    //     ),
                    //   )
                    //
                    // ),

                    SellContainer(),
                    SizedBox(
                      height: 120,
                    ),
                  ],
                ))
              ],
            ),
            Positioned(bottom: 0, left: 0, right: 0, child: MyNavBar())
          ],
        ),
      ),
    );
  }
}

class AskJuhaFloatButton extends StatelessWidget {
  final VoidCallback onTap;
  const AskJuhaFloatButton({Key? key, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double redContainerSize = screenWidth * 0.20; // Increase red container size
    double iconSize = screenWidth * 0.10; // Increase icon size
    double fontSize =
        screenWidth * 0.045; // Keep the font size smaller for balance

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: redContainerSize +
            (Responsive.isTablet(context)
                ? 67
                : 60), // Space for the label below the red container
        width: redContainerSize, // Red container width
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (!Platform.isAndroid) SizedBox(height: 8), // Only for iOS
            Container(
              width: redContainerSize, // Set custom size for the red container
              height: redContainerSize,
              padding: const EdgeInsets.all(8), // Adjust padding
              decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                      color: Color(0xFFFF817F),
                      blurRadius: 15,
                      offset: Offset(0, 4))
                ],
                color: Colors.red, // Red background
                borderRadius: BorderRadius.circular(18),
              ),
              child: SvgPicture.asset(
                ImageLinksConstant.juhacarwhite,
                height: iconSize, // Adjusted icon size
              ),
            ),
            SizedBox(height: 12), // Apply 12px for Android
            Text(
              'أسال',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFFF4343),
                fontSize:
                    Responsive.isMobile(context) ? fontSize : fontSize - 8,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w700,
                height: 1.12,
              ),
            ),
            SizedBox(
                height: Platform.isAndroid
                    ? 12
                    : 4), // 12px for Android, 4px for iOS
          ],
        ),
      ),
    );
  }
}

// class AskJuhaFloatButton extends StatelessWidget {
//   final VoidCallback onTap;
//   const AskJuhaFloatButton({Key? key, required this.onTap}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     double screenHeight = MediaQuery.of(context).size.height;
//     double screenWidth = MediaQuery.of(context).size.width;
//     double navBarHeight = screenHeight * 0.1; // 12% of the screen height
//     double iconSize = screenWidth * 0.08; // Icon size as a percentage of screen width
//     double fontSize = screenWidth * 0.045; // Font size as a percentage of screen width
//     double sidePadding = screenWidth * 0.04; // 5% of the screen width
//     double bottomPadding = screenHeight * 0.02; // 2.5% of the screen height
//     return  GestureDetector(
//       onTap:onTap,
//       child:
//       Container(
//         height: 90,
//         width: 90,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             FloatingActionButton(
//               backgroundColor: Colors.transparent,
//               onPressed:onTap,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 2,vertical: 8),
//
//
//                 decoration: BoxDecoration(
//
//                   boxShadow: const [
//                     BoxShadow(
//                         color: Color(0xFFFF817F),
//                         blurRadius: 15,
//                         offset: Offset(0,4)
//                     )
//                   ],
//                   color: Colors.redAccent, // Change the background color as needed
//                   borderRadius: BorderRadius.circular(18),
//                 ),
//                 child:  SvgPicture.asset(ImageLinksConstant.juhacarwhite),
//
//               ),
//             ),
//             SizedBox(height: 8,),
//             Text(
//               'أسال',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: Color(0xFFFF4343),
//                 fontSize: fontSize,
//                 fontFamily: 'Cairo',
//                 fontWeight: FontWeight.w700,
//                 height: 1.12,
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }

class MakeAdsFloatButton extends StatelessWidget {
  final MyUsersApp_Provider myUsersApp_Provider;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final StoresModel storeModel;
  final GeneralProvider_provider generalProvider; //
  const MakeAdsFloatButton(
      {Key? key,
      required this.myUsersApp_Provider,
      required this.gSpecialLocalDataProvider,
      required this.storeModel,
      required this.generalProvider})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double navBarHeight = screenHeight * 0.1; // 12% of the screen height
    double iconSize =
        screenWidth * 0.08; // Icon size as a percentage of screen width
    double fontSize =
        screenWidth * 0.035; // Font size as a percentage of screen width
    double sidePadding = screenWidth * 0.04; // 5% of the screen width
    double bottomPadding = screenHeight * 0.02; // 2.5% of the screen height
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          backgroundColor: Colors.transparent,
          onPressed: () {
            CoreMainModel coreMainModel =
                new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
            AddADSFunServicesG(context, 1, coreMainModel, false);
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              boxShadow: const [
                BoxShadow(
                    color: Color(0xFFFF817F),
                    blurRadius: 15,
                    offset: Offset(0, 4))
              ],
              color: Colors.red, // Change the background color as needed
              borderRadius: BorderRadius.circular(18),
            ),
            child: SvgPicture.asset(ImageLinksConstant.megaphoneIcon),
          ),
        ),
        Text(
          "أعلن",
          style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: ColorsConstant.appRed),
        ),
      ],
    );
  }
}
