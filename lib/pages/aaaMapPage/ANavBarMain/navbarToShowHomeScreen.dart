// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:juhacar/pages/aaaMapPage/HomeScreen/HomeScreenPage.dart';
// import 'package:juhacar/pages/aaaMapPage/addpost/AddEdit_CoreADS_FirstScreen.dart';
// import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/ask_user/ask_user_chat_screen.dart';
// import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/ask_user/ask_user_screen.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
// import 'package:juhacar/ramiwork/app_constants/localData.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
//
//
//  class BottomNavBar extends StatefulWidget {
//    const BottomNavBar({Key? key}) : super(key: key);
//
//    @override
//    State<BottomNavBar> createState() => _BottomNavBarState();
//  }
//
//  class _BottomNavBarState extends State<BottomNavBar> {
//    List<Widget> _buildScreens() {
//      return [
//          MainHomeScreen(),
//          MainHomeScreen(),
//          MainHomeScreen(),
//          MainHomeScreen(),
//          MainHomeScreen(),
//
//      ];
//    }
//    int lastIndex=4;
//    List<PersistentBottomNavBarItem> _navBarsItems() {
//      return [
//        (LocalData.isMerchant)?PersistentBottomNavBarItem(
//
//          onPressed: (p0) {
//
//          },
//          icon: SvgPicture.asset(ImageLinksConstant.adsMangIcon,color:_controller!.index==0?Colors.black: Colors.grey,fit: BoxFit.contain,),
//
//          title: "إدارة متجرك",
//          activeColorPrimary: Colors.black,
//          inactiveColorPrimary: Colors.grey,
//          textStyle: const TextStyle(fontSize: 15),
//        ):PersistentBottomNavBarItem(
//          onPressed: (p0) {
//
//          },
//          icon: SvgPicture.asset(ImageLinksConstant.userProfileIcon,color:_controller!.index==0?Colors.black: Colors.grey,fit: BoxFit.contain,),
//
//          title: "اعداداتك",
//          activeColorPrimary: Colors.black,
//          inactiveColorPrimary: Colors.grey,
//          textStyle: const TextStyle(fontSize: 15),
//        ),
//        PersistentBottomNavBarItem(
//          onPressed: (p0) {
//
//          },
//          icon: SvgPicture.asset(ImageLinksConstant.storeIcon,color:_controller!.index==1?Colors.black: Colors.grey,fit: BoxFit.contain,),
//
//          title: "المتاجر",
//            activeColorPrimary: Colors.black,
//            inactiveColorPrimary: Colors.grey,
//          textStyle: const TextStyle(fontSize: 15),
//        ),
//
//        PersistentBottomNavBarItem(
//          onPressed: (p0) {
//
//          },
//          icon: const SizedBox(
//
//          ),
//          title: " ",
//            activeColorPrimary: Colors.transparent,
//            inactiveColorPrimary: Colors.transparent,
//          textStyle: const TextStyle(fontSize: 15),
//         ),
//        (LocalData.isMerchant)?PersistentBottomNavBarItem(
//          onPressed: (p0) {
//
//          },
//          icon: SvgPicture.asset(ImageLinksConstant.askJuha2Icon,color:_controller!.index==3?Colors.black: Colors.grey,fit: BoxFit.contain,),
//
//          title: "اسأل جحا",
//          activeColorPrimary: Colors.black,
//          inactiveColorPrimary: Colors.grey,
//          textStyle: const TextStyle(fontSize: 15),
//        ):PersistentBottomNavBarItem(
//          onPressed: (p0) {
//
//          },
//          icon: SvgPicture.asset(ImageLinksConstant.offersIcon,color:_controller!.index==3?Colors.black: Colors.grey,fit: BoxFit.contain,),
//
//          title: "العروض",
//            activeColorPrimary: Colors.black,
//            inactiveColorPrimary: Colors.grey,
//      textStyle: const TextStyle(fontSize: 15),
//        ),
//        PersistentBottomNavBarItem(
//            onPressed: (p0) {
//
//            },
//          icon: SvgPicture.asset(ImageLinksConstant.homeIcon,color:_controller!.index==4?Colors.black: Colors.grey ,fit: BoxFit.contain,),
//          title: "الرئيسية",
//
//            activeColorPrimary: Colors.black,
//            textStyle: const TextStyle(fontSize: 16),
//            inactiveColorPrimary: Colors.grey
//        ),
//      ];
//    }
//    PersistentTabController? _controller;
//
//    @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _controller = PersistentTabController(initialIndex: 4);
//
//    }
//
//    @override
//    Widget build(BuildContext context) {
//      return Scaffold(
//
//        floatingActionButton:(LocalData.isMerchant)?const MakeAdsFloatButton():const AskJuhaFloatButton(),
//
//        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//        body:PersistentTabView(
//          context,
//
//          controller: _controller,
//          screens: _buildScreens(),
//          items: _navBarsItems(),
//          confineInSafeArea: true,
//
//          onItemSelected: (value) {
//            setState(() {
//
//
//            });
//          },
//          padding: const NavBarPadding.only(top: 2),
//          bottomScreenMargin:35,
//
//          backgroundColor: Colors.white, // Default is Colors.white.
//          handleAndroidBackButtonPress: true, // Default is true.
//          resizeToAvoidBottomInset: true, // This needs to be true if you want to move up the screen when keyboard appears. Default is true.
//          stateManagement: true, // Default is true.
//          hideNavigationBarWhenKeyboardShows: false, // Recommended to set 'resizeToAvoidBottomInset' as true while using this argument. Default is true.
//
//          popAllScreensOnTapOfSelectedTab: true,
//          popActionScreens: PopActionScreensType.all,
//          itemAnimationProperties: const ItemAnimationProperties( // Navigation Bar's items animation properties.
//            duration: Duration(milliseconds: 200),
//            curve: Curves.ease,
//          ),
//          screenTransitionAnimation: const ScreenTransitionAnimation( // Screen transition animation on change of selected tab.
//            animateTabTransition: true,
//            curve: Curves.ease,
//            duration: Duration(milliseconds: 200),
//          ),
//          navBarStyle: NavBarStyle.style8, // Choose the nav bar style with this property.
//        )
//      );
//    }
//  }
//
//
//  class AskJuhaFloatButton extends StatelessWidget {
//    const AskJuhaFloatButton({Key? key}) : super(key: key);
//
//    @override
//    Widget build(BuildContext context) {
//      return  GestureDetector(
//        onTap: (){
//          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const AskUserScreen()));
//
//        },
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.end,
//          children: [
//            FloatingActionButton(
//              backgroundColor: Colors.transparent,
//              onPressed: () {
//
//                Navigator.push(context, MaterialPageRoute(builder: (context)=>const AskJuhaUserChatScreen()));
//                // Add your FAB action here
//              },
//              child: Container(
//                padding: const EdgeInsets.all(8),
//
//                decoration: BoxDecoration(
//
//                  boxShadow: const [
//                    BoxShadow(
//                        color: Color(0xFFFF817F),
//                        blurRadius: 15,
//                        offset: Offset(0,4)
//                    )
//                  ],
//                  color: Colors.blue, // Change the background color as needed
//                  borderRadius: BorderRadius.circular(18),
//                ),
//                child:  SvgPicture.asset(ImageLinksConstant.carIcon),
//
//              ),
//            ),
//            Text("أسال جحا",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: ColorsConstant.appRed),),
//
//          ],
//        ),
//      );
//    }
//  }
// class MakeAdsFloatButton extends StatelessWidget {
//   const MakeAdsFloatButton({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return  GestureDetector(
//       onTap: (){
//         Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const AskJuhaUserChatScreen()));
//
//       },
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           FloatingActionButton(
//             backgroundColor: Colors.transparent,
//             onPressed: () {
//               Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const AddEdit_CoreADS_FirstScreen()));
//               // Add your FAB action here
//             },
//             child: Container(
//               padding: const EdgeInsets.all(8),
//
//               decoration: BoxDecoration(
//
//                 boxShadow: const [
//                   BoxShadow(
//                       color: Color(0xFFFF817F),
//                       blurRadius: 15,
//                       offset: Offset(0,4)
//                   )
//                 ],
//                 color: Colors.red, // Change the background color as needed
//                 borderRadius: BorderRadius.circular(18),
//               ),
//               child:  SvgPicture.asset(ImageLinksConstant.megaphoneIcon),
//
//             ),
//           ),
//           Text("أعلن",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: ColorsConstant.appRed),),
//
//         ],
//       ),
//     );
//   }
// }
//
//
