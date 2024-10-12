import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import 'FormBuildCart/FormBuildCartPage.dart';

var uuid = Uuid();

class ListViewUserManagerPage extends StatelessWidget {
  const ListViewUserManagerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final promanageGenerateMod_Provider =
        Provider.of<ManageGenerateMod_Provider>(context, listen: false);

    return Consumer<ManageGenerateMod_Provider>(
        builder: (context, cart, child) {
      return Container(
        padding: EdgeInsets.all(defaultPadding),
        decoration: BoxDecoration(
          color: secondaryColor,
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "All Property in Model",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Expanded(
               //double.infinity,
              child:
              ReorderableListView(
                  onReorder: (int oldIndex, int newIndex){

                    print(oldIndex);
                    print(newIndex);
                    promanageGenerateMod_Provider.ReorderListGer(oldIndex,newIndex);
                    // if (newIndex > oldIndex) {
                    //   newIndex -= 1;
                    // }
                    // final GenerateMod item = promanageGenerateMod_Provider.ListgenerateMod.removeAt(oldIndex);
                    // item.Level = newIndex;
                    // promanageGenerateMod_Provider.ListgenerateMod.insert(newIndex, item);
                    // for (int i = newIndex + 1; i < promanageGenerateMod_Provider.ListgenerateMod.length; ++i) {
                    //   promanageGenerateMod_Provider.ListgenerateMod[i].Level = i;
                    // }


                    MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                    final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                    promanageGenerateMod_Provider.ListgenerateMod.forEach((element) async {
                      await basicInfo.updateDocFun(GenerateMod.staticNameCollection(),element.id.toString() ,element.toJsonForUpdateLevel(),myUsersApp_Provider.userApp.token.toString() ,context);
                    });





                  },
                  scrollDirection: Axis.vertical,
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  children:
                  List.generate(
                    cart.ListgenerateMod.length,
                        (index) {
                      return Padding(
                          key: Key('${cart.ListgenerateMod[index].id}'),
                          padding: const EdgeInsets.fromLTRB(
                              0.0, 20.0, 0.0, 16.0),
                          child: allUserDataRow(cart.ListgenerateMod[index],    promanageGenerateMod_Provider, context)
                      );
                    },
                  )
              )

            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical:
                          defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {
                    // GenerateMod gen=  new GenerateMod.fromMapID('', GenerateMod.staticToJsonID());
                    //
                    // gen.idTable=promanageGenerateMod_Provider.mainTableModel.id;
                    //
                    // promanageGenerateMod_Provider.AddItemListGenerateModType(gen);
                    //


                    if(promanageGenerateMod_Provider.mainTableModel.id!.isNotEmpty){
                      GenerateMod gen=  new GenerateMod.fromMapID('', GenerateMod.staticToJsonID());

                      gen.idTable=promanageGenerateMod_Provider.mainTableModel.id;



                      MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                      final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                      gen.forShow=true;
                      gen.ForEnter=true;
                      gen.Level = promanageGenerateMod_Provider.ListgenerateMod.length;
                      String id =  await basicInfo.addAnyDocWithRetFun(GenerateMod.staticNameCollection(), gen.toJson(),myUsersApp_Provider.userApp.token.toString(),[],context);


                      gen.id = id;
                      // gen.Level = promanageGenerateMod_Provider.ListgenerateMod.length>0?promanageGenerateMod_Provider.ListgenerateMod.last.Level!+1:0;
                      promanageGenerateMod_Provider.AddItemListGenerateModType(gen);

                    }else{
                      showSnackBar(
                        context,
                        'Model select is empty',
                      );
                    }

                  },
                  icon: Icon(Icons.add),
                  label: Text("اضافة جديد"),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

Future<void> _launchInWebViewWithJavaScript(String url) async {
  if (await canLaunch(url)) {
    await launch(
      url,
      forceSafariVC: true,
      forceWebView: true,
      enableJavaScript: true,
    );
  } else {
    throw 'Could not launch $url';
  }
}

Future<void> _makePhoneCall(String url) async {
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

Widget allUserDataRow(GenerateMod generateMod,
    ManageGenerateMod_Provider promanageGenerateMod_Provider, context) {
  bool actionDo = false;
  return

    FormBuildCart(generateMod:generateMod);



}



