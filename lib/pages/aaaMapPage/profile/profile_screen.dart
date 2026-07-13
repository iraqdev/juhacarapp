import 'dart:io';
import 'dart:ui';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/WebLangingPage/tearmsandcondition/PP.dart';
import 'package:juhacar/pages/WebLangingPage/tearmsandcondition/TC.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/AboutTTTCPak/AboutApp.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/delete_account_screen.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'EditProfile/EditProfileScreen.dart';
import 'EditProfile/SendEmailPak/sendemailwid.dart';

enum Availability { loading, available, unavailable }

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController textCon = TextEditingController();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  AuthService authService = new AuthService();

  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    _initPackageInfo();
    (<T>(T? o) => o!)(WidgetsBinding.instance).addPostFrameCallback((_) async {
      try {
        final isAvailable = await _inAppReview.isAvailable();

        setState(() {
          // This plugin cannot be tested on Android by installing your app
          // locally. See https://github.com/britannio/in_app_review#testing for
          // more information.
          _availability = isAvailable && !Platform.isAndroid
              ? Availability.available
              : Availability.unavailable;
        });
      } catch (_) {
        setState(() => _availability = Availability.unavailable);
      }
    });
    // _openStoreListing();
  }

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

  final InAppReview _inAppReview = InAppReview.instance;
  Availability _availability = Availability.loading;

  Future<void> _requestReview() => _inAppReview.requestReview();

  Future<void> _openStoreListing() => _inAppReview.openStoreListing(
        appStoreId: '6504708955',
      );

  @override
  Widget build(BuildContext context) {
    // getcheckNotificationStatus();
    return Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          actions: [
            Container(
                margin: const EdgeInsets.only(top: 8),
                child: const Text(
                  "اعدادات المستخدم",
                  style: TextStyle(
                      fontSize: 22,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                )),
            Container(
              margin: const EdgeInsets.only(top: 5),
              child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_forward,
                    color: ColorsConstant.eerieBlack,
                    size: 30,
                  )),
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 20,
              ),
              const ProfileImageWithName(),
              const SizedBox(
                height: 40,
              ),
              Column(
                children: [
                  // ProfileButton(title:
                  // myUsersApp_Provider.userApp.role=='user'?
                  // "ترقية الى متجر"
                  //     :
                  //     'ادارة المتجر'
                  //   ,color: Colors.yellow,icon:  ImageLinksConstant.storePlanIcon,  onPress: (){
                  //     if(myUsersApp_Provider.userApp.role=='user'){
                  //       StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
                  //       storeModel.UserId = myUsersApp_Provider.userApp.id;
                  //        generalProvider.setViewStoresModelAddEdit(1, storeModel);
                  //       Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  Add_Store_Short()));
                  //     }else if(myUsersApp_Provider.userApp.role=='store'){
                  //       StoresModel storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
                  //
                  //       generalProvider.setViewStoresModelAddEdit(2, storeModel);
                  //       Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  MainCreateMarket()));
                  //     }
                  //
                  // },),
                  //CreateMarketScreen
                  ProfileButton(
                    title: "المعلومات الشخصية",
                    color: Colors.red,
                    icon: ImageLinksConstant.atIcon,
                    onPress: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => EditProfileScreen()));
                    },
                  ),

                  // NotiButton(
                  //   title: "صلاحيات الإشعارات",
                  //   notificationsEnabledMsg:notificationsEnabledMsg,
                  //   color: Colors.green,
                  //   icon: ImageLinksConstant.bell,
                  //   notificationsEnabled: notificationsEnabled, // Pass the state here
                  //   onPress: () async {
                  //     if (notificationsEnabled) {
                  //       showNotificationStatus(context, 'الإشعارات مفعّلة. أنت تتلقى الإشعارات.');
                  //     } else {
                  //       showNotificationStatus(context, 'الإشعارات غير مفعّلة. يمكنك تفعيلها من هنا.', openSettings: true);
                  //     }
                  //   },
                  // ),
                  //

                  OtherPermmisioButton(
                    title: "الصلاحيات والاذونات",
                    color: Colors.green,
                    icon: ImageLinksConstant.bell, // Pass the state here
                    onPress: () async {
                      //PermissionTestPage
                      // Platform.isAndroid?
                      Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => PermissionAndroidPage()))
                          // :
                          // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()))

                          ;
                      // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionsSettingsPage()));
                      // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionHandlerPage()));
                    },
                  ),

                  ProfileButton(
                    title: "سياسة الخصوصية",
                    color: Colors.purple,
                    icon: ImageLinksConstant.fileIcon,
                    onPress: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => PrivacyPolicyPage()));
                    },
                  ),
                  ProfileButton(
                    title: "شروط الاستخدام",
                    color: Colors.purple,
                    icon: ImageLinksConstant.fileIcon,
                    onPress: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => TermCondition()));
                    },
                  ),
                  ProfileButton(
                    title: "حول التطبيق",
                    color: Colors.blue,
                    icon: ImageLinksConstant.infoIcon,
                    onPress: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => AboutAppPage()));
                    },
                  ),
                  ProfileButton(
                    title: "تواصل مع ادارة التطبيق",
                    color: Colors.blue,
                    icon: ImageLinksConstant.infoIcon,
                    onPress: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => EmailSender()));
                    },
                  ),
                  ProfileButton(
                    title: 'قيم التطبيق',
                    color: Colors.blueGrey,
                    icon: ImageLinksConstant.likeIcon,
                    onPress: () async {
                      // Navigator.pop(context); // Close the drawer
                      if (await _inAppReview.isAvailable()) {
                        // _inAppReview.requestReview();
                        _requestReview();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("In-app review not available"),
                          ),
                        );
                      }
                    },
                  ),

                  ExitButton(
                    title: "تسجيل خروج",
                    color: Colors.white54,
                    onPress: () {
                      ShowDialogSignout(context);
                    },
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ProfileButton(
                    title: "حذف الحساب",
                    color: Colors.red,
                    icon: ImageLinksConstant.deleteAccountIcon,
                    onPress: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const DeleteAccountScreen()));
                    },
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: Text(
                      "Version ${version}+${buildNumber}",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(
                    height: 100,
                  ),
                ],
              ),
            ],
          ),
        ));
  }

  String oldValueText = '';
  String valueText = '';
  String valueTextConf = '';
  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();

  ShowDialogSignout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                border: GradientBoxBorder(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFFB2B2B2).withOpacity(0.5),
                      const Color(0xFFBA181B),
                    ],
                  ),
                  width: 1.0,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "هل انت متاكد؟",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "سيتم الخروج من التطبيق",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all<Color>(
                                  const Color(0xFF4D5154)),
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                const EdgeInsets.symmetric(vertical: 12),
                              ),
                              shape: WidgetStateProperty.all<
                                  RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "الغاء",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all<Color>(
                                  const Color(0xFFBA181B)),
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                const EdgeInsets.symmetric(vertical: 12),
                              ),
                              shape: WidgetStateProperty.all<
                                  RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ),
                            onPressed: () async {
                              final SocketService socketService =
                                  Provider.of<SocketService>(context,
                                      listen: false);
                              if (socketService.serverStatus ==
                                  ServerStatus.Online) {
                                socketService.disconnect();

                                authService.logOut(context);
                              } else {
                                authService.logOut(context);
                              }
                              // Navigator.pop(context);
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: const Text(
                                "نعم، تسجيل خدوج",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ProfileImageWithName extends StatelessWidget {
  const ProfileImageWithName({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Consumer<MyUsersApp_Provider>(builder: (context, cart, child) {
          return
              //})
              Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 3),
              shape: BoxShape.circle,
              image: DecorationImage(
                fit: BoxFit.fill,
                image: cart.userApp.urlImageAvatar != null
                    ? Image.network(
                        //userApp.urlImageAvatar!['filename'].toString()
                        // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',
                        '${firebaseUploadPublicUrl(cart.userApp.urlImageAvatar!['filename'].toString())}',
                        loadingBuilder: (BuildContext context, Widget child,
                            ImageChunkEvent? loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                        fit: BoxFit.fitHeight,
                        errorBuilder: (context, exception, stackTrack) => Icon(
                          Icons.error,
                          size: 32,
                        ),
                        height: 114,
                        width: 114,
                        // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                        headers: {
                          'Content-Type': 'application/json; charset=UTF-8',
                          'x-auth-token': cart.userApp.token.toString(),
                        },
                      ).image
                    : Image.asset("assets/icons/gallery.png").image,
              ),
            ),
          );
        }),
        Consumer<MyUsersApp_Provider>(builder: (context, cart, child) {
          return Text(
            cart.userApp.NameUser.toString(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          );
        }),
        Consumer<MyUsersApp_Provider>(builder: (context, cart, child) {
          return Text(
            cart.userApp.StoreName.toString(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          );
        }),
        Consumer<MyUsersApp_Provider>(builder: (context, cart, child) {
          return cart.userApp.role.toString() == 'store'
              ? Text(
                  'مدير متجر',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue),
                )
              : cart.userApp.role.toString() == 'user'
                  ? Text(
                      'حساب شخصي',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue),
                    )
                  : Text(
                      'مشرف نظام',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue),
                    );
        }),
      ],
    );
  }
}

class ProfileButton extends StatelessWidget {
  final String? title;
  final String? icon;
  final Color? color;
  var onPress;

  ProfileButton(
      {Key? key,
      this.title,
      this.color = Colors.black,
      this.onPress,
      this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 35,
        decoration: BoxDecoration(
            color: ColorsConstant.whiteWithGray,
            borderRadius: BorderRadius.circular(12)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            icon.toString() == ImageLinksConstant.bell.toString()
                ? Expanded(
                    child: Row(
                    children: [Icon(Icons.add)],
                  ))
                : SizedBox.shrink(),
            Text(
              title.toString(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            icon.toString() == ImageLinksConstant.bell.toString()
                ? CircleAvatar(
                    radius: 15,
                    child: SvgPicture.asset(
                      icon.toString(),
                      color: Colors.redAccent,
                      height: 21,
                    ),
                  )
                : CircleAvatar(
                    radius: 15,
                    backgroundColor: color,
                    child: SvgPicture.asset(
                      icon.toString(),
                      height: 21,
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

class ExitButton extends StatelessWidget {
  final String? title;

  final Color? color;
  var onPress;

  ExitButton({Key? key, this.title, this.color = Colors.black, this.onPress})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 35,
        decoration: BoxDecoration(
            color: ColorsConstant.whiteWithGray,
            borderRadius: BorderRadius.circular(12)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title.toString(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            CircleAvatar(
                radius: 15,
                backgroundColor: color,
                child: Image.asset(
                  "assets/toolsbi/exitbutton.png",
                  height: 16,
                )),
          ],
        ),
      ),
    );
  }
}

class NotiButton extends StatelessWidget {
  final String? title;
  final String? icon;
  final Color? color;
  final String notificationsEnabledMsg;
  final bool notificationsEnabled; // Pass this value to control the UI
  final VoidCallback onPress;

  NotiButton({
    Key? key,
    this.title,
    this.color = Colors.black,
    required this.onPress,
    this.icon,
    required this.notificationsEnabled,
    required this.notificationsEnabledMsg, // Add this parameter
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 35,
        decoration: BoxDecoration(
          color: ColorsConstant.whiteWithGray,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Row(
                children: [
                  notificationsEnabled
                      ? Icon(Icons.check_circle,
                          color: Colors.green) // Show green check if enabled
                      : Icon(Icons.warning, color: Colors.red),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      notificationsEnabledMsg,
                      style: TextStyle(fontSize: 12),
                    ),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              width: 10,
            ),
            CircleAvatar(
              radius: 15,
              backgroundColor: notificationsEnabled ? Colors.green : color,
              child: notificationsEnabled
                  ? Icon(Icons.notifications_active,
                      color: Colors.white) // Show active notification icon
                  : Icon(Icons.notifications_off,
                      color: Colors.white), // Show disabled notification icon
            ),
          ],
        ),
      ),
    );
  }
}

class OtherPermmisioButton extends StatelessWidget {
  final String? title;
  final String? icon;
  final Color? color;
  final VoidCallback onPress;

  OtherPermmisioButton({
    Key? key,
    this.title,
    this.color = Colors.black,
    required this.onPress,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 35,
        decoration: BoxDecoration(
          color: ColorsConstant.whiteWithGray,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Row(
                children: [
                  // Icon(Icons.warning, color: Colors.red),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      'اطلع على الصلاحيات',
                      style: TextStyle(fontSize: 12),
                    ),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              width: 10,
            ),
            CircleAvatar(
              radius: 15,
              backgroundColor: Colors.orange,
              child: Icon(Icons.pan_tool_sharp,
                  color: Colors.white), // Show disabled notification icon
            ),
          ],
        ),
      ),
    );
  }
}
