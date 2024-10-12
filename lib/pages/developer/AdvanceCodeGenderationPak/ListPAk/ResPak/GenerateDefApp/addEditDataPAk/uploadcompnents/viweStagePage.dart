import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class GenertaeviweStagePage extends StatelessWidget {
  const GenertaeviweStagePage({Key? key}) : super(key: key);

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



import 'package:juhacar/model/juhacarModels/${modelName}.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ViewStagePage extends StatefulWidget {
  const ViewStagePage({Key? key}) : super(key: key);

  @override
  _ViewStagePageState createState() => _ViewStagePageState();
}

class _ViewStagePageState extends State<ViewStagePage> {

  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<GeneralProvider_provider>(context, listen: false);
    return StreamBuilder<${modelName}>(
        stream: dataBaseProvider().get${modelName}ServiceStreamerOnceByHisID(provider.${smallModelName}.id),
        builder: (BuildContext context, AsyncSnapshot<${modelName}> snapshot) {
          return snapshot.hasData == true
              ?
          Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                        Stack(
                          children: [
                            Container(
                                decoration:
                                    new BoxDecoration(color: Colors.white),
                                alignment: Alignment.center,
                                height: 124,
                                width: 124,
                                child: snapshot.data != null
                                    ? FadeInImage.assetNetwork(
                                        placeholder: 'assets/loader.gif',
                                        image: snapshot.data!.urlImageAvatar!,
                                        fit: BoxFit.fill)
                                    : Image.asset(
                                        "assets/webimg/avatarprofile/icons8-user-not-found-30.png",
                                        fit: BoxFit.cover,
                                      )
                                // Image.network(used_car.imageUrl,fit: BoxFit.fill)
                                ),


                          ],
                        )

                  ],
                )
              :
          Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(
                        "assets/webimg/avatarprofile/icons8-user-not-found-30.png",
                        height: 124,
                      ),
                    )


                  ],
                );
        });
  }

}


  """;
  }





}
