
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/model/generateMOd/MainTableModel.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/services.dart';

import 'ConnectToDataBAse.dart';
import 'LoadAPropertylistModel.dart';

// Create uuid object
var uuid = Uuid();

// Generate a v1 (time-based) id

/// Example without datasource
class EAddFileAndSavePageTitle extends StatelessWidget {
  const EAddFileAndSavePageTitle();

  @override
  Widget build(BuildContext context) {
    final promanageGenerateMod_Provider =
        Provider.of<ManageGenerateMod_Provider>(context, listen: false);
    final Size _size = MediaQuery.of(context).size;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            ConttectToDaTaBase(),
            LoadAPropertylistModel()
          ],
        ),
        Column(
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SizedBox(
                  width: 380,
                  child: Consumer<ManageGenerateMod_Provider>(
                      builder: (context, cart, child) {
                        return
                          MyCustomForm(
                            providerAddEditBufferProvider: cart,
                          );
                      })),
            ),
            Padding(
              padding: const EdgeInsets.all( 8.0),
              child: SizedBox(
                width: 350,
                child: ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical: defaultPadding /
                          (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {

                      if(promanageGenerateMod_Provider.NameClasssForAdd.isNotEmpty){
                        MainTableModel mt=   new MainTableModel.fromMapID('', MainTableModel.staticToJsonID());


                        mt.NameClass = promanageGenerateMod_Provider.NameClasssForAdd;

                        MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                        final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
                        String id = await basicInfo.addAnyDocWithRetFun(MainTableModel.staticNameCollection(), mt.toJson(),myUsersApp_Provider.userApp.token.toString(),[],context);
                        mt.id=id;
                        // promanageGenerateMod_Provider.a
                        promanageGenerateMod_Provider.clearForAdd();

                      }else{
                        showSnackBar(
                          context,
                          'Model name is empty',
                        );
                      }




                  },
                  icon: Icon(Icons.add),
                  label: Text("Add Model"),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SizedBox(
                width: 350,
                child: ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical: defaultPadding /
                          (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(
                        text: promanageGenerateMod_Provider.NameClass));
                  },
                  icon: Icon(Icons.add),
                  label: Text("Copy Model"),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all( 8.0),
              child: SizedBox(
                width: 350,
                child: ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical: defaultPadding /
                          (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {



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
                  label: Text("Add Item"),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}

class MyCustomForm extends StatefulWidget {
  MyCustomForm({Key? key, required this.providerAddEditBufferProvider})
      : super(key: key);
  final ManageGenerateMod_Provider providerAddEditBufferProvider;

  @override
  _MyCustomFormState createState() => _MyCustomFormState();
}

class _MyCustomFormState extends State<MyCustomForm> {
  // Create a text controller and use it to retrieve the current value

  TextEditingController myController = TextEditingController();

  @override
  void initState() {
    super.initState();

    myController.text = widget.providerAddEditBufferProvider.NameClasssForAdd.toString();
    myController.addListener(
            (){
          widget.providerAddEditBufferProvider.setNameClasssForAdd(myController.text);
        }
    );
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is removed from the widget tree.
    // This also removes the _printLatestValue listener.
    myController.dispose();
    super.dispose();
  }

  void _printLatestValue() {
    print('Second text field: ${myController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
      child: TextField(
        controller: myController,
        // clearButtonMode: OverlayVisibilityMode.editing,
        // keyboardType: TextInputType.visiblePassword,
        style: TextStyle(fontSize: 20.0, color: Styles.defaultGreenColor),
        maxLines: 1,
        // onChanged: (String? cc) {
        //   .NameVal = passwordController.text;
        //   providerAddEditBufferProvider.UpdateListGenerateModName();
        // },
        // onSubmitted:  (value) {
        //   widget..NameVal = passwordController.text;
        //   widget.providerAddEditBufferProvider.UpdateListGenerateModName();
        // },
        // onEditingComplete: () {
        //   widget..NameVal = passwordController.text;
        //   providerAddEditBufferProvider.UpdateListGenerateModName();
        // },
        decoration: InputDecoration(
          hintText: 'Name Var For Add',
          hintStyle: TextStyle(fontSize: 20.0, color: Styles.defaultGreyColor),
          // suffixIcon: InkWell(
          //   onTap: () {
          //     .NameVal = passwordController.text;
          //     providerAddEditBufferProvider.UpdateListGenerateModName(
          //         );
          //   },
          //   child: Icon(
          //     Icons.edit,
          //     color: Styles.defaultLightGreyColor,
          //   ),
          // ),
          filled: true,
          fillColor: Styles.defaultDarkWhiteColor,
          labelStyle: TextStyle(fontSize: 12),
          contentPadding: EdgeInsets.only(left: 30),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Styles.defaultGreyColor.withOpacity(0.2),
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Styles.defaultGreyColor.withOpacity(0.2),
            ),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}


