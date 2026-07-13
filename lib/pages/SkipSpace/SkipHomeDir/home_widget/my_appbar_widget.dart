import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';

import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/app_theme/app_theme.dart';
import 'package:provider/provider.dart';

class SkipMyAppBar extends StatelessWidget {
  const SkipMyAppBar({Key? key}) : super(key: key);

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
              child: SvgPicture.asset(ImageLinksConstant.logo,
                  fit: BoxFit.fitWidth)

              // ,
              ),
          Row(
            children: [
              const SizedBox(
                width: 10,
              ),

              //add
              GestureDetector(
                onTap: () {
                  navigateGeustUserToLoginOrCreateAccount(context);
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
                    navigateGeustUserToLoginOrCreateAccount(context);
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
                  navigateGeustUserToLoginOrCreateAccount(context);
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
