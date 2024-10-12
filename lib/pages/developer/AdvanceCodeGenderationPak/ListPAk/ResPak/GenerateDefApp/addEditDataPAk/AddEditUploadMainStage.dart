import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class MainAddEditUploadMainStage extends StatelessWidget {
  const MainAddEditUploadMainStage({Key? key}) : super(key: key);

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

import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import 'AddEditPak/MainAddEditPage.dart';
import 'uploadcompnents/mainuploadstage.dart';
class MainAddEditUpload${modelName}Page extends StatelessWidget {
  const MainAddEditUpload${modelName}Page({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;

    return


      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: OrganizationWidthCartAddIn4xx,
            padding: EdgeInsets.all(defaultPadding),
            decoration: BoxDecoration(
              color: secondaryColor,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "اضافة / تعديل",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                ${
                      hasUpload==true?
                          """
                                  SizedBox(height: defaultPadding),
                                  MainUpload${modelName}Stage(),
                          """
                      :
                          """
                          """
                   }
               
                SizedBox(height: defaultPadding),
                MainAddEdit${modelName}Page()
              ],
            ),
          ),
          // if (_size.width > (widthCartAddInOrganization4xx+ defaultPadding ))
          //   SizedBox(width:(_size.width - (widthCartAddInOrganization4xx+ defaultPadding))),
        ],
      );

  }


}



  """;
  }





}
