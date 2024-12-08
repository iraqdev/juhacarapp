import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/textWidToAdsAdd.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';


class AddEdit_CoreADS_FirstScreen extends StatefulWidget {
  const AddEdit_CoreADS_FirstScreen({Key? key}) : super(key: key);

  @override
  State<AddEdit_CoreADS_FirstScreen> createState() => _AddEdit_CoreADS_FirstScreenState();
}

class _AddEdit_CoreADS_FirstScreenState extends State<AddEdit_CoreADS_FirstScreen> {


  late CoreMainModel coreMainModelFormData ;
  final TextEditingController _DepartmentSelected=TextEditingController();
  final TextEditingController _CategoriesSelected=TextEditingController();
  final TextEditingController _CoreTitle=TextEditingController();
  final TextEditingController _CoreDescrption=TextEditingController();
  final TextEditingController _CoreShowPrice=TextEditingController();
  final TextEditingController _CoreTypeCurrency=TextEditingController();
  final TextEditingController _CorePrice=TextEditingController();
  final TextEditingController _CoreGovernorate=TextEditingController();

  List<SettingDepartmentModel> ListDepartment =[];
  late SettingDepartmentModel settingDepartmentModel;
  List<SettingCategoriesModel> ListCategories =[];



  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());

  List<CompoModel> ListGovermante=[];
  int AddEditMode = 0;
  @override
  void initState() {
    super.initState();
    print('AddEdit_CoreADS_FirstScreen');
    // ListGovermante = [CompoModel('select', "select")];
    ListGovermante = [(CompoModel('بغداد', 'بغداد'))];
    ListGovermante.add(CompoModel('البصرة', 'البصرة'));
    ListGovermante.add(CompoModel('نينوى', 'نينوى'));
    ListGovermante.add(CompoModel('أربيل', 'أربيل'));
    ListGovermante.add(CompoModel('النجف', 'النجف'));
    ListGovermante.add(CompoModel('ذي قار', 'ذي قار'));
    ListGovermante.add(CompoModel('كركوك', 'كركوك'));
    ListGovermante.add(CompoModel('الأنبار', 'الأنبار'));
    ListGovermante.add(CompoModel('ديالى', 'ديالى'));
    ListGovermante.add(CompoModel('المثنى', 'المثنى'));
    ListGovermante.add(CompoModel('القادسية', 'القادسية'));
    ListGovermante.add(CompoModel('ميسان', 'ميسان'));
    ListGovermante.add(CompoModel('واسط', 'واسط'));
    ListGovermante.add(CompoModel('صلاح الدين', 'صلاح الدين'));
    ListGovermante.add(CompoModel('دهوك', 'دهوك'));
    ListGovermante.add(CompoModel('السليمانية', 'السليمانية'));
    ListGovermante.add(CompoModel('بابل', 'بابل'));
    ListGovermante.add(CompoModel('كربلاء', 'كربلاء'));
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    coreMainModelFormData  = generalProvider.coreMainModel;
    AddEditMode = generalProvider.viewCoreMainModelAddEdit;
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
    if(myUsersApp_Provider.userApp.role.toString()=='store'){
      storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
    }

    if (AddEditMode == 1) {
        settingDepartmentModel  = myUsersApp_Provider.userApp.role.toString()=='store'? storeModel.ListDepartmentActive![0]  : gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((test)=>test.Index==4,orElse: ()=> SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID()));
      ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
      if(myUsersApp_Provider.userApp.role.toString()=='store') {
      _DepartmentSelected.text = storeModel.DepartmentActive.toString();
      }else{
        _DepartmentSelected.text = settingDepartmentModel.DepartmentAr.toString();
        coreMainModelFormData.Phone_Contact=myUsersApp_Provider.userApp.MobileUser.toString();
      }
    }else{
      settingDepartmentModel = gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((test)=>test.Department.toString().trim()==coreMainModelFormData.DepartmentId.toString().trim(),orElse: ()=> SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID()));
      ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
      _DepartmentSelected.text = settingDepartmentModel.DepartmentAr.toString();
    }

    _CategoriesSelected.text =  ListCategories.firstWhere((element) => element.Categories.toString()==coreMainModelFormData.CategoryId.toString(),orElse: ()=>new SettingCategoriesModel.fromMap(SettingDepartmentModel.staticToJsonID())).CategoriesAr.toString();

    print('_CategoriesSelected' + _CategoriesSelected.text);
    _CoreTitle.text          = coreMainModelFormData.Title.toString();
    print('_CoreTitle' + _CategoriesSelected.text);
    _CoreDescrption.text     = coreMainModelFormData.Description.toString();
    print('_CoreDescrption' + _CategoriesSelected.text);

    _CorePrice.text = coreMainModelFormData.PriceVal.toString();

    _CoreGovernorate.text = coreMainModelFormData.Governorate.toString();

    lddShowPrice = [CompoModel('public', 'عام')];
    lddShowPrice.add(CompoModel('private', 'خاص'));


    lddcurrencyType.add(CompoModel('دينار', 'دينار'));
    lddcurrencyType.add(CompoModel('دولار', 'دولار'));

    _CoreShowPrice.text =lddShowPrice.firstWhere((elementShowPrice) => elementShowPrice.id.toString()==coreMainModelFormData.ShowPrice.toString(),orElse: ()=>CompoModel('select','حدد طريقة العرض')).name ;

    _CoreTypeCurrency.text = lddcurrencyType.firstWhere((elementCurrency) => elementCurrency.id.toString()==coreMainModelFormData.currencyType.toString(),orElse: ()=>CompoModel('select','حدد نوع العملة')).name ;

    checkStatus();
  }

  List<Widget> get BuildGovermanteWid {



    List<Widget> LWb = [];
    ListGovermante.forEach((element) {
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _CoreGovernorate.text = element.name.toString();
             coreMainModelFormData.Governorate=element.id.toString();
            // .StoreGovernorate =element.id.toString();
            Navigator.pop(context);
          });
        },
        child: MyDepartmentContainer(
            text: element.name.toString(),
            itsSelect: element.id.toString()== (myUsersApp_Provider.userApp.role=='store'? storeModel.StoreGovernorate.toString():coreMainModelFormData.Governorate.toString()),
            icon:'assets/juhacarimg/car.png'),
      );
      LWb.add(Wb);
    });
    return LWb;
  }
  /*
  coreMainModelFormData




globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
   */
  Future<void> checkStatus()async {
    Future.delayed(Duration(milliseconds: 500),(){
      // globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      if(
      // _CategoriesSelected.text.isNotEmpty &&
          coreMainModelFormData.CategoryId.toString().isNotEmpty &&
          coreMainModelFormData.Title.toString().isNotEmpty
      //&&   coreMainModelFormData.Description.toString().isNotEmpty


      ){
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      }else{
        globalKeyStatusForm_Provider.setKeyFormStateGK(false);
      }
     // globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
    });

  }


  @override
  void dispose() {

    print('dispose');
    super.dispose();
//
  }
  // List<Widget> get BuildDepartmentWid {
  //
  //
  //
  //   List<Widget> LWb = [];
  //   ListDepartment.forEach((element) {
  //     print(element.AssetsImg.toString());
  //     Widget Wb = GestureDetector(
  //       onTap: () {
  //         setState(() {
  //           _DepartmentSelected.text = element.DepartmentAr.toString();
  //           storeModel.DepartmentActive = _DepartmentSelected.text;
  //           storeModel.ListDepartmentActive=[];
  //           storeModel.ListDepartmentActive!.clear();
  //           storeModel.ListDepartmentActive!.add(element.toJsonID());
  //           ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==element.Department.toString().trim()).toList();
  //
  //           storeModel.ListCategories=[];
  //           _CategoriesSelected.text='';
  //           Navigator.pop(context);
  //         });
  //       },
  //       child: MyDepartmentContainer(
  //           text: element.DepartmentAr.toString(),
  //           itsSelect: element.DepartmentAr.toString()==_DepartmentSelected.text.toString(),
  //           icon:'./assets/'+element.AssetsImg.toString()),
  //     );
  //     LWb.add(Wb);
  //   });
  //   return LWb;
  // }

  List<Widget> get BuildCategoriesWid {



    List<Widget> LWb = [];
    ListCategories.forEach((element) {
      // print(element.AssetsImg.toString());
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _CategoriesSelected.text = element.CategoriesAr.toString();
            coreMainModelFormData.CategoryId = element.Categories;
            print( coreMainModelFormData.ShowPrice);
            Navigator.pop(context);
             });
        },
        child: MyCategoryContainer(
            text: element.CategoriesAr.toString(),
            itsSelect: element.CategoriesAr.toString()==_CategoriesSelected.text.toString(),
            icon:element.CategoriesLogoMain!.filename.toString(),

          token: myUsersApp_Provider.userApp.token.toString()),
      );
      LWb.add(Wb);
    });
    return LWb;
  }
  List<Widget> get BuildlddShowPriceWid {



    List<Widget> LWb = [];
    lddShowPrice.forEach((element) {
      // print(element.AssetsImg.toString());
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _CoreShowPrice.text = element.name.toString();
            coreMainModelFormData.ShowPrice = element.id;
            Navigator.pop(context);
          });
        },
        child: MyDepartmentContainer(
            text: element.name.toString(),
            itsSelect: element.name.toString()==_CoreShowPrice.text.toString(),
            icon:'assets/juhacarimg/car.png'),
      );
      LWb.add(Wb);
    });
    return LWb;
  }


  List<Widget> get BuildlddCurrencyWid {



    List<Widget> LWb = [];
    lddcurrencyType.forEach((element) {
      // print(element.AssetsImg.toString());
      Widget Wb = GestureDetector(
        onTap: () {
          // setState(() {
            _CoreTypeCurrency.text = element.name.toString();
            coreMainModelFormData.currencyType = element.id;

            Navigator.pop(context);
          // });
        },
        child: MyDepartmentContainer(
            text: element.name.toString(),
            itsSelect: element.name.toString()==_CoreTypeCurrency.text.toString(),
            icon:'assets/juhacarimg/car.png'),
      );
      LWb.add(Wb);
    });
    return LWb;
  }






bool itsNotVaildTC=false;
bool itsNotVaildPV=false;



  @override
  Widget build(BuildContext context) {
    return
      Form(
        onChanged: () {
          setState(() {
            print('from form ${keyFS.currentState!.validate()}');

            // coreMainModelFormData.DepartmentId = storeModel.DepartmentActive.toString();
            // coreMainModelFormData.CategoryId = _CategoriesSelected.text;
            coreMainModelFormData.Title = _CoreTitle.text;
            coreMainModelFormData.Description = _CoreDescrption.text;

            coreMainModelFormData.ShowPrice = lddShowPrice.firstWhere((elementShowPrice) => elementShowPrice.name.toString()==_CoreShowPrice.text.toString() ,orElse: ()=>CompoModel('select','حدد طريقة العرض')).id.toString() ;



            coreMainModelFormData.Governorate = ListGovermante.firstWhere((elementCurrency) => elementCurrency.name.toString()==_CoreGovernorate.text.toString(),orElse: ()=>CompoModel('select','حدد نوع العملة')).id ;//_CoreGovernorate.text ;

            coreMainModelFormData.currencyType = lddcurrencyType.firstWhere((elementCurrency) => elementCurrency.name.toString()==_CoreTypeCurrency.text.toString(),orElse: ()=>CompoModel('select','حدد نوع العملة')).id ;


            try{

              final priceText = _CorePrice.text;
              final price = double.tryParse(replaceHindiToArabicNumber(priceText) );

              if (price == null) {
                print("Invalid price: $priceText");
                coreMainModelFormData.PriceVal = 0;
              } else {
                coreMainModelFormData.PriceVal = price;
              }
            }catch(exp){

            }
            if(coreMainModelFormData.ShowPrice == 'public'){
              if(coreMainModelFormData.currencyType == 'select'){
                itsNotVaildTC=true;

              }else{
                itsNotVaildTC=false;
              }
              if(coreMainModelFormData.PriceVal == 0){
                itsNotVaildPV=true;
              }else{
                itsNotVaildPV=false;
              }
              if(itsNotVaildPV==true|| itsNotVaildTC==true){
                globalKeyStatusForm_Provider.setKeyFormStateGK(false);
              }else{
                globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
              }


            }else{
              globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
            }
            /*






             */
            if(AddEditMode==1){
              // storeModel.photoF = generalProvider.storesModel.photoF;

            }



            generalProvider.setViewCoreMainModelAddEdit(AddEditMode, coreMainModelFormData);
          });
        },
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
        key: keyFS, //

        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children:   [


              // AddImageContainer(),
              // const AddImageVideoButtons(),
              // const SwitchContainerWithText(),

              //القسم
              TextFieldContainerGPT(
                inputType:'String',
                maxLines: 1,
                maxLength: 80,
                isRequired: true,
                title: "القسم",isReadOnly: true,controller: _DepartmentSelected,label: "تمم تحديد قسم متجرك وفق بيانات المتجر"
                ,onTap: (){

              },),

              //الفرعي Categories
              TextFieldContainerGPT(
                  inputType:'String',
                  maxLines:  1,
                  maxLength: 80,
                  title: "القسم الفرعي",isReadOnly: true,
                  controller: _CategoriesSelected,
                  label: "القسم الفرعي",
                  isRequired: true,
                  onTap: (){


                showModalBottomSheet(
                  isDismissible: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  context: context,
                  builder: (context) {
                    return FractionallySizedBox(
                      heightFactor: 0.8,
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            width: 30,
                            height: 5,
                            decoration: BoxDecoration(
                                color: Colors.grey,
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width:
                                MediaQuery.of(context).size.width * 0.10,
                              ),
                              const Text(
                                "مالذي ترغب بعرضه",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                              IconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon:
                                  const Icon(Icons.arrow_forward_rounded))
                            ],
                          ),
                          const Divider(
                            thickness: 1,
                          ),
                          const SizedBox(
                            height: 32,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:BuildCategoriesWid,
                          ),
                          Container(
                            height: MediaQuery.of(context).size.height * 0.4,
                          ),
                        ],
                      ),
                    );
                  },
                  isScrollControlled: true,
                );

              }
              ),

              //title core
              TextFieldContainerGPT(
                  inputType:'String',maxLines:  1,
                  maxLength: 80,
                  title: "عنوان الاعلان"
                  ,isReadOnly: true,
                  controller: _CoreTitle,
                  isRequired: true,
                  label: 'عنوان الاعلان',
                  onTap: (){
                    final focusNode = FocusNode();
                    showModalBottomSheet(
                      isDismissible: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      context: context,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.8,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                width: 30,
                                height: 5,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width:
                                    MediaQuery.of(context).size.width * 0.10,
                                  ),
                                  const Text(
                                    "عنوان الاعلان",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon:
                                      const Icon(Icons.close))
                                ],
                              ),
                              const Divider(
                                thickness: 1,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: MediaQuery.of(context).viewInsets,
                                    child: TextFieldContainerWithFoucs(
                                      inputType:'String',maxLines:  1,  title: "عنوان الاعلان",isReadOnly: false,
                                      controller: _CoreTitle,
                                      label: 'عنوان الاعلان',
                                      isRequired: true,
                                      onTap: (){}, focusNode: focusNode,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height: MediaQuery.of(context).size.height * 0.4,
                              ),
                            ],
                          ),
                        );
                      },
                      isScrollControlled: true,
                    ).whenComplete(() {
                      // Clean up focus node when the modal is closed
                      // focusNode.dispose();
                    });

                    // Request focus after the modal is shown
                    Future.delayed(Duration(milliseconds: 100), () {
                      focusNode.requestFocus();
                    });
                  }),
              //الوصف
              TextFieldContainerGPT(
                  inputType:'String',
                  maxLines:  2,
                  maxLength: 255,
                  title: "وصف الاعلان",
                  isReadOnly: true,
                  controller: _CoreDescrption,
                  label: 'وصف الاعلان',
                  isRequired: false,
                  onTap: (){
                    showModalBottomSheet(
                      isDismissible: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      context: context,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.8,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                width: 30,
                                height: 5,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width:
                                    MediaQuery.of(context).size.width * 0.10,
                                  ),
                                  const Text(
                                    'وصف الاعلان',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon:
                                      const Icon(Icons.close))
                                ],
                              ),
                              const Divider(
                                thickness: 1,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextFieldContainerGPT(
                                      inputType:'String',maxLines:  2,
                                      maxLength: 255,
                                      title: "وصف الاعلان",
                                      isReadOnly: false,
                                      controller: _CoreDescrption,
                                      label: 'وصف الاعلان',
                                      isRequired: false,
                                      onTap: (){},
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height: MediaQuery.of(context).size.height * 0.4,
                              ),
                            ],
                          ),
                        );
                      },
                      isScrollControlled: true,
                    );
                  }),
              //المحافظة
              //BuildGovermanteWid

              //عرض السعر
              TextFieldContainerGPT(
                  inputType:'String',maxLines:  1,  maxLength: 80,
                  title: "هل السعر يعرض؟",isReadOnly: true,
                  controller: _CoreShowPrice,
                  label: 'عرض السعر',
                  isRequired: true,
                  onTap: (){
                    showModalBottomSheet(
                      isDismissible: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      context: context,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.8,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                width: 30,
                                height: 5,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width:
                                    MediaQuery.of(context).size.width * 0.10,
                                  ),
                                  const Text("هل السعر يعرض؟",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon:
                                      const Icon(Icons.arrow_forward_rounded))
                                ],
                              ),
                              const Divider(
                                thickness: 1,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children:BuildlddShowPriceWid,
                              ),
                              Container(
                                height: MediaQuery.of(context).size.height * 0.4,
                              ),
                            ],
                          ),
                        );
                      },
                      isScrollControlled: true,
                    );

                  }),
              coreMainModelFormData.ShowPrice == 'public'?
              TextFieldContainerGPT(
                  inputType:'String',maxLines:  1,  maxLength: 80,
                  title: "نوع العملة؟",isReadOnly: true ,
                  controller: _CoreTypeCurrency,
                  label: 'نوع العملة',
                  isRequired: true,
                  itsNotVaild:itsNotVaildTC ,
                  onTap: (){
                    showModalBottomSheet(
                      isDismissible: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      context: context,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.8,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                width: 30,
                                height: 5,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width:
                                    MediaQuery.of(context).size.width * 0.10,
                                  ),
                                  const Text("نوع العملة؟",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon:
                                      const Icon(Icons.arrow_forward_rounded))
                                ],
                              ),
                              const Divider(
                                thickness: 1,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children:BuildlddCurrencyWid,
                              ),
                              Container(
                                height: MediaQuery.of(context).size.height * 0.4,
                              ),
                            ],
                          ),
                        );
                      },
                      isScrollControlled: true,
                    );

                  })
                  :
              SizedBox.shrink(),



              coreMainModelFormData.ShowPrice == 'public'?
              TextFieldContainerGPT(
                  inputType:'String',maxLines:  1, maxLength: 80,
                  title: "السعر المطلوب",
                  isReadOnly: true,
                  controller: _CorePrice,

                  label: 'السعر المطلوب',
                  isRequired: true,
                  itsNotVaild: itsNotVaildPV,
                  onTap: (){
                    showModalBottomSheet(
                      isDismissible: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      context: context,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.8,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                width: 30,
                                height: 5,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width:
                                    MediaQuery.of(context).size.width * 0.10,
                                  ),
                                  const Text(
                                    'السعر المطلوب',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon:
                                      const Icon(Icons.close))
                                ],
                              ),
                              const Divider(
                                thickness: 1,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextFieldContainerGPT(
                                      inputType:'number',
                                      maxLines:  1,
                                      maxLength: 80,
                                      title: "السعر المطلوب",isReadOnly: false,
                                      controller: _CorePrice,

                                      label: 'السعر المطلوب',

                                      onTap: (){}, isRequired: false,
                                    ),
                                  ),

                                ],
                              ),
                              Container(
                                height: MediaQuery.of(context).size.height * 0.4,
                              ),
                            ],
                          ),
                        );
                      },
                      isScrollControlled: true,
                    );
                  }):
              SizedBox.shrink()
              ,
              myUsersApp_Provider.userApp.role.toString()=='user'?
              TextFieldContainerGPT(
                  inputType:'String',maxLines:  1,
                  maxLength: 80,
                  title: "المحافظة"
                  ,isReadOnly: true,
                  controller: _CoreGovernorate,
                  isRequired: true,
                  label: 'المحافظة',
                  onTap: (){
                    final focusNode = FocusNode();
                    showModalBottomSheet(
                      isDismissible: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      context: context,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: 0.8,
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                width: 30,
                                height: 5,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width:
                                    MediaQuery.of(context).size.width * 0.10,
                                  ),
                                  const Text(
                                    "مالذي ترغب بعرضه",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon:
                                      const Icon(Icons.arrow_forward_rounded))
                                ],
                              ),
                              const Divider(
                                thickness: 1,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children:BuildGovermanteWid,
                              ),
                              Container(
                                height: MediaQuery.of(context).size.height * 0.4,
                              ),
                            ],
                          ),
                        );
                      },
                      isScrollControlled: true,
                    );

                    // Request focus after the modal is shown
                    Future.delayed(Duration(milliseconds: 100), () {
                      focusNode.requestFocus();
                    });
                  })
              :
                  SizedBox.shrink()
              ,



              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children:BuildGovermanteWid,
              // ),

              // myUsersApp_Provider.userApp.role.toString()=='user'?
                  SizedBox(height: 200,)
                  // :
                  // SizedBox.shrink()

            ],
          ),
        ),
      ) ;
  }

  List<CompoModel> lddStatus_Show =[];
  List<CompoModel> lddShowPrice =[];

  List<CompoModel> lddcurrencyType =[];

}


class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}
String ChkSelectItemID(List<String> lldO,String? IDITem) {

  if(IDITem==null || IDITem.isEmpty) return 'select';


  // String rtid ='select';
  bool itshere=false;
  lldO.forEach((elementId) {
    if(elementId==IDITem)
    {
      itshere=true;
    }
  });

  if(itshere==true) return IDITem;


  return 'select';

}


class AddImageContainer extends StatelessWidget {

  AddImageContainer({Key? key}) : super(key: key);
  List images=[
    'https://www.mitsubishicars.com/content/dam/mitsubishi-motors-us/images/siteimages/events/2022-year-end-sales/2022-mitsubishi-outlander-phev-white-desert-m.jpg',
    'https://thumbor.bigedition.com/bugatti-la-voiture-noire/bGyOiNjik-jH2PL2fDE1dSLb2SQ=/0x261:1080x1072/800x0/filters:quality(80)/granite-web-prod/c5/b5/c5b560876aad4c398006579b25ef75c6.jpeg',
    'https://www.kia.lk/wp-content/uploads/2023/03/nrio1.png',
    'https://www.topgear.com/sites/default/files/2022/12/19%20sf90.jpeg',
    'https://www.topgear.com/sites/default/files/2022/07/2_0.jpg',
    'https://www.topgear.com/sites/default/files/2022/07/3_0.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRViuuHxOTX8TvcC9WNwLfrxvAs_SVeo_SY-8-UvxK25HpOq-M4yTtsyrIdBwLrat7-3fY&usqp=CAU',

  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        (images.isNotEmpty)?
        Container(margin: const EdgeInsets.all(10),padding: const EdgeInsets.all(5),height: 200,child: ListView.builder(shrinkWrap: false,reverse: true,itemCount: images.length,scrollDirection: Axis.horizontal,itemBuilder: (context, index) {
          return  Stack(
            children: [
              Container(
                margin: const EdgeInsets.all(4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(images[index].toString()),
                ),
              ),
              GestureDetector(
                onTap: (){

                  images.removeAt(index);

                },
                child:   Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      shape: BoxShape.circle
                  ),
                  child:  const Icon(Icons.clear,color: Colors.white,),
                ),
              )
            ],
          ) ;
        },),):
        Container(
          height: 200,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: ColorsConstant.whiteWithGray),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(ImageLinksConstant.addImageIcon),
              Text(
                "العناصر المضافة سوف تظهر هنا",
                style: TextStyle(color: ColorsConstant.graniteGray),
              )
            ],
          ),
        ),
        Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Text("الصور: ${images.length}/10",
              style: TextStyle(color: ColorsConstant.graniteGray)),
        )
      ],
    );
  }
}

class AddImageVideoButtons extends StatelessWidget {
  const AddImageVideoButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(
          width: 15,
        ),
        Expanded(
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                height: 62,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                      colors: [
                        Color(0xFF9930BE),
                        Color(0xFFCA60F1),
                      ],
                      begin: FractionalOffset(0.0, 1.0),
                      end: FractionalOffset(0.0, 0.0),
                      stops: [0.0, 0.8],
                      tileMode: TileMode.clamp),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "إضافة فيديو",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    SvgPicture.asset(
                      ImageLinksConstant.addVideo2Icon,
                      height: 30,
                    ),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.topRight,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: Text("الفيديو يزيد من فرص انتشار منشورك",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        fontSize: 12, color: ColorsConstant.graniteGray)),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                height: 62,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                      colors: [
                        Colors.black87,
                        Color(0xFF282828),
                      ],
                      begin: FractionalOffset(0.0, 0.0),
                      end: FractionalOffset(1.0, 0.0),
                      stops: [0.0, 1.0],
                      tileMode: TileMode.clamp),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "إضافة صور",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    SvgPicture.asset(ImageLinksConstant.addImageIcon),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.topRight,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: Text("قم باختيار صور تبين كل جوانب السيارة",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        fontSize: 12, color: ColorsConstant.graniteGray)),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 15,
        ),
      ],
    );
  }
}

class SwitchContainerWithText extends StatelessWidget {
  const SwitchContainerWithText({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.blue),
          borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Switch.adaptive(
            value: true,
            onChanged: (v) {},
            activeColor: Colors.blue,
          ),
          const Text("إضافة المنشور الى الريلز الخاص بك"),
        ],
      ),
    );
  }
}

class BigTextFiledQuestionContainer extends StatelessWidget {
  const BigTextFiledQuestionContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
              border:
              Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Container(
                alignment: Alignment.bottomRight,
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                child: const Text("الوصف",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold)),
              ),
              Directionality(
                textDirection: TextDirection.rtl,
                child: TextFormField(
                  maxLines: 4,
                  decoration: InputDecoration(
                    focusColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10.0),
                    ),

                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),

                    hintText: "",

                    //make hint text
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        Container(
          alignment: Alignment.topRight,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child: Text("قم بإضافة وصف مناسب للعنصر الذي تود بيعه",
              textDirection: TextDirection.rtl,
              style:
              TextStyle(fontSize: 12, color: ColorsConstant.graniteGray)),
        ),
      ],
    );
  }
}

class MyTitleCustomTextFiled extends StatelessWidget {
  final String? value;
  final String? title;

  const MyTitleCustomTextFiled({Key? key, this.title, this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        (false)
            ? Row(
          children: [
            Container(
              margin: const EdgeInsets.only(left: 10),
              child: Text(" يرجى ملى هذا الحقل",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 14, color: ColorsConstant.appRed)),
            ),
            SvgPicture.asset(ImageLinksConstant.wrongIcon),
          ],
        )
            : const SizedBox(),
        Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
              border:
              Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child: (true)
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.centerRight,
                width: double.infinity,
                child:   Text(
                  title!,
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.centerRight,
                width: double.infinity,
                child: Text(value.toString(),
                    style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                        fontSize: 16)),
              )
            ],
          )
              : Container(
            margin:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            alignment: Alignment.centerRight,
            width: double.infinity,
            child: const Text(
              "العنوان",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}


class MyListCustomTextFiled extends StatefulWidget {
  List<String>? value;
  String? title;

  MyListCustomTextFiled({Key? key, this.title, this.value})
      : super(key: key);

  @override
  State<MyListCustomTextFiled> createState() => _MyListCustomTextFiledState();
}
class _MyListCustomTextFiledState extends State<MyListCustomTextFiled> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        (false)
            ? Row(
          children: [
            Container(
              margin: const EdgeInsets.only(left: 10),
              child: Text(" يرجى ملى هذا الحقل",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 14, color: ColorsConstant.appRed)),
            ),
            SvgPicture.asset(ImageLinksConstant.wrongIcon),
          ],
        )
            : const SizedBox(),
        Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
              border:
              Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child: (   widget.value!.isNotEmpty)
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.centerRight,
                width: double.infinity,
                child:   Text(
                  widget.title!,
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                ),
              ),
              Container(height: 30,
                margin: const EdgeInsets.all(10),
                child: ListView.builder(reverse: true,scrollDirection: Axis.horizontal,shrinkWrap: false,itemCount:  widget.value!.length,itemBuilder: (context, index) {
                  return        Container(

                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    alignment: Alignment.centerRight,
                    decoration:   BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Colors.blue
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        GestureDetector(
                          onTap: (){

                            setState(() {
                              widget.value!.removeAt(index);
                            });

                          },
                          child: const Icon(Icons.clear,color: Colors.white,),
                        ),
                        const SizedBox(width: 20,),
                        Text( widget.value![index].toString(),
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 16)),
                      ],
                    ),
                  );
                },),)
            ],
          )
              : Container(
            margin:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            alignment: Alignment.centerRight,
            width: double.infinity,
            child:   Text(
              widget.title.toString(),
              style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}
