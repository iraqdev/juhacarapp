import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';
//https://www.youtube.com/watch?v=9v44lAagZCI
//https://medium.com/@fernnandoptr/how-to-get-users-current-location-address-in-flutter-geolocator-geocoding-be563ad6f66a
//get location
//open map in flutter
//https://codelabs.developers.google.com/codelabs/google-maps-in-flutter#2
//https://www.youtube.com/watch?v=LnZyorDeLmQ
//https://medium.com/@hello_chirag/integrating-google-maps-in-a-flutter-app-a-step-by-step-guide-8f1e2cc4fcc0
//https://www.youtube.com/watch?v=EYcslTjRqCY     set image in marker
//lunch whatsaap mobile
//https://www.youtube.com/watch?v=gU7ZxYN03fU
class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}
class old_create_Attributes_screen extends StatefulWidget {
  const old_create_Attributes_screen({super.key});

  @override
  State<old_create_Attributes_screen> createState() => _old_create_Attributes_screenState();
}

class _old_create_Attributes_screenState extends State<old_create_Attributes_screen> {


  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
  late SettingDepartmentModel settingDepartmentModel ;
  List<CompoModel> ListGovermante=[];
  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode=0;
  @override
  void initState() {
    super.initState();

    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());

    AddEditMode = generalProvider.viewStoresModelAddEdit;
    // settingDepartmentModel = gSpecialLocalDataProvider.
    checkStatus();
  }

  Future<void> checkStatus()async {
    Future.delayed(Duration(milliseconds: 500),(){
      // if(_StoresMob.text.isNotEmpty &&_StoresFB.text.isNotEmpty    ){
      //   globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      // }else{
      //   globalKeyStatusForm_Provider.setKeyFormStateGK(false);
      // }
    });

  }







  @override
  Widget build(BuildContext context) {
    return
      Form(
        onChanged: () {
          setState(() {
            print('from form ${keyFS.currentState!.validate()}');
            globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());

            if(AddEditMode==1){
              storeModel.photoF = generalProvider.storesModel.photoF;

            }



            generalProvider.setViewStoresModelAddEdit(AddEditMode, storeModel);
          });
        },
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
        key: keyFS, //

        child: Column(
          children: [
            const SizedBox(
              height: 32,
            ),
            Text('asd'),
            const SizedBox(height: 20,),




          ],
        ),
      );
  }
}




