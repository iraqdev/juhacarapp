import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class Genratemainuploadstage extends StatelessWidget {
  const Genratemainuploadstage({Key? key}) : super(key: key);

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


import 'package:juhacar/constants.dart';
import 'package:juhacar/model/droped_file.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'DroppedFileWidget.dart';
import 'uploadstage.dart';
import 'viweStagePage.dart';
class MainUpload${modelName}Stage extends StatefulWidget {
  const MainUpload${modelName}Stage({Key? key}) : super(key: key);

  @override
  _MainUpload${modelName}StageState createState() => _MainUpload${modelName}StageState();
}

class _MainUpload${modelName}StageState extends State<MainUpload${modelName}Stage> {
  DroppedFile? droppedFilefile;

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    final provider =
    Provider.of<GeneralProvider_provider>(context, listen: false);
    return
      Container(
           height: 400 ,
           width:OrganizationWidthCartAddIn4xx - (defaultPadding*2),
         // height:cart.vieweditFlage==false?200: widthCartAddInOrganization4xx,
          margin: EdgeInsets.only(top: defaultPadding),
          padding: EdgeInsets.all(defaultPadding),
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
            borderRadius: const BorderRadius.all(
              Radius.circular(defaultPadding),
            ),
          ),
          child:

                Container(
                  //height:cart.vieweditFlage==false?200: widthCartAddInOrganization4xx,
                  child:
                  provider.view${modelName}AddEdit==1?
                  Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children:
                          AddMode()
                        )
                      :
                  Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children:
                      EditMode()
                  )

                )


      ) ;

  }


  List<Widget> EditMode(){
    print('EditMode');
    List<Widget> lw = [];

    lw.add(ViewStagePage());
    lw.add(UploadSettingImageWed(  onDroppedFile: (file)=>setState(()=>{this.droppedFilefile=file})));
    return lw;

  }

  List<Widget> AddMode(){
    print('AddMode');
    List<Widget> lw = [];
    lw.add(DroppedFileWidget(file: droppedFilefile));
    lw.add(UploadSettingImageWed(  onDroppedFile: (file)=>setState(()=>{this.droppedFilefile=file})));

    return lw;

  }

}



  """;
  }





}
