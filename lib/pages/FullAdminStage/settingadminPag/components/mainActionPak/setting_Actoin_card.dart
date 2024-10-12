

import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/widgets/language_picker_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

// import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class SettingActionCard extends StatefulWidget {
  SettingActionCard({
    Key? key,
    required this.title,
    required this.svgSrc,
    required this.iconsettingData,
    required this.amountOfFiles,
    required this.indexActoin,
  }) : super(key: key);
  final String title, svgSrc, amountOfFiles;
  final IconData iconsettingData;
  final int indexActoin;
  @override
  State<SettingActionCard> createState() => _SettingActionCardState();
}

class _SettingActionCardState extends State<SettingActionCard> {

  AuthService authService = new AuthService();

  @override
  Widget build(BuildContext context) {
    final myUsersAppProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
       //final providerViewEditBasicInfopersonal =   Provider.of<ViewEditBasicInfopersonal>(context, listen: false);
    return
      Container(
      margin: EdgeInsets.only(top: defaultPadding),
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
        borderRadius: const BorderRadius.all(
          Radius.circular(defaultPadding),
        ),
      ),
      child:
      Row(
        children: [
          SizedBox(
            height: 20,
            width: 20,
            child: kIsWeb==true?Icon(widget.iconsettingData) : SvgPicture.asset(widget.svgSrc),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widSutitle(context),
              ),
            ),
          ),
          widget.indexActoin==1
          ? LanguagePickerWidget()
          :IconButton(icon: Icon(widget.indexActoin==50?Icons.exit_to_app:Icons.edit),onPressed: ( ){
            if(widget.indexActoin==50){
              authService.logOut(context,mounted);
            }
            if(widget.indexActoin==2){

              _displayTextInputDialog(context,authService,myUsersAppProvider);




            }
           // providerViewEditBasicInfopersonal.setviewEditBasicInfoPersonalFlage(indexInfo);
          },)
        ],
      ),
    );
  }
 List<Widget> widSutitle(context){
    return   widget.indexActoin==1?
   [Text(
     widget.title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
    Text(
      "لغة التطبيق",
    // AppLocalizations.of(
    // context)!
    //     .languageapp,
    style: Theme.of(context)
        .textTheme
        .bodySmall!
        .copyWith(color: Colors.white70),
    )] :
   [Text(
     widget.title,
   maxLines: 1,
   overflow: TextOverflow.ellipsis,
   ) ];
  }


  TextEditingController _oldTextFieldController = TextEditingController();
  TextEditingController _textFieldController = TextEditingController();
  TextEditingController _textFieldConfController = TextEditingController();
  String oldValueText='';
  String valueText='';
  String valueTextConf='';
  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();
  Future<void> _displayTextInputDialog(BuildContext context,AuthService authService,MyUsersApp_Provider myUsersAppProvider) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('قم بادخال كلمة السر الجديدة مرتين للتاكيد'),
            content:
                SizedBox(height: 150,
                child: Column(children: [
                  TextField(
                    onChanged: (value) {
                      // setState(() {
                      oldValueText = value;
                      // });
                    },
                    controller: _oldTextFieldController,
                    decoration: InputDecoration(hintText: "كلمة السر القديمة"),
                  ),
                  TextField(
                    onChanged: (value) {
                      // setState(() {
                      valueText = value;
                      // });
                    },
                    controller: _textFieldController,
                    decoration: InputDecoration(hintText: "كلمة السر الجديدة"),
                  ),
                  TextField(
                    onChanged: (value) {
                      // setState(() {
                      valueTextConf = value;
                      // });
                    },
                    controller: _textFieldConfController,
                    decoration: InputDecoration(hintText: "تاكيد كلمة السر"),
                  ),
                  // _textFieldConfController
                ],),),

            actions: <Widget>[
              ElevatedButton(
                style:ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  //onPrimary: Colors.black,
                ),
                child: Text('الغاء العملية',style: TextStyle(color: Colors.white),),
                onPressed: () {
                  // setState(() {
                    Navigator.pop(context);
                  // });
                },
              ),
              ElevatedButton(
                style:ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  //onPrimary: Colors.black,
                ),
                child: Text('تغيير',style: TextStyle(color: Colors.white),),
                onPressed: () async {
                  // setState(() {
                  //   codeDialog = valueText;


                  if((_textFieldController.text.trim()==_textFieldConfController.text.trim())&& _textFieldController.text.trim().length>5 && _oldTextFieldController.text.trim().length>5){
                    print(_textFieldController.text.trim());
                    print(_textFieldConfController.text.trim());

                    // final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
                    // User? currentUser = firebaseAuth.currentUser;
                    print('change password');
                    print(myUsersAppProvider.userApp.id.toString());
                   bool res = await authService.updatePassword(_oldTextFieldController.text.trim(),_textFieldController.text.trim(),myUsersAppProvider.userApp.token.toString(),myUsersAppProvider.userApp.id.toString(),context);
                   if(res==true){
                    //await basicInfoFun.AddNewDataToDB('hisPass',{'email':myUsersAppProvider.userApp.EmailUser,'pass':_textFieldController.text.trim(),'DateCr':DateTime.now()});

                    if(mounted){

                    }
                      authService.logOut(context,mounted);
                      Navigator.pop(context);


                    }else{
                      Navigator.pop(context);
                    }
                  }





                   // ReSignIn(_scaffoldKey.currentContext!,_auth.currentUser!.email.toString(),_textFieldController.text.toString());
                  // });
                },
              ),

            ],
          );
        });
  }


}
