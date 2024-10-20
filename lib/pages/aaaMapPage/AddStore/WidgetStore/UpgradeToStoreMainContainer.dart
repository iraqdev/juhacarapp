//UpgradeToStoreMainContainer

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/AddStore/MainCreateMarket.dart';
import 'package:juhacar/pages/aaaMapPage/AddStoreShort/AddStoreShortMain.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/ask_user/ask_user_chat_screen.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
class UpgradeToStoreMainContainer extends StatelessWidget {

  const UpgradeToStoreMainContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MyUsersApp_Provider  myUsersApp_ProviderG = Provider.of<MyUsersApp_Provider>(context, listen: false);
    return InkWell(
      onTap: (){
        MyUsersApp_Provider  myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
        GeneralProvider_provider generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
        GSpecialLocalDataProvider  gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
        if(myUsersApp_Provider.userApp.role=='user'){
          StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
          storeModel.UserId = myUsersApp_Provider.userApp.id;
          generalProvider.setViewStoresModelAddEdit(1, storeModel);
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  Add_Store_Short()));
        }else if(myUsersApp_Provider.userApp.role=='store'){
          StoresModel storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());

          generalProvider.setViewStoresModelAddEdit(2, storeModel);
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  MainCreateMarket()));
        }
        // StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
        // storeModel.UserId = myUsersApp_Provider.userApp.id;
        // generalProvider.setViewStoresModelAddEdit(1, storeModel);
        // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  MainCreateMarket()));
      },
      child: Container(
        alignment: Alignment.center,
        height: 32,
        width: (MediaQuery.of(context).size.width/2)-10,
        margin: const EdgeInsets.all(5),
        // margin: const EdgeInsets.only(left: 18, right: 18, top: 24, bottom: 29),
        decoration: BoxDecoration(
          // boxShadow: [
          //   BoxShadow(
          //       color: const Color(0xFFDF0C7A).withOpacity(0.35),
          //       offset: const Offset(0, 14),
          //       blurRadius: 10),
          // ],
          gradient: const LinearGradient(
              colors: [
                Color(0xFFDF0C7A),
                Color(0xFFFE6267),
              ],
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 0.0),
              stops: [0.0, 1.0],
              tileMode: TileMode.clamp),
          borderRadius: BorderRadius.circular(8),
          color: Colors.red,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SvgPicture.asset(
                ImageLinksConstant.storeIcon,
                color: Colors.white,
              ),
            ),
              Text(
              myUsersApp_ProviderG.userApp.role=='user'?
                "ترقية الى متجر"
                    :
                'ادارة المتجر',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo-bold',
                  fontSize: 16,
                  color: Colors.white),
            )
          ],
        ),
      ),
    );
  }
}

