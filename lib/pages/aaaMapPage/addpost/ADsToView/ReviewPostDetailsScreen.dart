import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

import 'widgets/descriptionText_widget.dart';
import 'widgets/image_slider_widegetReviewer.dart';
import 'widgets/list_data_info_widget.dart';
import 'widgets/top_data_info_widget.dart';


class ReviewPostDetailsScreen extends StatefulWidget {
  const ReviewPostDetailsScreen({Key? key}) : super(key: key);

  @override
  State<ReviewPostDetailsScreen> createState() => _ReviewPostDetailsScreenState();
}

class _ReviewPostDetailsScreenState extends State<ReviewPostDetailsScreen> {

  late CoreMainModel coreMainModelFormData ;


  List<SettingDepartmentModel> ListDepartment =[];
  List<SettingCategoriesModel> ListCategories =[];

  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late SettingSchemaModel settingSchemaModel;// = SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());
  List<Widget> ListFieldWidget = [];

  Map<String,List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =  {};
  List<SettingSchemaDetailsModel> listSettingSchemaDetailsModel = [];
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModelJustSelected = [];



  String token='';
  int AddEditMode = 0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    //ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();

    //storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    AddEditMode = generalProvider.viewCoreMainModelAddEdit;

    //SettingDepartmentModel settingDepartmentModel =storeModel.ListDepartmentActive![0];// SettingDepartmentModel.fromMap();
    //ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();

    coreMainModelFormData         = generalProvider.coreMainModel;

    settingSchemaModel            = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere((element) => (element.CategurayId == coreMainModelFormData.CategoryId.toString() && element.OperationId == 'supply' && element.SchemaStatus=='Ready'),  orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
    if(settingSchemaModel.id.toString().isEmpty){
      settingSchemaModel            = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere((element) => (element.DepartmentId == coreMainModelFormData.DepartmentId.toString()   && element.SchemaStatus=='Ready'),  orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
    }
    lATitlePropertyForAllAppModel = gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
    lAValuePropertyForAllAppModel = gSpecialLocalDataProvider.LAValuePropertyForAllAppModel.toList();
    //coreMainModelFormData.ListAttributes[0]
    // mapListAValuePropertyForAll   = gSpecialLocalDataProvider.mapListAValuePropertyForAll;
    buildListAttributes();
  }
  buildListAttributes(){
    coreMainModelFormData.ListAttributes!.forEach((elementCoreAttributes) {
      elementCoreAttributes.AValueString = lAValuePropertyForAllAppModel.firstWhere((elementAValue) => elementAValue.id.toString()==elementCoreAttributes.AValueId,orElse: ()=>AValuePropertyForAllAppModel.fromMap(AValuePropertyForAllAppModel.staticToJsonID()) ).getTransEnAr('AValueDescpAr', 'ar').toString();//
    });
  }
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {

    return   Scaffold(

      key: scaffoldKey,
backgroundColor: Colors.white,
      body:
      SingleChildScrollView(
        child:  Column(
          children:   [
            ImagesSliderReviewer(),
              TopDataInfo(coreMainModel:coreMainModelFormData ,),
            ListDataInfo(coreMainModel:coreMainModelFormData,
              lATitlePropertyForAllAppModel: lATitlePropertyForAllAppModel ,
              lAValuePropertyForAllAppModel:lAValuePropertyForAllAppModel,
                settingSchemaModel:settingSchemaModel
            ),
            coreMainModelFormData.Description.toString().trim().isEmpty?SizedBox.shrink():   DescriptionText(coreMainModel:coreMainModelFormData ,),
            // const  ShearNow(),
            //   AdsOwner(coreMainModel:coreMainModelFormData ,),
             // AddAds(coreMainModel:coreMainModelFormData ,),
            const SizedBox(height: 100,),
          ],
        ),
      ),
    );
  }


}













