import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/hayderWid/AddCoreMainContainer.dart';
import 'package:juhacar/hayderWid/AskJuhaMainContainer.dart';
import 'package:juhacar/main.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/SkipSpace/SkipANavBarMain/SkipMyNavBar.dart';
import 'package:juhacar/pages/aaaMapPage/ANavBarMain/MyNavBar.dart';
import 'package:juhacar/pages/aaaMapPage/AddStore/WidgetStore/UpgradeToStoreMainContainer.dart';
import 'package:juhacar/pages/aaaMapPage/authPages/CompleteRegistration.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditProfileScreen.dart';
import 'package:juhacar/provider/GAChatListenerAndRoomId.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';
import 'home_widget/Department_widget.dart';
import 'home_widget/my_appbar_widget.dart';
import 'home_widget/sell_container_widget.dart';
import 'home_widget/shortvide_container_widget.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

import 'home_widget/slider_ads_widget.dart';




class SkipHomeScreenPage extends StatefulWidget {
  const SkipHomeScreenPage({Key? key}) : super(key: key);

  @override
  State<SkipHomeScreenPage> createState() => _SkipHomeScreenPageState();
}

class _SkipHomeScreenPageState extends State<SkipHomeScreenPage> {
  static const Key homeScreenKey = Key('SkipHomeScreenPageKey');


  late  GSpecialLocalDataProvider  gSpecialLocalDataProvider;
  late GeneralProvider_provider   generalProvider;// = Provider.of<GeneralProvider_provider>(context, listen: false);
  // Socket initialization

  // AppLifecycleState? _appLifecycleState;
  @override
  void initState() {
    super.initState();
    Random random = Random();
    int randomNumber = random.nextInt(100); // Generates a number between 0 and 99
    print('home screen number${randomNumber}');
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);


  }

  @override
  void dispose() {

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    MyUsersApp_Provider userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    GoToASK() async {

      Navigator.of(context).pushNamed('/ASKStage');
    }
    return Scaffold(
      key: homeScreenKey,
      backgroundColor: ColorsConstant.background,
      floatingActionButton:
      // userProvider.userApp.role=='store'?
      // MakeAdsFloatButton(myUsersApp_Provider: myUsersApp_Provider, gSpecialLocalDataProvider: gSpecialLocalDataProvider, storeModel: storeModel, generalProvider: generalProvider,)
      //     :
      AskJuhaFloatButton(onTap: (){

         GoToASK();
      },),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body:
      Stack(
        children: [
          Column(
            children: [
              const SkipMyAppBar(),
              Department(),

              Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.zero,
                    children:   [
                      // SearchBarJuha(),

                      ShortVideos(DepartmentId: '',CategoryId: '',),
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

                      SkipSellContainer(),
                      SizedBox(
                        height: 120,
                      ),
                    ],
                  ))
            ],
          ),
          Positioned(
              bottom:0,
              left: 0,
              right: 0,
              child: SkipMyNavBar())
        ]
        ,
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
    double fontSize = screenWidth * 0.045; // Keep the font size smaller for balance

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: redContainerSize + ( Responsive.isTablet(context)?67:60), // Space for the label below the red container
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
                fontSize:Responsive.isMobile(context)? fontSize:fontSize-8,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w700,
                height: 1.12,
              ),
            ),
            SizedBox(height: Platform.isAndroid ? 12 : 4), // 12px for Android, 4px for iOS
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
  final  MyUsersApp_Provider myUsersApp_Provider ;
  final  GSpecialLocalDataProvider  gSpecialLocalDataProvider;
  final  StoresModel storeModel;
  final GeneralProvider_provider   generalProvider;//
  const MakeAdsFloatButton({Key? key, required this.myUsersApp_Provider, required this.gSpecialLocalDataProvider, required this.storeModel, required this.generalProvider}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double navBarHeight = screenHeight * 0.1; // 12% of the screen height
    double iconSize = screenWidth * 0.08; // Icon size as a percentage of screen width
    double fontSize = screenWidth * 0.035; // Font size as a percentage of screen width
    double sidePadding = screenWidth * 0.04; // 5% of the screen width
    double bottomPadding = screenHeight * 0.02; // 2.5% of the screen height
    return  Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          backgroundColor: Colors.transparent,
          onPressed: () {
            CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
            AddADSFunServicesG(context,1,coreMainModel,false);
          },
          child: Container(
            padding: const EdgeInsets.all(8),

            decoration: BoxDecoration(

              boxShadow: const [
                BoxShadow(
                    color: Color(0xFFFF817F),
                    blurRadius: 15,
                    offset: Offset(0,4)
                )
              ],
              color: Colors.red, // Change the background color as needed
              borderRadius: BorderRadius.circular(18),
            ),
            child:  SvgPicture.asset(ImageLinksConstant.megaphoneIcon),

          ),
        ),
        Text("أعلن",style: TextStyle(fontSize: fontSize,fontWeight: FontWeight.bold,color: ColorsConstant.appRed),),

      ],
    );
  }
}