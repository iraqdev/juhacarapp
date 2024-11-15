import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/MainPermision/MediaPermissionPage.dart';
import 'package:juhacar/pages/MainPermision/PermissionsSettingsPage.dart';
import 'package:juhacar/pages/WebLangingPage/tearmsandcondition/PP.dart';
import 'package:juhacar/pages/WebLangingPage/tearmsandcondition/TC.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/AboutTTTCPak/AboutApp.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/delete_account_screen.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/widgets/GlassDialog.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'EditProfile/AboutTTTCPak/PP.dart';
import 'EditProfile/AboutTTTCPak/TC.dart';
import 'EditProfile/EditProfileScreen.dart';
import 'EditProfile/SendEmailPak/sendemailwid.dart';
import 'MediaAndCameraAccessWidget.dart';
import 'MyCarDir/MyCarMainPage.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with WidgetsBindingObserver{
  TextEditingController textCon=TextEditingController();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  AuthService authService = new AuthService();
  bool notificationsEnabled = false;
  String notificationsEnabledMsg='';


  bool _mediaStatusEnable =false;
  String _mediaStatus = 'غير محدد';

  bool _cameraStatusEnable =false;
  String _cameraStatus = 'غير محدد';
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    // Add observer for app lifecycle changes
    WidgetsBinding.instance.addObserver(this);

    // Initial check for notification status
    getcheckNotificationStatus();
  }
  // Listen for app lifecycle changes
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print('didChangeAppLifecycleState');
    if (state == AppLifecycleState.resumed) {
      // When the app is resumed, check notification status again
      getcheckNotificationStatus();
    }
  }
  Future<void> getcheckNotificationStatus() async {
    print('check');
    notificationsEnabled = await checkNotificationStatus();
    if (mounted) { // Ensure widget is still in the tree
      setState(() {
        // Update UI after getting the notification status
      });
    }
  }
  Future<bool> checkNotificationStatus() async {
    // احصل على إذن الإشعارات الحالي
    NotificationSettings settings = await FirebaseMessaging.instance.requestPermission();

    // تحقق إذا كان المستخدم قد منح الإذن
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
      notificationsEnabledMsg = 'الاذن ممنوح';
      return true; // المستخدم وافق على الإشعارات
    } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
      print('User declined permission');
      notificationsEnabledMsg = 'الاشعارات مرفوضة';
      return false; // المستخدم رفض الإشعارات
    } else if (settings.authorizationStatus == AuthorizationStatus.notDetermined) {
      print('User has not been asked for permission');
      notificationsEnabledMsg = 'لم تحدد للان';
      return false; // المستخدم لم يُسأل بعد عن الإشعارات
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print('User granted provisional permission');
      notificationsEnabledMsg = ' موافق بشكل مؤقت';
      return true; // المستخدم وافق بشكل مؤقت
    } else {
      print('Unknown notification permission status');
      notificationsEnabledMsg = 'غير محدد';
      return false;
    }
  }
  void showNotificationStatus(BuildContext context, String message, {bool openSettings = false}) {
    showDialog(
      context: context,
      builder: (context) {
        return GlassDialog(
          title: 'إعدادات الإشعارات',
          content: message,
          onConfirm: () async {
            if (openSettings) {
              // افتح إعدادات الإشعارات
              await openAppSettings();
            }
            Navigator.of(context).pop();
          },
          onCancel: () {
            Navigator.of(context).pop();
          },
        );
      },
    );
  }
  // void showNotificationStatus(BuildContext context, String message, {bool openSettings = false}) {
  //   showDialog(
  //     context: context,
  //     builder: (context) {
  //       return AlertDialog(
  //         title: Text('إعدادات الإشعارات',style: TextStyle(fontSize: 12),),
  //         content: Text(message,style: TextStyle(fontSize: 12),),
  //         actions: [
  //           // if (openSettings)
  //             ElevatedButton(
  //               onPressed: () async {
  //                 // افتح إعدادات الإشعارات
  //                 await openAppSettings();
  //                 Navigator.of(context).pop();
  //               },
  //               child: Text('فتح الإعدادات'),
  //             ),
  //           ElevatedButton(
  //             onPressed: () {
  //               Navigator.of(context).pop();
  //             },
  //             child: Text('إغلاق'),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
  void openNotificationSettings() {
     openNotificationSettings();
  }
  @override
  Widget build(BuildContext context) {

    // getcheckNotificationStatus();
    return   Scaffold(
      key: _scaffoldKey,

      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        actions: [
          Container(
              margin: const EdgeInsets.only(top: 8),

              child: const Text("اعدادات المستخدم",style: TextStyle(fontSize: 22,color: Colors.black,fontWeight: FontWeight.bold),)
          ),
          Container(
            margin: const EdgeInsets.only(top: 5),
            child:     IconButton(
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

          children:  [
            const SizedBox(height: 20,),
            const ProfileImageWithName(),
            const SizedBox(height: 40,),
            Column(
              children:  [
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
                ProfileButton(title: "المعلومات الشخصية",color: Colors.red,icon:  ImageLinksConstant.atIcon,
                        onPress: (){
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  EditProfileScreen()));
                                    },
                            ),



                // myUsersApp_Provider.userApp.role=='user'?
                // ProfileButton(title: "سياراتي",icon:  ImageLinksConstant.carIcon2 ,
                //               onPress: (){
                //                                   Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  MyCarMainPAge()));
                //                           },
                //           )
                //     :
                //     SizedBox.shrink()
                // ,



                // ProfileButton(title: "تغيير رمز الامان",color: Colors.green,icon:  ImageLinksConstant.lockIcon ,
                //                   onPress: (){
                //                     _displayTextInputDialog(context,authService,myUsersAppProvider);
                //
                //                   },
                //                     ),
                // ProfileButton(title: "تسجيل خروج",color: Colors.red,icon:  ImageLinksConstant.deleteAccountIcon,onPress: (){
                //   authService.logOut(context,mounted);
                // },),



                //Image.asset("assets/toolsbi/exitbutton.png",height: 16,)
                NotiButton(
                  title: "صلاحيات الإشعارات",
                  notificationsEnabledMsg:notificationsEnabledMsg,
                  color: Colors.green,
                  icon: ImageLinksConstant.bell,
                  notificationsEnabled: notificationsEnabled, // Pass the state here
                  onPress: () async {
                    if (notificationsEnabled) {
                      showNotificationStatus(context, 'الإشعارات مفعّلة. أنت تتلقى الإشعارات.');
                    } else {
                      showNotificationStatus(context, 'الإشعارات غير مفعّلة. يمكنك تفعيلها من هنا.', openSettings: true);
                    }
                  },
                ),
                ImageButton(
                  title: "صلاحيات الصور",
                  color: Colors.green,
                  icon: ImageLinksConstant.galleryIcon, // Pass the state here
                  onPress: () async {

                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  MediaPermissionHandlerPage()));


                  }, mediaStatusEnable: false, mediaStatus: '',
                ),
                // CameraButton(
                //   title: "اعدادات الصور",
                //   color: Colors.green,
                //   icon: ImageLinksConstant.galleryIcon, // Pass the state here
                //   onPress: () async {
                //
                //     Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  MediaPermissionHandlerPage()));
                //
                //
                //   }, cameraStatusEnable: false, cameraStatusMsg: '',
                // ),
                OtherPermmisioButton(
                  title: "الصلاحيات الاخرى",
                  color: Colors.green,
                  icon: ImageLinksConstant.bell,  // Pass the state here
                  onPress: () async {

                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionsSettingsPage()));
                    // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionHandlerPage()));


                  },
                ),
                /*
                  bool _mediaStatusEnable =false;
  String _mediaStatus = 'غير محدد';
                 */
                // ImageButton( title: "إعدادات الصور",
                //   mediaStatus:_mediaStatus,
                //   color: Colors.green,
                //   icon: ImageLinksConstant.bell,
                //   mediaStatusEnable: _mediaStatusEnable, // Pass the state here
                //   onPress: () async {
                //     if (_mediaStatusEnable) {
                //       showNotificationStatus(context, 'الوصول مفعل');
                //     } else {
                //       showNotificationStatus(context, 'الوصول غير مفعل', openSettings: true);
                //     }
                //   },
                // ),
                // //CameraButton
                // CameraButton( title: "إعدادات الكامرة",
                //   cameraStatusMsg:_cameraStatus,
                //   color: Colors.green,
                //   icon: ImageLinksConstant.bell,
                //   cameraStatusEnable: _cameraStatusEnable, // Pass the state here
                //   onPress: () async {
                //     if (_cameraStatusEnable) {
                //       showNotificationStatus(context, 'الوصول مفعل');
                //     } else {
                //       showNotificationStatus(context, 'الوصول غير مفعل', openSettings: true);
                //     }
                //   },
                // ),
                // GPSButton( title: "إعدادات الموقع",
                //   GPSStatusMsg:_cameraStatus,
                //   color: Colors.green,
                //   icon: ImageLinksConstant.bell,
                //   GPSStatusEnable: _cameraStatusEnable, // Pass the state here
                //   onPress: () async {
                //     if (_cameraStatusEnable) {
                //       showNotificationStatus(context, 'الوصول مفعل');
                //     } else {
                //       showNotificationStatus(context, 'الوصول غير مفعل', openSettings: true);
                //     }
                //   },
                // ),
                // DarkLightButton( title: "اعدادات المظهر",
                //   DarkLighttatusMsg:_cameraStatus,
                //   color: Colors.green,
                //   icon: ImageLinksConstant.bell,
                //   DarkLightEnable: 1, // Pass the state here
                //   onPress: () async {
                //     if (_cameraStatusEnable==2) {
                //       showNotificationStatus(context, 'الوصول مفعل');
                //     } else {
                //       showNotificationStatus(context, 'الوصول غير مفعل', openSettings: true);
                //     }
                //   },
                // ),

                ProfileButton(title: "سياسة الخصوصية",color: Colors.purple,icon:  ImageLinksConstant.fileIcon,
                  onPress: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PrivacyPolicyPage()));
                  },
                ),
                ProfileButton(title: "شروط الاستخدام",color: Colors.purple,icon:  ImageLinksConstant.fileIcon,
                  onPress: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  TermCondition()));
                  },
                ),
                ProfileButton(title: "حول التطبيق",color: Colors.blue,icon:  ImageLinksConstant.infoIcon,
                  onPress: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  AboutAppPage()));
                  },),
                ProfileButton(title: "تواصل مع ادارة التطبيق",color: Colors.blue,icon:  ImageLinksConstant.infoIcon,
                  onPress: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  EmailSender()));
                  },),
                ExitButton(title: "تسجيل خروج",color: Colors.white54, onPress:  (){
                  authService.logOut(context);
                },),
SizedBox(height: 10,),
                ProfileButton(title: "حذف الحساب",color: Colors.red,icon:  ImageLinksConstant.deleteAccountIcon,onPress:  (){ Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const DeleteAccountScreen())); },),
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  child: const Text("Version 1.2",style:   TextStyle(fontSize: 16,color: Colors.grey),),
                ),
               const SizedBox(height: 100,),
              ],
            ),

          ],
        ),
      )
    );
  }


  TextEditingController _oldTextFieldController = TextEditingController();
  TextEditingController _textFieldController = TextEditingController();
  TextEditingController _textFieldConfController = TextEditingController();
  String oldValueText='';
  String valueText='';
  String valueTextConf='';
  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();

  Future<void> _displayTextInputDialog(BuildContext context,AuthService authService,MyUsersApp_Provider myUsersAppProvider) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('قم بادخال كلمة السر الجديدة مرتين للتاكيد'),
            content:
            SizedBox(height: 160,
              child: Column(children: [
                TextField(
                  onChanged: (value) {
                    // setState(() {
                    oldValueText = value;
                    // });
                  },
                  controller: _oldTextFieldController,
                  decoration: InputDecoration(hintText: "كلمة السر القديمة"),
                ),
                TextField(
                  onChanged: (value) {
                    // setState(() {
                    valueText = value;
                    // });
                  },
                  controller: _textFieldController,
                  decoration: InputDecoration(hintText: "كلمة السر الجديدة"),
                ),
                TextField(
                  onChanged: (value) {
                    // setState(() {
                    valueTextConf = value;
                    // });
                  },
                  controller: _textFieldConfController,
                  decoration: InputDecoration(hintText: "تاكيد كلمة السر"),
                ),
                // _textFieldConfController
              ],),),

            actions: <Widget>[
              ElevatedButton(
                style:ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  //onPrimary: Colors.black,
                ),
                child: Text('الغاء العملية',style: TextStyle(color: Colors.white),),
                onPressed: () {
                  // setState(() {
                  Navigator.pop(context);
                  // });
                },
              ),
              ElevatedButton(
                style:ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  //onPrimary: Colors.black,
                ),
                child: Text('تغيير',style: TextStyle(color: Colors.white),),
                onPressed: () async {
                  // setState(() {
                  //   codeDialog = valueText;


                  if((_textFieldController.text.trim()==_textFieldConfController.text.trim())&& _textFieldController.text.trim().length>5 && _oldTextFieldController.text.trim().length>5){
                    print(_textFieldController.text.trim());
                    print(_textFieldConfController.text.trim());
                    print('change password');
                    print(myUsersAppProvider.userApp.id.toString());
                    bool res = await authService.updatePassword(_oldTextFieldController.text.trim(),_textFieldController.text.trim(),myUsersAppProvider.userApp.token.toString(),myUsersAppProvider.userApp.id.toString(),context);
                    if(res==true){
                      //await basicInfoFun.AddNewDataToDB('hisPass',{'email':myUsersAppProvider.userApp.EmailUser,'pass':_textFieldController.text.trim(),'DateCr':DateTime.now()});

                      if(mounted){}
                      authService.logOut(context,mounted);
                      Navigator.pop(context);


                    }else{
                      Navigator.pop(context);
                    }
                  }





                  // ReSignIn(_scaffoldKey.currentContext!,_auth.currentUser!.email.toString(),_textFieldController.text.toString());
                  // });
                },
              ),

            ],
          );
        });
  }

}





class ProfileImageWithName extends StatelessWidget {
  const ProfileImageWithName({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return    Column(

      children: [

    Consumer<MyUsersApp_Provider>(
    builder: (context, cart, child) {
      return
      //})
        Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(

          border: Border.all(color: Colors.blue, width: 3),
          shape: BoxShape.circle,
          image:   DecorationImage(
            fit: BoxFit.fill,
            image:
            cart.userApp.urlImageAvatar!=null ?
            Image.network(
              //userApp.urlImageAvatar!['filename'].toString()
              // '$imageload${"thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString()}',
              '$imageload${cart.userApp.urlImageAvatar!['filename'].toString()}',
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
                :
            Image.asset("assets/icons/gallery.png").image,
          ),
        ),
      );
    })
        ,
        Consumer<MyUsersApp_Provider>(
        builder: (context, cart, child) {
    return Text(cart.userApp.NameUser.toString(),style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),);
    }) ,
        SizedBox(height: 6,),

        Consumer<MyUsersApp_Provider>(
            builder: (context, cart, child) {
              return cart.userApp.role.toString()=='store'?

                Text('مدير متجر',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.blue),)
              :
                cart.userApp.role.toString()=='user'?
                Text('حساب شخصي',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.blue),)
              :
                Text('مشرف نظام',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.blue),)

              ;
            }) ,

      ],
    );
  }
}
class ProfileButton extends StatelessWidget {
final  String? title;
final  String? icon;
final  Color? color;
   var  onPress;

    ProfileButton({Key? key,this.title,this.color=Colors.black,this.onPress,this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap:onPress ,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 35,
        decoration: BoxDecoration(
            color: ColorsConstant.whiteWithGray,
            borderRadius: BorderRadius.circular(12)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children:  [
            icon.toString() == ImageLinksConstant.bell.toString()?
        Expanded(child: Row(children: [Icon(Icons.add)],))
            :
        SizedBox.shrink(),


            Text(title.toString(),style: const TextStyle(fontSize: 16,fontWeight: FontWeight.normal,),),
            const SizedBox(width: 10,),
             icon.toString() == ImageLinksConstant.bell.toString()?
              CircleAvatar(radius: 15,

                child: SvgPicture.asset(
                icon.toString(),
              color: Colors.redAccent
              ,height: 21,

                ),)
            :
             CircleAvatar(radius: 15,
               backgroundColor: color,
               child: SvgPicture.asset(
                 icon.toString()
                 ,height: 21,

               ),)

            ,
          ],
        ),
      ),
    );
  }
}
class ExitButton extends StatelessWidget {
  final  String? title;

  final  Color? color;
  var  onPress;

  ExitButton({Key? key,this.title,this.color=Colors.black,this.onPress }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap:onPress ,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 35,
        decoration: BoxDecoration(
            color: ColorsConstant.whiteWithGray,
            borderRadius: BorderRadius.circular(12)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children:  [



            Text(title.toString(),style: const TextStyle(fontSize: 16,fontWeight: FontWeight.normal,),),
            const SizedBox(width: 10,),

            CircleAvatar(radius: 15,
              backgroundColor: color,
              child: Image.asset("assets/toolsbi/exitbutton.png",height: 16,))

            ,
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
    required this.notificationsEnabled, required this.notificationsEnabledMsg, // Add this parameter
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
                      ? Icon(Icons.check_circle, color: Colors.green) // Show green check if enabled
                      : Icon(Icons.warning, color: Colors.red),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(notificationsEnabledMsg,style: TextStyle(fontSize: 12),),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10,),
            CircleAvatar(
              radius: 15,
              backgroundColor: notificationsEnabled ? Colors.green : color,
              child: notificationsEnabled
                  ? Icon(Icons.notifications_active, color: Colors.white) // Show active notification icon
                  : Icon(Icons.notifications_off, color: Colors.white), // Show disabled notification icon
            ),
          ],
        ),
      ),
    );
  }
}

class ImageButton extends StatelessWidget {
  final String? title;
  final String? icon;
  final Color? color;
  final String mediaStatus;
  final bool mediaStatusEnable; // Pass this value to control the UI
  final VoidCallback onPress;

  ImageButton({
    Key? key,
    this.title,
    this.color = Colors.black,
    required this.onPress,
    this.icon,
    required this.mediaStatusEnable, required this.mediaStatus, // Add this parameter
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
                  mediaStatusEnable
                      ? Icon(Icons.check_circle, color: Colors.green) // Show green check if enabled
                      : Icon(Icons.warning, color: Colors.red),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text('اطلع على الصلاحيات',style: TextStyle(fontSize: 12),),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10,),
            CircleAvatar(
              radius: 15,
              backgroundColor: mediaStatusEnable ? Colors.green : color,
              child: mediaStatusEnable
                  ? Icon(Icons.image, color: Colors.white) // Show active notification icon
                  : Icon(Icons.image_not_supported, color: Colors.white), // Show disabled notification icon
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
                    Icon(Icons.warning, color: Colors.red),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text('اطلع على الصلاحيات',style: TextStyle(fontSize: 12),),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10,),
            CircleAvatar(
              radius: 15,
              backgroundColor:  Colors.orange ,
              child:  Icon(Icons.pan_tool_sharp, color: Colors.white)  , // Show disabled notification icon
            ),
          ],
        ),
      ),
    );
  }
}

class CameraButton extends StatelessWidget {
  final String? title;
  final String? icon;
  final Color? color;
  final String cameraStatusMsg;
  final bool cameraStatusEnable; // Pass this value to control the UI
  final VoidCallback onPress;

  CameraButton({
    Key? key,
    this.title,
    this.color = Colors.black,
    required this.onPress,
    this.icon,
    required this.cameraStatusEnable, required this.cameraStatusMsg, // Add this parameter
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
                  cameraStatusEnable
                      ? Icon(Icons.check_circle, color: Colors.green) // Show green check if enabled
                      : Icon(Icons.warning, color: Colors.red),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(cameraStatusMsg,style: TextStyle(fontSize: 12),),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10,),
            CircleAvatar(
              radius: 15,
              backgroundColor: cameraStatusEnable ? Colors.green : color,
              child: cameraStatusEnable
                  ? Icon(Icons.camera_alt, color: Colors.white) // Show active notification icon
                  : Icon(Icons.linked_camera_rounded, color: Colors.white), // Show disabled notification icon
            ),
          ],
        ),
      ),
    );
  }
}

class GPSButton extends StatelessWidget {
  final String? title;
  final String? icon;
  final Color? color;
  final String GPSStatusMsg;
  final bool GPSStatusEnable; // Pass this value to control the UI
  final VoidCallback onPress;

  GPSButton({
    Key? key,
    this.title,
    this.color = Colors.black,
    required this.onPress,
    this.icon,
    required this.GPSStatusMsg, required this.GPSStatusEnable, // Add this parameter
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
                  GPSStatusEnable
                      ? Icon(Icons.check_circle, color: Colors.green) // Show green check if enabled
                      : Icon(Icons.warning, color: Colors.red),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(GPSStatusMsg,style: TextStyle(fontSize: 12),),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10,),
            CircleAvatar(
              radius: 15,
              backgroundColor: GPSStatusEnable ? Colors.green : color,
              child: GPSStatusEnable
                  ? Icon(Icons.location_on_rounded, color: Colors.white) // Show active notification icon
                  : Icon(Icons.location_off, color: Colors.white), // Show disabled notification icon
            ),
          ],
        ),
      ),
    );
  }
}


class DarkLightButton extends StatelessWidget {
  final String? title;
  final String? icon;
  final Color? color;
  final String DarkLighttatusMsg;
  final int DarkLightEnable; // Pass this value to control the UI
  final VoidCallback onPress;

  DarkLightButton({
    Key? key,
    this.title,
    this.color = Colors.black,
    required this.onPress,
    this.icon,
    required this.DarkLightEnable, required this.DarkLighttatusMsg, // Add this parameter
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
                  DarkLightEnable==2
                      ? Icon(Icons.check_circle, color: Colors.green)
                  :
                  DarkLightEnable==1? // Show green check if enabled
                  Icon(Icons.warning, color: Colors.orange)
                  :Icon(Icons.warning, color: Colors.red)
                  ,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(DarkLighttatusMsg,style: TextStyle(fontSize: 12),),
                  )
                ],
              ),
            ), // Show warning if disabled

            Text(
              title.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10,),
            CircleAvatar(
              radius: 15,
              backgroundColor: DarkLightEnable ==2?Colors.green:DarkLightEnable ==1 ?Colors.orange : Colors.redAccent,
              child: DarkLightEnable==2?
               Icon(Icons.camera_alt, color: Colors.white) // Show active notification icon
              :
              DarkLightEnable==2?
              Icon(Icons.camera_alt, color: Colors.white)
                  : Icon(Icons.camera_alt_outlined, color: Colors.white), // Show disabled notification icon
            ),
          ],
        ),
      ),
    );
  }
}


