

import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:provider/provider.dart';

import 'MainDeveloperAdminGroupPage.dart';
 
class LoadDataPageIniitBankAdmin extends StatefulWidget {
  const LoadDataPageIniitBankAdmin({Key? key}) : super(key: key);

  @override
  _LoadDataPageIniitState createState() => _LoadDataPageIniitState();
}

class _LoadDataPageIniitState extends State<LoadDataPageIniitBankAdmin> {



  bool loafF=true;

  @override
  void initState() {


    super.initState();
    final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    loadDtafun(myUsersApp_Provider.userApp.token.toString());



  }

  void loadDtafun(String token) async{
    final generalProvider_provider = Provider.of<GeneralProvider_provider>(context, listen: false);

    // setState(() {
    //   loafF=true;
    // });
    // try{
    //   final ogenlistBankCodeModel = await dataBaseProvider().getBankCodeModelServiceFutureList(token,0,200,{"BankCodingNumber":-1},null);
    //   final ogenlistBranchBankCodingModel = await dataBaseProvider().getBranchBankCodingModelServiceFutureList(token,0,200,{"BranchBankCodingNumber":-1},null);
    //
    //   //generalProvider_provider.setGenAllList(ogenlistBankCodingModel, ogenlistBranchBankCodingModel!, ogenlistBranchModel!);
    //
    //
    //
    //   //  final ogenlistProficiencyLevelModel = await dataBaseProvider().getProficiencyLevelModelServiceFutureList();
    //   //  ogenlistProficiencyLevelModel.sort((a,b)=> a.index!.compareTo(b.index!));
    //   // List<ProficiencyLevelModel> ogenlistProficiencyLevelModel = ogenlistProficiencyLevelModel.sort((a,b)=> a.index!.compareTo(b.index!));
    //
    //   generalProvider_provider.setGenAllList(
    //     ogenlistBankCodeModel!, ogenlistBranchBankCodingModel!
    //   );
    //
    //   setState(() {
    //     loafF=false;
    //   });
    // }catch(exp){
    //   print(exp.toString());
    //   setState(() {
    //     loafF=false;
    //   });
    // }

  }

  @override
  Widget build(BuildContext context) {
    return
      // loafF==true?
      // Scaffold(
      //   backgroundColor: Color(0xFFEAEFF4),
      //   body: Container(
      //     child: Center(
      //       child:ImageRotate()
      //       //CircularProgressIndicator(),
      //     ),
      //   ),
      // )
      //
      //     :
      MainDeveloperAdminGroupPage();
  }


}
