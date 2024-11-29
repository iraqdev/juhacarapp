import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/provider/IndexSideMenuWeb_provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/provider/MenuProController.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/responsive.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

class SideMenu extends StatelessWidget {
    SideMenu({
    Key? key,
  }) : super(key: key);
//https://www.youtube.com/watch?v=eT9wTf6HFS8

  @override
  Widget build(BuildContext context) {
    final providerIndexMainMenu =    Provider.of<IndexSideMenuWebProvider>(context, listen: false);
    final authService = AuthService();
    return Drawer(

      elevation: 0,
      child: Column(
        children: [
          DrawerHeader(
            child: SvgPicture.asset(ImageLinksConstant.logo, fit: BoxFit.fitWidth),
          ),
          Expanded(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: ListView(
                children: [
                  DrawerListTile(
                    title: "الابلاغات",
                    iconmenu: Icons.code,
                    imgButtonUrl: ImageLinksConstant.mailboxIcon,
                    imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                    indexMenu: 4,
                    press: () {
                      providerIndexMainMenu.setIndexMenu(4);
                      if (Responsive.isMobile(context)) {
                        context.read<MenuProController>().closeMenu();
                      }
                      print('menu_setting');
                    },
                  ),

                  ExpansionTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)
                          // topLeft: Radius.circular(25),
                          // topRight: Radius.circular(25),
                          // bottomRight: Radius.circular(10),
                          // bottomLeft: Radius.circular(10)
                        )),
                    title:   Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child:
                      Text(
                        "مراجعة",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),


                    children: <Widget>[
                      DrawerSubListTile(
                        title: "DashBord",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 300,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(300);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),
                      DrawerSubListTile(
                        title: "الخطة التجارية",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 310,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(310);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),
                      DrawerSubListTile(
                        title: "ادارة المستخدمين",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 320,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(320);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),

                      ExpansionTile(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)
                              // topLeft: Radius.circular(25),
                              // topRight: Radius.circular(25),
                              // bottomRight: Radius.circular(10),
                              // bottomLeft: Radius.circular(10)
                            )),
                        title:   Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child:
                          Text(
                            "المتاجر",
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),


                        children: <Widget>[
                          DrawerSubListTile(
                            title: "المتاجر",
                            iconmenu: Icons.supervised_user_circle_outlined,
                            imgButtonUrl: "assets/banks/managereQ.png",
                            imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                            indexMenu: 331,
                            press: () {
                              providerIndexMainMenu.setIndexMenu(331);
                              if (Responsive.isMobile(context)) {
                                context.read<MenuProController>().closeMenu();
                              }
                              print('menu_task');
                            },
                          ),
                          DrawerSubListTile(
                            title: "الخريطة",
                            iconmenu: Icons.supervised_user_circle_outlined,
                            imgButtonUrl: "assets/banks/managereQ.png",
                            imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                            indexMenu: 332,
                            press: () {
                              providerIndexMainMenu.setIndexMenu(332);
                              if (Responsive.isMobile(context)) {
                                context.read<MenuProController>().closeMenu();
                              }
                              print('menu_task');
                            },
                          ),
                        ],
                      ),
                      DrawerSubListTile(
                        title: "اسئلة جحا",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 340,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(340);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),
                      DrawerSubListTile(
                        title: "الكورات",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 350,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(350);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),
                      DrawerSubListTile(
                        title: "الريلزات",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 360,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(360);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),
                      DrawerSubListTile(
                        title: "البنرات",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 370,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(370);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),
                      DrawerSubListTile(
                        title: "الببلات",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 380,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(380);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),
                      DrawerSubListTile(
                        title: "التسويق",
                        iconmenu: Icons.supervised_user_circle_outlined,
                        imgButtonUrl: "assets/banks/managereQ.png",
                        imgButtonUrlInActive: "assets/banks/managereQInActive.png",
                        indexMenu: 390,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(390);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_task');
                        },
                      ),

                    ],
                  ),

                  DrawerListTile(
                    title: "برمجة التطبيق",
                    iconmenu: Icons.code,
                    imgButtonUrl: "assets/banks/settingdraw.png",
                    imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                    indexMenu: 40,
                    press: () {
                      providerIndexMainMenu.setIndexMenu(40);
                      if (Responsive.isMobile(context)) {
                        context.read<MenuProController>().closeMenu();
                      }
                      print('menu_setting');
                    },
                  ),
                  ExpansionTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)
                          // topLeft: Radius.circular(25),
                          // topRight: Radius.circular(25),
                          // bottomRight: Radius.circular(10),
                          // bottomLeft: Radius.circular(10)
                        )),
                    title:   Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child:
                      Text(
                        "البيانات الاساسية",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),


                    children: <Widget>[
                      DrawerListTile(
                        title: "الخصائص الاساسية",
                        iconmenu: Icons.abc,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 50,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(50);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),
                      DrawerListTile(
                        title: "ربط الخصائص",
                        iconmenu: Icons.link,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 52,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(52);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),
                      DrawerListTile(
                        title: "البيانات الهرمية",
                        iconmenu: Icons.account_tree_outlined,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 51,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(51);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),
                    ],
                  ),


                  ExpansionTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)
                          // topLeft: Radius.circular(25),
                          // topRight: Radius.circular(25),
                          // bottomRight: Radius.circular(10),
                          // bottomLeft: Radius.circular(10)
                        )),
                    title:   Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child:
                      Text(
                        "الاقسام والفئات",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),


                    children: <Widget>[
                      DrawerListTile(
                        title: "العمليات والغرض",
                        iconmenu: Icons.settings,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 53,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(53);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),
                      DrawerListTile(
                        title: "نشاطات النظام",
                        iconmenu: Icons.settings,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 56,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(56);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),
                      DrawerListTile(
                        title: "اقسام النظام",
                        iconmenu: Icons.settings,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 54,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(54);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),
                      DrawerListTile(
                        title: "فئات الاقسام",
                        iconmenu: Icons.settings,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 55,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(55);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),

                    ],
                  ),
                  ExpansionTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)
                          // topLeft: Radius.circular(25),
                          // topRight: Radius.circular(25),
                          // bottomRight: Radius.circular(10),
                          // bottomLeft: Radius.circular(10)
                        )),
                    title:   Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child:
                      Text(
                        "Schema",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),


                    children: <Widget>[
                      DrawerListTile(
                        title: "Schema Core",
                        iconmenu: Icons.ads_click,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 60,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(60);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),
                      DrawerListTile(
                        title: "Schema ASK",
                        iconmenu: Icons.question_answer_sharp,
                        imgButtonUrl: "assets/banks/settingdraw.png",
                        imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                        indexMenu: 61,
                        press: () {
                          providerIndexMainMenu.setIndexMenu(61);
                          if (Responsive.isMobile(context)) {
                            context.read<MenuProController>().closeMenu();
                          }
                          print('menu_setting');
                        },
                      ),

                    ],
                  ),

                  DrawerListTile(
                    title: "اعدادات شخصية",
                    iconmenu: Icons.settings,
                    imgButtonUrl: "assets/banks/settingdraw.png",
                    imgButtonUrlInActive: "assets/banks/settingdrawInActive.png",
                    indexMenu: 100,
                    press: () {
                      providerIndexMainMenu.setIndexMenu(100);
                      if (Responsive.isMobile(context)) {
                        context.read<MenuProController>().closeMenu();
                      }
                      print('menu_setting');
                    },
                  ),
                ],
              ),
            ),
          ),
          // SizedBox(height: 32,),
          if (Responsive.isMobile(context))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 20),
              child: ElevatedButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Styles.defaultLightWhiteColor,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(
                          width: 0.50, color: Color(0xFFB2B2B2)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    authService.logOut(context);
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/toolsbi/exitbutton.png",
                        height: 16,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Text(
                          'تسجيل خروج',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Color(0xFF7D7D7E),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                    ],
                  )),
            ),
          SizedBox(height: 16,),
        ],
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    // For selecting those three line once press "Command+D"
    required this.title,
    required this.imgButtonUrl,
    required this.imgButtonUrlInActive,
    required this.iconmenu,
    required this.indexMenu,
    required this.press,
  }) : super(key: key);

  final String title, imgButtonUrl, imgButtonUrlInActive;
  final IconData iconmenu;
  final int indexMenu;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return Consumer<IndexSideMenuWebProvider>(builder: (context, cart, child) {
      Color colrTxt =
          cart.index_Menu == indexMenu ? Colors.white : Color(0xFF1BBA9D);
      Color colrBack =
          cart.index_Menu == indexMenu ? Color(0xFF1BBA9D) : Colors.white;
      String WhoUrl = cart.index_Menu == indexMenu ? imgButtonUrl : imgButtonUrlInActive;

      return Padding(
        padding: const EdgeInsets.all(8.0),
        child:
        ListTile(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)
                  // topLeft: Radius.circular(25),
                  // topRight: Radius.circular(25),
                  // bottomRight: Radius.circular(10),
                  // bottomLeft: Radius.circular(10)
                  )),
          tileColor: colrBack,
          textColor: Colors.white,
          iconColor: Colors.white,
          onTap: press,
          horizontalTitleGap: 0.0,
          leading:
              Icon(iconmenu,color: colrTxt,),
          // Image.asset(
          //   WhoUrl,
          //   color: Colors.white,
          //   height: 32,
          // ),
          title: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              title,
              style: TextStyle(
                color: colrTxt,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    });
  }
}
class DrawerSubListTile extends StatelessWidget {
  const DrawerSubListTile({
    Key? key,
    // For selecting those three line once press "Command+D"
    required this.title,
    required this.imgButtonUrl,
    required this.imgButtonUrlInActive,
    required this.iconmenu,
    required this.indexMenu,
    required this.press,
  }) : super(key: key);

  final String title, imgButtonUrl, imgButtonUrlInActive;
  final IconData iconmenu;
  final int indexMenu;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return Consumer<IndexSideMenuWebProvider>(builder: (context, cart, child) {
      Color colrTxt =
      cart.index_Menu == indexMenu ? Colors.white : Color(0xFF1BBA9D);
      Color colrBack =
      cart.index_Menu == indexMenu ? Color(0xFF1BBA9D) : Colors.white;
      String WhoUrl = cart.index_Menu == indexMenu ? imgButtonUrl : imgButtonUrlInActive;

      return Padding(
        padding: const EdgeInsets.only(top: 4.0,bottom: 4.0,left: 2,right: 14),
        child:
        ListTile(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)
                // topLeft: Radius.circular(25),
                // topRight: Radius.circular(25),
                // bottomRight: Radius.circular(10),
                // bottomLeft: Radius.circular(10)
              )),
          tileColor: colrBack,
          textColor: Colors.white,
          iconColor: Colors.white,
          onTap: press,
          horizontalTitleGap: 0.0,
          leading:
          Icon(iconmenu,color: colrTxt,),
          // Image.asset(
          //   WhoUrl,
          //   color: Colors.white,
          //   height: 32,
          // ),
          title: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              title,
              style: TextStyle(
                color: colrTxt,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    });
  }
}
