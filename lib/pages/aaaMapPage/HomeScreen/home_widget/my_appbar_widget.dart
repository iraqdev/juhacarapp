import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/SocketServices/socket.dart';

import 'package:juhacar/pages/aaaMapPage/ConversationCenter/MainConversationCenterPage.dart';

import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';
import 'package:juhacar/widgets/AddThreeOptionCoreAskReels.dart';
import 'package:provider/provider.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({Key? key}) : super(key: key);

  static const colorHeader = AppTheme.pearlSlate;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 18, right: 23, top: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //logo
          SizedBox(
              height: 60,
              width: 100,
              child: Consumer<SocketService>(builder: (context, cart, child) {
                //SocketService
                // if(cart.serverStatus == ServerStatus.Offline){
                //   Future.delayed(Duration(milliseconds: 500),(){
                //     final socketService = Provider.of<SocketService>(context, listen: false);
                //     MyUsersApp_Provider myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
                //     socketService.connect( myUsersApp_Provider.userApp.token.toString(),
                //         myUsersApp_Provider.userApp.tokenFMC.toString()
                //     );
                //   });
                //
                // }
                return cart.serverStatus == ServerStatus.Online
                    ? SvgPicture.asset(ImageLinksConstant.logo,
                        fit: BoxFit.fitWidth)
                    : InkWell(
                        onTap: () {
                          print(cart.serverStatus.toString());
                          // final socketService = Provider.of<SocketService>(context, listen: false);
                          // MyUsersApp_Provider myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
                          // socketService.connect('GroupJuhaUsers_${myUsersApp_Provider.userApp.id}',
                          //     // "noroom",
                          //     myUsersApp_Provider.userApp.token.toString(),
                          //     myUsersApp_Provider.userApp.tokenFMC.toString()
                          // );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4.0, vertical: 4),
                          child: Icon(
                            Icons.circle,
                            color: Colors.red,
                          ),
                        ),
                      );
              })
              // ,
              ),
          Row(
            children: [
              // InkWell(
              //     onTap: (){
              //
              //       // CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
              //       // coreMainModel.JustReel=true;
              //       // AddRLSFunServicesG(context,1,coreMainModel,false);
              //       // Listuserreels
              //       Navigator.of(context).pushNamed('/Listuserreels');
              //     },
              //     child: Container(child: (),)
              // //SvgPicture.asset(ImageLinksConstant.askJuha2Icon, fit: BoxFit.cover,width: 28,)
              // ),
              // const SizedBox(
              //   width: 16,
              // ),
              // InkWell(
              //     onTap: (){
              //       // Navigate to the Log Page when the button is pressed
              //       Navigator.push(
              //         context,
              //         MaterialPageRoute(builder: (context) => LogPage()),
              //       );
              //     },
              //     child: SvgPicture.asset(ImageLinksConstant.infoGeneral, fit: BoxFit.cover,width: 28,)),
              const SizedBox(
                width: 10,
              ),

              //reels old i love
              // InkWell(
              //     onTap: (){
              //
              //       // CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
              //       // coreMainModel.JustReel=true;
              //       // AddRLSFunServicesG(context,1,coreMainModel,false);
              //       // Listuserreels
              //       Navigator.of(context).pushNamed('/Listuserreels');
              //     },
              //     child: SvgPicture.asset(ImageLinksConstant.reelsadd, fit: BoxFit.cover,width: 28,)),

              //add
              GestureDetector(
                onTap: () {
                  ShowBottomSheetAddedThreeOption(context);
                },
                child: Row(
                  children: [
                    Text(
                      'اضافة',
                      style: TextStyle(color: colorHeader),
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    SvgPicture.asset(
                      ImageLinksConstant.siquaradd,
                      fit: BoxFit.cover,
                      width: 28,
                      color: colorHeader,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              //chat
              InkWell(
                  onTap: () {
                    // Navigator.of(context).pushNamed('/MassageHomeScreen');
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => const MainConversationCenter()));
                  },
                  child: SvgPicture.asset(
                    ImageLinksConstant.messageIcon,
                    fit: BoxFit.cover,
                    width: 28,
                    height: 32,
                    color: colorHeader,
                  )),
              const SizedBox(
                width: 10,
              ),
              //noti
              InkWell(
                onTap: () async {
                  bool granted =
                      await PermissionHelper.requestNotificationPermission(
                          context);
                  if (granted) {
                    Navigator.of(context).pushNamed('/notification-page');
                  } else {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => PermissionAndroidPage()));
                  }
                },
                child: Consumer<GSpecialLocalDataProvider>(
                    builder: (context, gSpecialLocalDataProvider, child) {
                  return Container(
                    alignment: Alignment.center,
                    height: 30,
                    width: 30,
                    child: Stack(
                      children: [
                        SvgPicture.asset(
                          ImageLinksConstant.bell,
                          fit: BoxFit.cover,
                          width: 28,
                          color: colorHeader,
                        ),
                        Positioned(
                          top: 0,
                          left: 7,
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              gSpecialLocalDataProvider
                                  .listLocalNotificationModel
                                  .where(
                                      (test) => test.status.toString() == 'new')
                                  .toList()
                                  .length
                                  .toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
              // const SizedBox(
              //   width: 10,
              // ),
              // //menu
              // InkWell(
              //   onTap: () {
              //     Navigator.of(context).pushNamed('/profile');
              //   },
              //   child:
              //   Container(
              //
              //     height: 30,
              //     width: 30,
              //     child:Icon(Icons.menu,size: 40,)
              //     //SvgPicture.asset(ImageLinksConstant.menusvg, fit: BoxFit.cover,width: 28,  color: colorHeader,),
              //   )
              //   // Container(
              //   //     height: 28,
              //   //     width: 28,
              //   //     child: SvgPicture.asset(
              //   //       ImageLinksConstant.menusvg,
              //   //     )),
              // )
              //MainConversationCenter
            ],
          )
        ],
      ),
    );
  }
}
