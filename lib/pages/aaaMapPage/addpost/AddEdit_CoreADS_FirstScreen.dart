import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/textWidToAdsAdd.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';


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
  final TextEditingController _CarKmController=TextEditingController();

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
  String _selectedGovernorate = '';
  final ImagePicker _imagePicker = ImagePicker();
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
      final presetDepId = coreMainModelFormData.DepartmentId.toString().trim();
      if (presetDepId.isNotEmpty) {
        settingDepartmentModel = gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere(
          (test) => test.Department.toString().trim() == presetDepId,
          orElse: () => SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID()),
        );
      } else {
        settingDepartmentModel = myUsersApp_Provider.userApp.role.toString() == 'store'
            ? storeModel.ListDepartmentActive![0]
            : gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere(
                (test) => test.Index == 4,
                orElse: () => SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID()),
              );
      }
      if (coreMainModelFormData.DepartmentId.toString().trim().isEmpty &&
          settingDepartmentModel.Department.toString().trim().isNotEmpty) {
        coreMainModelFormData.DepartmentId = settingDepartmentModel.Department.toString();
      }
      ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
      if(myUsersApp_Provider.userApp.role.toString()=='store') {
      _DepartmentSelected.text = storeModel.TitleStore.toString();
      }else{
        _DepartmentSelected.text = myUsersApp_Provider.userApp.NameUser.toString();
        coreMainModelFormData.Phone_Contact=myUsersApp_Provider.userApp.MobileUser.toString();
      }
    }else{
      settingDepartmentModel = gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((test)=>test.Department.toString().trim()==coreMainModelFormData.DepartmentId.toString().trim(),orElse: ()=> SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID()));
      ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
      _DepartmentSelected.text = coreMainModelFormData.StoreName.toString();
    }

    _CategoriesSelected.text =  ListCategories.firstWhere((element) => element.Categories.toString()==coreMainModelFormData.CategoryId.toString(),orElse: ()=>new SettingCategoriesModel.fromMap(SettingDepartmentModel.staticToJsonID())).CategoriesAr.toString();

    // في مسار السيارات: إذا لم يكن هناك تصنيف مختار، اختر أول تصنيف تلقائياً
    // لأن شاشة بيع/شراء السيارات تعرض حسب CategoryId.
    if (_isCarsFlow &&
        coreMainModelFormData.CategoryId.toString().trim().isEmpty &&
        ListCategories.isNotEmpty) {
      coreMainModelFormData.CategoryId = ListCategories.first.Categories.toString();
      _CategoriesSelected.text = ListCategories.first.CategoriesAr.toString();
    }

    // في الورش: إن كانت الأقسام الفرعية متاحة ولم يتم اختيار واحد بعد، اختر أول قسم تلقائياً.
    if (_isWorkshopFlow &&
        coreMainModelFormData.CategoryId.toString().trim().isEmpty &&
        ListCategories.isNotEmpty) {
      coreMainModelFormData.CategoryId = ListCategories.first.Categories.toString();
      _CategoriesSelected.text = ListCategories.first.CategoriesAr.toString();
    }

    print('_CategoriesSelected' + _CategoriesSelected.text);
    _CoreTitle.text          = coreMainModelFormData.Title.toString();
    print('_CoreTitle' + _CategoriesSelected.text);
    _CoreDescrption.text     = coreMainModelFormData.Description.toString();
    print('_CoreDescrption' + _CategoriesSelected.text);

    _CorePrice.text = coreMainModelFormData.PriceVal.toString();
    _CarKmController.text = coreMainModelFormData.NumberForContant.toString();

    _CoreGovernorate.text = coreMainModelFormData.Governorate.toString();
    _selectedGovernorate = _CoreGovernorate.text.trim();
    coreMainModelFormData.ShowPrice = 'public';

    lddShowPrice = [CompoModel('public', 'عام')];
    lddShowPrice.add(CompoModel('private', 'خاص'));


    lddcurrencyType.add(CompoModel('دينار', 'دينار'));
    lddcurrencyType.add(CompoModel('دولار', 'دولار'));

    _CoreShowPrice.text =lddShowPrice.firstWhere((elementShowPrice) => elementShowPrice.id.toString()==coreMainModelFormData.ShowPrice.toString(),orElse: ()=>CompoModel('select','حدد طريقة العرض')).name ;

    _CoreTypeCurrency.text = lddcurrencyType.firstWhere((elementCurrency) => elementCurrency.id.toString()==coreMainModelFormData.currencyType.toString(),orElse: ()=>CompoModel('select','حدد نوع العملة')).name ;
    if (_isCarsFlow) {
      _CoreTypeCurrency.text = 'دولار';
      coreMainModelFormData.currencyType = 'دولار';
    }

    checkStatus();
  }

  static bool _isWorkshopLikeText(String? value) {
    if (value == null) return false;
    final t = value.toLowerCase();
    return t.contains('ورش') ||
        t.contains('ورشة') ||
        t.contains('صيانة') ||
        t.contains('خدمات') ||
        t.contains('workshop') ||
        t.contains('service');
  }

  bool get _isWorkshopFlow {
    final depAr = settingDepartmentModel.DepartmentAr.toString();
    final depId = coreMainModelFormData.DepartmentId.toString();
    return _isWorkshopLikeText(depAr) || _isWorkshopLikeText(depId);
  }

  bool get _isCarsFlow {
    final depAr = settingDepartmentModel.DepartmentAr.toString().toLowerCase();
    final depId = coreMainModelFormData.DepartmentId.toString().toLowerCase();
    return depId.contains('sellingvehicles') ||
        depId.contains('cars') ||
        depAr.contains('سيار') ||
        depAr.contains('بيع');
  }

  Future<void> _selectDepartmentForUser() async {
    final workshopDepartments = ListDepartment.where((d) {
      return _isWorkshopLikeText(d.DepartmentAr.toString()) ||
          _isWorkshopLikeText(d.Department.toString());
    }).toList();
    final source = workshopDepartments.isNotEmpty ? workshopDepartments : ListDepartment;
    final chosen = await showModalBottomSheet<SettingDepartmentModel>(
      context: context,
      builder: (ctx) {
        return ListView.builder(
          itemCount: source.length,
          itemBuilder: (_, i) {
            final d = source[i];
            return ListTile(
              title: Text(d.DepartmentAr.toString()),
              onTap: () => Navigator.of(ctx).pop(d),
            );
          },
        );
      },
    );
    if (chosen == null) return;
    setState(() {
      settingDepartmentModel = chosen;
      _DepartmentSelected.text = chosen.DepartmentAr.toString();
      coreMainModelFormData.DepartmentId = chosen.Department.toString();
      ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel
          .where((c) => c.DepartmentId.toString().trim() == chosen.Department.toString().trim())
          .toList();
      _CategoriesSelected.text = '';
      coreMainModelFormData.CategoryId = '';
      if (_isWorkshopFlow) {
        coreMainModelFormData.ShowPrice = 'private';
        coreMainModelFormData.currencyType = 'select';
        coreMainModelFormData.PriceVal = 0;
      }
    });
  }

  Future<void> _pickWorkshopProfileImage() async {
    try {
      XFile? picked;
      await showModalBottomSheet<void>(
        context: context,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('اختيار من المعرض'),
                onTap: () async {
                  try {
                    picked = await _imagePicker.pickImage(source: ImageSource.gallery);
                  } catch (_) {}
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('التقاط صورة'),
                onTap: () async {
                  try {
                    picked = await _imagePicker.pickImage(source: ImageSource.camera);
                  } catch (_) {}
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              ),
            ],
          ),
        ),
      );
      if (!mounted || picked == null) return;

      final bytes = await picked!.readAsBytes();
      if (bytes.isEmpty) {
        if (mounted) showSnackBar(context, 'الصورة المختارة فارغة');
        return;
      }
      final mime = lookupMimeType(picked!.name, headerBytes: bytes) ?? 'image/jpeg';
      final uploadedPath = await _uploadWorkshopImageToStorage(
        bytes: bytes,
        mime: mime,
        originalName: pathF.basename(picked!.name),
      );
      if (uploadedPath.isEmpty) {
        if (mounted) showSnackBar(context, 'فشل رفع صورة الورشة');
        return;
      }

      final meta = MetaDataModel.fromMap({
        'filename': uploadedPath,
        'mime': mime,
        'filesize': bytes.length,
      });
      if (!mounted) return;
      setState(() {
        coreMainModelFormData.StoreImgLogo = meta;
        coreMainModelFormData.UserImg = meta;
      });
      showSnackBar(context, 'تم رفع صورة الورشة بنجاح');
    } catch (e) {
      if (mounted) {
        showSnackBar(context, 'تعذر رفع الصورة. تأكد من الصلاحيات وحاول مرة أخرى');
      }
      debugPrint('workshop image upload error: $e');
    }
  }

  Future<String> _uploadWorkshopImageToStorage({
    required Uint8List bytes,
    required String mime,
    required String originalName,
  }) async {
    try {
      final ext = pathF.extension(originalName).trim().isNotEmpty
          ? pathF.extension(originalName).trim()
          : '.jpg';
      final filename = '${const Uuid().v4()}$ext';
      final storagePath = 'uploads/workshops/profile/$filename';
      final ref = FirebaseStorage.instance.ref().child(storagePath);
      await ref.putData(
        bytes,
        SettableMetadata(contentType: mime),
      );
      return storagePath;
    } catch (e) {
      debugPrint('firebase storage upload failed: $e');
      return '';
    }
  }

  List<Widget> get BuildGovermanteWid {



    List<Widget> LWb = [];
    ListGovermante.forEach((element) {
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _CoreGovernorate.text = element.name.toString();
            coreMainModelFormData.Governorate = element.id.toString();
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
            print(coreMainModelFormData.ShowPrice);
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
          setState(() {
            _CoreTypeCurrency.text = element.name.toString();
            coreMainModelFormData.currencyType = element.id;
          });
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
bool itsNotVaildKM=false;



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
            coreMainModelFormData.NumberForContant = _CarKmController.text;

            coreMainModelFormData.ShowPrice = 'public';



            coreMainModelFormData.Governorate = ListGovermante.firstWhere((elementCurrency) => elementCurrency.name.toString()==_CoreGovernorate.text.toString(),orElse: ()=>CompoModel('select','حدد نوع العملة')).id ;//_CoreGovernorate.text ;

            coreMainModelFormData.currencyType = _isCarsFlow
                ? 'دولار'
                : lddcurrencyType.firstWhere((elementCurrency) => elementCurrency.name.toString()==_CoreTypeCurrency.text.toString(),orElse: ()=>CompoModel('select','حدد نوع العملة')).id ;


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
            if (_isWorkshopFlow) {
              coreMainModelFormData.StoreName = _DepartmentSelected.text.trim();
            }
            // في الورش، إذا ما عندنا أقسام فرعية أصلاً لا نمنع الانتقال.
            final bool categoryOk = _isCarsFlow
                ? true
                : _isWorkshopFlow
                ? (ListCategories.isEmpty ||
                    coreMainModelFormData.CategoryId.toString().trim().isNotEmpty)
                : coreMainModelFormData.CategoryId.toString().trim().isNotEmpty;

            if (_isWorkshopFlow &&
                ListCategories.isEmpty &&
                coreMainModelFormData.CategoryId.toString().trim().isEmpty) {
              coreMainModelFormData.CategoryId = 'workshop_general';
            }

            if(!_isCarsFlow && coreMainModelFormData.currencyType == 'select'){
              itsNotVaildTC=true;
            }else{
              itsNotVaildTC=false;
            }
            if(coreMainModelFormData.PriceVal == 0){
              itsNotVaildPV=true;
            }else{
              itsNotVaildPV=false;
            }
            final kmValue = int.tryParse(_CarKmController.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
            itsNotVaildKM = _isCarsFlow && kmValue <= 0;
            if(itsNotVaildPV==true|| itsNotVaildTC==true|| itsNotVaildKM==true || !categoryOk){
              globalKeyStatusForm_Provider.setKeyFormStateGK(false);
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

              if (_isWorkshopFlow)
                TextFieldContainerGPT(
                  inputType:'String',
                  maxLines: 1,
                  maxLength: 80,
                  isRequired: true,
                  title: "اسم الورشة",isReadOnly: false,controller: _DepartmentSelected,label: "اكتب اسم الورشة"
                  ,onTap: (){
                    
                },),

              if (_isWorkshopFlow)
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
                  child: InkWell(
                    onTap: _pickWorkshopProfileImage,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: ColorsConstant.graniteGray3),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 26,
                            backgroundColor: ColorsConstant.whiteWithGray,
                            backgroundImage: (coreMainModelFormData.StoreImgLogo?.filename ?? '').isNotEmpty
                                ? NetworkImage(
                                    firebaseUploadPublicUrl(
                                      coreMainModelFormData.StoreImgLogo!.filename.toString(),
                                    ),
                                  )
                                : null,
                            child: (coreMainModelFormData.StoreImgLogo?.filename ?? '').isEmpty
                                ? const Icon(Icons.store_mall_directory_outlined)
                                : null,
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'إضافة الصورة الشخصية للورشة',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                          const Icon(Icons.upload_outlined),
                        ],
                      ),
                    ),
                  ),
                ),

              // القسم الفرعي — خيارات مباشرة دون ورقة سفلية
              if (ListCategories.isNotEmpty && !_isCarsFlow) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: RichText(
                      textDirection: TextDirection.rtl,
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                        children: [
                          const TextSpan(text: 'القسم الفرعي'),
                          TextSpan(
                            text: ' *',
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 8,
                    runSpacing: 8,
                    children: BuildCategoriesWid,
                  ),
                ),
              ] else if (_isWorkshopFlow && !_isCarsFlow) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'لا توجد أقسام فرعية مفعلة للورش حالياً، يمكنك المتابعة.',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
              ],

              // عنوان الإعلان — إدخال مباشر
              TextFieldContainerGPT(
                inputType: 'String',
                maxLines: 1,
                maxLength: 80,
                title: "عنوان الاعلان",
                isReadOnly: false,
                controller: _CoreTitle,
                isRequired: true,
                label: 'عنوان الاعلان',
                onTap: () {},
              ),
              // الوصف — إدخال مباشر
              TextFieldContainerGPT(
                inputType: 'String',
                maxLines: 2,
                maxLength: 120,
                title: _isCarsFlow ? "موديل السيارة" : "وصف الاعلان",
                isReadOnly: false,
                controller: _CoreDescrption,
                label: _isCarsFlow ? 'مثال: تويوتا كامري 2020' : 'وصف الاعلان',
                isRequired: _isCarsFlow,
                onTap: () {},
              ),
              if (_isCarsFlow)
                TextFieldContainerGPT(
                  inputType: 'number',
                  maxLines: 1,
                  maxLength: 10,
                  title: 'كم كيلو متر السيارة',
                  isReadOnly: false,
                  controller: _CarKmController,
                  label: 'ادخل عدد الكيلومترات',
                  isRequired: true,
                  itsNotVaild: itsNotVaildKM,
                  onTap: () {},
                ),

              if (!_isCarsFlow) Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: RichText(
                    textDirection: TextDirection.rtl,
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                      ),
                      children: [
                        const TextSpan(text: 'نوع العملة؟'),
                        if (itsNotVaildTC)
                          const TextSpan(
                            text: ' * املئ الحقل',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!_isCarsFlow) Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: BuildlddCurrencyWid,
                ),
              ),
              TextFieldContainerGPT(
                inputType: 'number',
                maxLines: 1,
                maxLength: 80,
                title: _isCarsFlow ? 'السعر بالدولار' : "السعر المطلوب",
                isReadOnly: false,
                controller: _CorePrice,
                label: _isCarsFlow ? 'السعر بالدولار' : 'السعر المطلوب',
                isRequired: true,
                itsNotVaild: itsNotVaildPV,
                onTap: () {},
              ),
              (_isCarsFlow || (myUsersApp_Provider.userApp.role.toString() == 'user' && !_isCarsFlow))
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: RichText(
                          textDirection: TextDirection.rtl,
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                            children: [
                              const TextSpan(text: 'المحافظة'),
                              TextSpan(
                                text: ' *',
                                style: TextStyle(
                                  color: Colors.red.shade700,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
              (_isCarsFlow || (myUsersApp_Provider.userApp.role.toString() == 'user' && !_isCarsFlow))
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: DropdownButtonFormField<String>(
                        initialValue: ListGovermante
                                .map((e) => e.name.toString())
                                .contains(_selectedGovernorate)
                            ? _selectedGovernorate
                            : null,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'المحافظة',
                        ),
                        items: ListGovermante.map((g) {
                          return DropdownMenuItem<String>(
                            value: g.name.toString(),
                            child: Text(g.name.toString()),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedGovernorate = value ?? '';
                            _CoreGovernorate.text = _selectedGovernorate;
                            coreMainModelFormData.Governorate = _selectedGovernorate;
                          });
                        },
                      ),
                    )
                  : const SizedBox.shrink(),

              const SizedBox(height: 120)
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
