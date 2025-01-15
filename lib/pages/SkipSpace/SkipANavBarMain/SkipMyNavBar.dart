import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/ConversationCenter/MainConversationCenterPage.dart';
import 'package:juhacar/pages/aaaMapPage/ProfileStoreOrUserDir/MainProfileStoreOrUser.dart';
import 'package:juhacar/pages/aaaMapPage/search/search_screen.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';

class SkipMyNavBar extends StatefulWidget {
  const SkipMyNavBar({Key? key}) : super(key: key);

  @override
  State<SkipMyNavBar> createState() => _SkipMyNavBarState();
}

class _SkipMyNavBarState extends State<SkipMyNavBar> {


  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double navBarHeight = screenHeight * 0.1; // 12% of the screen height
    //Responsive.isMobile(context)? fontSize:fontSize-8,
    double iconSize =Responsive.isMobile(context)? screenWidth * 0.08:(screenWidth * 0.08)-10; // Icon size as a percentage of screen width
    double fontSize = screenWidth * 0.030; // Font size as a percentage of screen width
    double sidePadding = screenWidth * 0.04; // 5% of the screen width
    double bottomPadding = screenHeight * 0.02; // 2.5% of the screen height

    return Container(
      width: screenWidth,
      height:Responsive.isTablet(context)? navBarHeight+7:navBarHeight,
      padding: EdgeInsets.only(left: sidePadding, right: sidePadding, bottom: Responsive.isTablet(context)? bottomPadding-7:bottomPadding),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          //profile
          InkWell(
            onTap: () {
              // Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
              Navigator.of(context).pushNamed('/skipprofile');
            },
            child:
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.menu,size: 32,),
              ],
            )
          ),
          const SizedBox(width: 20),

          //search
          InkWell(
            onTap: () {
              // Navigator.of(context).pushNamed('/MarketsScreen');
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SearchScreen()));
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  ImageLinksConstant.searchFlat ,//userProvider.userApp.role == 'store' ? ImageLinksConstant.askJuha2Icon : ImageLinksConstant.offersIcon,
                  fit: BoxFit.contain,
                  color: Colors.black38,
                  height: iconSize,
                  width: iconSize,
                ),
                const SizedBox(height: 8),
                Text(
                  'بحث',// userProvider.userApp.role == 'store' ? 'المتاجر' : 'العروض',//'اجوبة جحا'
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: fontSize,
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    height: 1.12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),

          //old profile
          // InkWell(
          //   onTap: () {
          //     Navigator.of(context).pushNamed('/profile');
          //   },
          //   child: Column(
          //     mainAxisSize: MainAxisSize.min,
          //     mainAxisAlignment: MainAxisAlignment.end,
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     children: [
          //       SvgPicture.asset(
          //         ImageLinksConstant.userProfileIcon,
          //         fit: BoxFit.contain,
          //         height: iconSize,
          //         width: iconSize,
          //       ),
          //       const SizedBox(height: 8),
          //       Text(
          //         'الاعدادات',
          //         textAlign: TextAlign.center,
          //         style: TextStyle(
          //           color: Colors.grey,
          //           fontSize: fontSize,
          //           fontFamily: 'Cairo',
          //           fontWeight: FontWeight.w700,
          //           height: 1.12,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // const SizedBox(width: 20),


          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
              ),
            ],
          ),
          const SizedBox(width: 20),



          //Store
          InkWell(
            onTap: () {
              // Navigator.of(context).pushNamed('/MarketsScreen');
              Navigator.of(context).pushNamed('/MarketsScreen');
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  ImageLinksConstant.storeIcon ,//userProvider.userApp.role == 'store' ? ImageLinksConstant.askJuha2Icon : ImageLinksConstant.offersIcon,
                  fit: BoxFit.contain,
                  height: iconSize,
                  width: iconSize,
                ),
                const SizedBox(height: 8),
                Text(
                  'المتاجر',// userProvider.userApp.role == 'store' ? 'المتاجر' : 'العروض',//'اجوبة جحا'
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: fontSize,
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    height: 1.12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          //home
          InkWell(
            onTap: () {
              //RefreshWidget_provider
              MyUsersApp_Provider userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);

              GRefreshWidget_provider gRefreshWidget_providerProv = Provider.of<GRefreshWidget_provider>(context, listen: false);




              gRefreshWidget_providerProv.get_lReelsInCoreMainModel(userProvider.userApp.token.toString(), 0, 30);
              GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
              gRefreshWidget_providerProv.get_CartCatagurySellConainer(context,gSpecialLocalDataProvider.ListSettingCategoriesModel.toList());
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  ImageLinksConstant.homecircle,
                  fit: BoxFit.contain,
                  height: iconSize,
                  width: iconSize,
                ),
                const SizedBox(height: 8),
                Text(
                  'الرئيسية',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: fontSize,
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    height: 1.12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
