//AddASKFunServicesG

import 'package:flutter/cupertino.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'dart:math';
void  AddASKFunServicesG(BuildContext context, int AddEditMode,CoreMainModel coreMainModel,bool itsCopy,String DepartmentId,String ASKGovernorate,String ASKMob1WhatsApp,String ComeStageORPRofileValue) {



  MyUsersApp_Provider userProviderTst = Provider.of<MyUsersApp_Provider>(context, listen: false);
  if(userProviderTst.userApp.id.toString().isEmpty){
    navigateGeustUserToLoginOrCreateAccount(context);
  }else {
    //CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
    GeneralProvider_provider   generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    if(AddEditMode==1){
      MyUsersApp_Provider myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
      coreMainModel.AddEditMode=AddEditMode;
      coreMainModel.UserId = myUsersApp_Provider.userApp.id;
      coreMainModel.UserName= myUsersApp_Provider.userApp.NameUser;
      coreMainModel.UserImg =new  MetaDataModel.fromMap(myUsersApp_Provider.userApp.urlImageAvatar?? MetaDataModel.staticToJsonID());

      coreMainModel.CoreOrAsk='ask';
      coreMainModel.UserOrStore = myUsersApp_Provider.userApp.role.toString();
      coreMainModel.JustReel = false;
      coreMainModel.Index =Random().nextInt(900) + 100; //int.parse(DateTime.now().year.toString().substring(start) +DateTime.now().month.toString()+DateTime.now().day.toString()+DateTime.now().hour.toString()+DateTime.now().minute.toString()+DateTime.now().second.toString());
      coreMainModel.DateCreated= DateTime.now().toUtc();
      coreMainModel.ListMedia=[];
      if(!itsCopy){
        GSpecialLocalDataProvider gSpecialLocalDataProvider  = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
        StoresModel storeModel    = myUsersApp_Provider.userApp.role.toString()=='store'?  StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID()):StoresModel.fromMap(StoresModel.staticToJsonID());

        //myUsersApp_Provider.userApp.role.toString()=='store'? storeModel.ListDepartmentActive![0].Department.toString() : gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((test)=>test.Index==4,orElse: ()=> SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID())).Department.toString();
        coreMainModel.DepartmentId  = DepartmentId.toString();
        coreMainModel.CategoryId = '';

        coreMainModel.StoreId=myUsersApp_Provider.userApp.role.toString()=='store'?storeModel.id:myUsersApp_Provider.userApp.id;
        coreMainModel.StoreName=myUsersApp_Provider.userApp.role.toString()=='store'?storeModel.TitleStore:myUsersApp_Provider.userApp.NameUser;
        coreMainModel.StoreImgLogo=myUsersApp_Provider.userApp.role.toString()=='store'?storeModel.StroeLogoImg!:new MetaDataModel.fromMap(myUsersApp_Provider.userApp.urlImageAvatar!);

        coreMainModel.Status_Show = 'online';
        coreMainModel.ActionBackOffice = 'pending';
        coreMainModel.ShowNumber = false;
        coreMainModel.ShowPrice = 'select';
        coreMainModel.currencyType = 'select';
        coreMainModel.ShowPrice='private';
        coreMainModel.PriceVal=0;
        coreMainModel.ListAttributes=[];


        coreMainModel.Governorate = myUsersApp_Provider.userApp.role.toString()=='store'?storeModel.StoreGovernorate.toString():myUsersApp_Provider.userApp.RegionCode.toString();
        coreMainModel.Address_location='';
        coreMainModel.Phone_Contact=myUsersApp_Provider.userApp.role.toString()=='store'?storeModel.StoreMob1WhatsApp.toString():myUsersApp_Provider.userApp.MobileUser.toString();
      }
      generalProvider.setViewCoreMainModelAddEdit(AddEditMode, coreMainModel);

      // Navigator.of(context).pushNamed('/AskJJuhaAddQuestionScreen');
      Navigator.pushNamed(
        context,
        '/AskJJuhaAddQuestionScreen',
        arguments: ComeStageORPRofileValue, // Replace with the actual value
      );
    }else {
      CoreMainModel coreMainModelForFix = CoreMainModel.fromMap(coreMainModel.toJsonID());
      coreMainModelForFix.AddEditMode=2;
      generalProvider.setViewCoreMainModelEdit(AddEditMode, coreMainModel,coreMainModelForFix);
      Navigator.pushNamed(
        context,
        '/AskJJuhaAddQuestionScreen',
        arguments: ComeStageORPRofileValue, // Replace with the actual value
      );
    }
  }

  
}
