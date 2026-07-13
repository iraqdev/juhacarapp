import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/MyConfigFCM/FCMTokenManager.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/app_startup_hub_screen.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'dart:math' as Mathc;
// import 'strertEffectPage.dart';

class SplashIntro extends StatefulWidget {
  const SplashIntro({Key? key}) : super(key: key);

  @override
  State<SplashIntro> createState() => _SplashIntroState();
}

class _SplashIntroState extends State<SplashIntro>
    with SingleTickerProviderStateMixin {
  String version = '';
  String buildNumber = '';
// This function retrieves the app version.
  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      version = info.version;
      buildNumber = info.buildNumber;
    });
  }

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
    getTokenAndCheck();
  }

  Future<void> getTokenAndCheck() async {
    // await FirebaseApi().initNotification();
    print('SplashPage');
    AuthService authService = AuthService();
    await authService.enforceLogoutOnAppUpdate();
    bool check = await authService.getUserData(context);
    loginOrNotCheck(check);
  }

  loginOrNotCheck(bool IsAlreadyAuthenticated) {
    // Provider.of<MyUsersApp_Provider>(context, listen: false)
    //     .
    IsAlreadyAuthenticated == true
        ? getDataFuture()
        : kIsWeb == true
            ? Navigator.of(context)
                .pushNamedAndRemoveUntil('/login', (route) => false)
            : Navigator.of(context)
                .pushNamedAndRemoveUntil('/login', (route) => false);
  }

  // final MyFCMManager _fcmService = MyFCMManager();
  final fcmTokenManager = FCMTokenManager();
  getDataFuture() async {
    MyUsersApp_Provider userProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);

    fcmTokenManager.initializeFCM(
        context, userProvider.userApp.tokenFMC.toString());

    // _fcmService.initializeFCM(context);

    print('fcmTokenManager');
    // //new FCM control
    // final foregroundNotificationHandler = ForegroundNotificationHandler();
    // foregroundNotificationHandler.handleForegroundNotifications();
    //
    // // Wait for Firebase messaging to be ready before setting up the background handler
    // await FirebaseMessaging.instance.isSupported(); // This might not be strictly necessary, but it's a good check
    //
    // // Now set up the background notification handler
    // final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    //
    // final backgroundNotificationHandler = BackgroundNotificationHandler(flutterLocalNotificationsPlugin);
    // backgroundNotificationHandler.setupBackgroundNotificationHandler();
    // //end new fcm
    GSpecialLocalDataProvider gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    await gSpecialLocalDataProvider.getDataFuture(
        userProvider.userApp.role.toString(),
        userProvider.userApp.token.toString(),
        userProvider.userApp.id.toString());

    goToPage();
  }

  goToPage() {
    MyUsersApp_Provider userProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    UserApp userApp = userProvider.userApp;
    String role = userApp.role.toString();
    if (role == 'developer') {
      Navigator.of(context)
          .pushNamedAndRemoveUntil('/homedeveloper', (route) => false);
    } else if (role == 'FullAdmin') {
      Navigator.of(context).pushNamedAndRemoveUntil(
          '/startupHub', (route) => false,
          arguments: StartupHubTarget.authenticated);
    } else if (role == 'store') {
      print('store');
      Navigator.of(context).pushNamedAndRemoveUntil(
          '/startupHub', (route) => false,
          arguments: StartupHubTarget.authenticated);
      // Navigator.of(MyApp.navigatorKey.currentContext!).pushReplacement(
      //   MaterialPageRoute(builder: (context) => MainHomeScreen()),
      // );
    } else if (role == 'user') {
      Navigator.of(context).pushNamedAndRemoveUntil(
          '/startupHub', (route) => false,
          arguments: StartupHubTarget.authenticated);
    } else {
      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          double screenWidth = constraints.maxWidth;
          double screenHeight = constraints.maxHeight;

          // Calculate responsive values (using percentages for better adaptability)
          double buttonRowTop = screenHeight * 0.55;
          double textTop = buttonRowTop + screenHeight * 0.05;
          double imageTop = screenHeight * 0.25;
          double bottomTextSpacing = screenHeight * 0.03;

          // Calculate a scale factor based on screen size
          double scaleFactor = Mathc.min(screenWidth / 414,
              screenHeight / 896); // Assuming 414x896 is your base design size

          // Responsive font sizes (scaled)
          double headingFontSize =
              32.0 * scaleFactor * MediaQuery.of(context).textScaleFactor;
          double subheadingFontSize =
              16.0 * scaleFactor * MediaQuery.of(context).textScaleFactor;
          double buttonFontSize =
              16.0 * scaleFactor * MediaQuery.of(context).textScaleFactor;

          // Detect screen type
          bool isMobile = MediaQuery.of(context).size.shortestSide < 600;

          // Get the width of the strertEffectPage widget (scaled)
          double strertEffectPageWidth =
              ((MediaQuery.of(context).size.width / 10) + 50) *
                  scaleFactor; // Replace with the actual width, also scaled

          return Container(
              width: screenWidth,
              height: screenHeight,
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                color: AppTheme.pearlSnow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                      18 * scaleFactor), // Scale border radius
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.3,
                      ),
                      SvgPicture.asset(
                        ImageLinksConstant.Frame_3900,
                        width: MediaQuery.of(context).size.width * 0.8,
                        height: MediaQuery.of(context).size.height * 0.3,
                      ),
                      // Lottie.asset('assets/icons/animatio/juhalogo.json'),
                      Directionality(
                          textDirection: TextDirection.rtl,
                          child: Text(
                            'مع جحا كار... ابداً لا تحتار',
                            style: TextStyle(
                              fontSize: 22,
                              color: AppTheme.pearlSlate,
                            ),
                          )),
                      SizedBox(
                        height: 30,
                      ),
                      Container(
                        height: 50,
                        width: 50,
                        child: CircularProgressIndicator(
                          color: AppTheme.pearlElectricBlue,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      child: Text(
                        "Version ${version}+${buildNumber}",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ));
        },
      ),
    );
  }
}
