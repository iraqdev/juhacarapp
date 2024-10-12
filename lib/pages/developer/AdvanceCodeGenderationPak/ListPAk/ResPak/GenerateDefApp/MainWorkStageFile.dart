import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class MainWorkStageFile extends StatelessWidget {
  const MainWorkStageFile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 900,
        width: double.infinity,
        decoration: BoxDecoration(color: Styles.defaultDarkWhiteColor),
        child: Consumer<ManageGenerateMod_Provider>(
            builder: (context, cart, child) {
              return SelectableText.rich(
                TextSpan(
                  children: buildFile(cart),
                ),
                style: TextStyle(
                    fontFamily: 'Menlo',
                    fontWeight: FontWeight.normal,
                    fontSize: 14),
                textAlign: TextAlign.left,
                onTap: () async =>
                await Clipboard.setData(ClipboardData(text: StrExm(cart,cart.NameClass))),

                // print('Tapped'),
                toolbarOptions: ToolbarOptions(copy: true, selectAll: true),
                showCursor: true,
                cursorWidth: 2,
                cursorColor: Colors.black,
                cursorRadius: Radius.circular(5),
              );
            }));
  }

  List<TextSpan> buildFile(ManageGenerateMod_Provider cart) {
    List<TextSpan> listTS = [];

    if (cart.NameClass != '') listTS.addAll(buildImport(cart));

    return listTS;
  }

  List<TextSpan> buildImport(ManageGenerateMod_Provider cart) {

    String res = StrExm(cart,cart.NameClass);
    return [
      TextSpan(text: res, style: TextStyle(color: Colors.white)),

    ];
  }
  String  StrExm(ManageGenerateMod_Provider cart ,String modelName){

    bool hasPArent=false;
    String  parentId="";
    cart.ListgenerateMod.forEach((element) {

      if(element.itParentForThisModel==true){
        hasPArent =true;
        parentId =   element.NameVal.toString() ;
      }

    });

    bool hasUpload =false;
    String fieldLogo ="";
    cart.ListgenerateMod.forEach((element) {

      if(element.ForUpload==true){
        hasUpload =true;
        fieldLogo =   element.NameVal.toString() ;
      }

    });
    return """ 
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart';
import 'addEditDataPak/mainAddEditUploadPage.dart';
import 'mainViewDataPAk/MainViewDataAndSearchPage.dart';
class MainWorkStage${modelName}Page extends StatelessWidget {
  const MainWorkStage${modelName}Page({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Consumer<GeneralProvider_provider>(
          builder: (context, cart, child) {
            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  if (cart.view${modelName}AddEdit==0)
                  Expanded(
                      flex: 6,
                      child:   MainViewDataAndSearch${modelName}Page()),

                  // On Mobile means if the screen is less than 850 we dont want to show it
                  if (cart.view${modelName}AddEdit>0)
                    MainAddEditUpload${modelName}Page(),
                ],
              );
          });

  }
}


  """;
  }





}
