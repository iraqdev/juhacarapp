
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';


void ShowBottomSheetAddedThreeOption(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildOption(
                context: context,
                title: 'انشاء منشور',
                iconPath: ImageLinksConstant.adsIcon,//adsgreen,
                onTap: () {

                  CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
                  AddADSFunServicesG(context,1,coreMainModel,false);

                  //       case 0:
                  //         {

                  //         }
                  //         break;
                  //       case 1:
                  //         {

                  //         }
                  //         break;
                  //       case 2:
                  //         {

                  //         }
                },
              ),
              _buildOption(
                context: context,
                title: 'انشاء سؤال',
                iconPath: ImageLinksConstant.askJuha2Icon,
                onTap: () {
                  CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
                  coreMainModel.CoreOrAsk='ask';
                  // AddADSFunServicesG(context,1,coreMainModel,false);
                  AddASKFunServicesG(context,1,coreMainModel,false,'select','select','','AskStage');
                },
              ),
              _buildOption(
                context: context,
                title: 'انشاء رييلز',
                iconPath: ImageLinksConstant.reelsadd,
                onTap: () {
                  CoreMainModel coreMainModel =  new CoreMainModel.fromMap( CoreMainModel.staticToJsonID());
                  coreMainModel.JustReel = true;
                  AddRLSFunServicesG(context, 1, coreMainModel, false);
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
void ShowBottomSheetsettingThreeOption(BuildContext context) {
  MyUsersApp_Provider   myUsersApp_Provider =
  Provider.of<MyUsersApp_Provider>(context, listen: false);
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if(myUsersApp_Provider.userApp.role.toString()=='store')
              _buildOption(
                context: context,
                title: 'ادارة المنشورات',
                iconPath: ImageLinksConstant.adsIcon,//adsgreen,
                onTap: () {
                  Navigator.of(context).pushNamed('/yourMarket');
                },
              ),
              _buildOption(
                context: context,
                title: 'ادارة اسئلة جحا',
                iconPath: ImageLinksConstant.askJuha2Icon,
                onTap: () {
                  GoToASK(context);
                },
              ),
              _buildOption(
                context: context,
                title: 'اداراة الرييلزات',
                iconPath: ImageLinksConstant.reelsadd,
                onTap: () {
                  Navigator.of(context).pushNamed('/Listuserreels');
                },
              ),
              // _buildOption(
              //   context: context,
              //   title: 'خطة الاشتراك',
              //   iconPath: ImageLinksConstant.rocket,
              //   onTap: () {
              //         // Navigator.of(context).pushNamed('/MainWalletStage');
              //         //AdsMangerScreen
              //   },
              // ),
              // _buildOption(
              //   context: context,
              //   title: 'مساعدة',
              //   iconPath: ImageLinksConstant.hearPersonIcon,
              //   onTap: () {
              //     // Navigator.of(context).pushNamed('/MainWalletStage');
              //     //AdsMangerScreen
              //   },
              // ),

            ],
          ),
        ),
      );
    },
  );
}
void ShowBottomSheetForBackOffice(BuildContext context,StoresModel storesModel) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildOption(
                context: context,
                title: 'حذف المستخدمين',
                iconPath: ImageLinksConstant.userAddIcon,//adsgreen,
                onTap: () {
                  // Navigator.of(context).pushNamed('/yourMarket');
                },
              ),
              _buildOption(
                context: context,
                title: 'اضافة مستخدم',
                iconPath: ImageLinksConstant.userAddIcon,
                onTap: () {
                  // GoToASK(context);
                },
              ),
              _buildOption(
                context: context,
                title: 'حذف المتجر',
                iconPath: ImageLinksConstant.storeIcon,
                onTap: () {
                  _showDeleteDialog(context,storesModel);
                  // Navigator.of(context).pushNamed('/Listuserreels');
                },
              ),
              // _buildOption(
              //   context: context,
              //   title: 'خطة الاشتراك',
              //   iconPath: ImageLinksConstant.rocket,
              //   onTap: () {
              //         // Navigator.of(context).pushNamed('/MainWalletStage');
              //         //AdsMangerScreen
              //   },
              // ),
              // _buildOption(
              //   context: context,
              //   title: 'مساعدة',
              //   iconPath: ImageLinksConstant.hearPersonIcon,
              //   onTap: () {
              //     // Navigator.of(context).pushNamed('/MainWalletStage');
              //     //AdsMangerScreen
              //   },
              // ),

            ],
          ),
        ),
      );
    },
  );
}
void _showDeleteDialog(BuildContext context,StoresModel storesModel) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('حذف المتجر'),
          content: Text('هل انت متاكد من عملية الحذف؟'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('تراجع'),
            ),
            TextButton(
              onPressed:() async{
                GStoreListManagement_provider gRefreshWidget_providerProv = Provider.of<GStoreListManagement_provider>(context, listen: false);
                await  gRefreshWidget_providerProv.removeStroeFroListStoreByID(context, storesModel);
                if(  Navigator.of(context).canPop()){
                  Navigator.of(context).pop();
                }
                if(  Navigator.of(context).canPop()){
                  Navigator.of(context).pop();
                }
                if(  Navigator.of(context).canPop()){
                  Navigator.of(context).pop();
                }

              }  ,
              child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
            ),
          ],
        ),
      );
    },
  );
}
Widget _buildOption({
  required BuildContext context,
  required String title,
  required String iconPath,
  required VoidCallback onTap,
}) {
  return ListTile(
    leading: SvgPicture.asset(
      iconPath,
      width: 30,
      height: 30,
    ),
    title: Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    ),
    onTap: onTap,
  );
}

GoToASK(BuildContext context) async {

  Navigator.of(context).pushNamed('/ASKStage');
}