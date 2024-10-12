import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class GenerateDroppedFileWidget extends StatelessWidget {
  const GenerateDroppedFileWidget({Key? key}) : super(key: key);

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

    String smallModelName = modelName.toUnderNameClass();


    bool hasUpload =false;
    String fieldLogo ="";
    cart.ListgenerateMod.forEach((element) {

      if(element.ForUpload==true){
        hasUpload =true;
        fieldLogo =   element.NameVal.toString() ;
      }

    });
    return """ 

import 'package:juhacar/model/droped_file.dart';
import 'package:juhacar/provider/ViewEditAvatar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DroppedFileWidget extends StatelessWidget {
  final DroppedFile? file;
  const DroppedFileWidget({Key? key,required this.file}) : super(key: key);

  cancelandback(context){
    final provider = Provider.of<ViewEditAvatarProvider>(context,listen: false);
    provider.setVieweditFlage(false);
  }
  @override
  Widget build(BuildContext context) =>
      //BuildWidget();
      Column(
     mainAxisAlignment: MainAxisAlignment.start,
    children: [
      BuildWidget(),

    ],
  ); //BuildWidget();


  Widget BuildWidget(){
    if (file==null) return buildEmptyWidget('No File selected yet');
    return Image.network(
      file!.url,
      height: 124,
      width: 124,
      fit: BoxFit.cover,
      errorBuilder: (context,error, _)=> buildEmptyWidget('No Preview')

    );
  }

  Widget buildEmptyWidget(String s) => Container(
    height: 124,
    width: 124,
    color: Colors.blue.shade300,
    child: Center(child:
    Text(
      s,
      style: TextStyle(color: Colors.white,fontSize: 12),

    ),),
  );



}



  """;
  }





}
