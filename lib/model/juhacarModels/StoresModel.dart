import 'dart:io';
import 'dart:typed_data';
import 'MetaDataModel.dart';
import 'SettingDepartmentModel.dart';
import 'SettingCategoriesModel.dart';
import 'CoreDetailesModel.dart';

class StoresModel {

  StoresModel(
      [
        this.id,
        this.Index,
        this.UserId,
        this.TitleStore,
        this.DateCreated,
        this.DescriptionStore,
        this.StroeLogoImg,
        this.StoreslatitudesImg,
        this.StroesLongitudinalImg,
        this.StoreMob1WhatsApp,
        this.StoreMob2WhatsApp,
        this.StoreMob3WhatsApp,
        this.StorewebsiteURL,
        this.StoreFacebookURL,
        this.StoreGovernorate,
        this.StroeAddress,
        this.StroeGPSlatitude,
        this.ListDepartmentActive,
        this.DepartmentActive,
        this.StroeGPSlongitude,
        this.ListCategories,
        this.StoreStatus,
        this.InRecommendedStores,
        this.ListAttributes,

      ]);

  String? id;
  int? Index;
  String? UserId;
  String? TitleStore;
  DateTime? DateCreated;
  String? DescriptionStore;
  MetaDataModel? StroeLogoImg;
  MetaDataModel? StoreslatitudesImg;
  MetaDataModel? StroesLongitudinalImg;
  String? StoreMob1WhatsApp;
  String? StoreMob2WhatsApp;
  String? StoreMob3WhatsApp;
  String? StorewebsiteURL;
  String? StoreFacebookURL;
  String? StoreGovernorate;
  String? StroeAddress;

  List<SettingDepartmentModel>? ListDepartmentActive;
  String? DepartmentActive;
  double? StroeGPSlatitude;
  double? StroeGPSlongitude;
  List<SettingCategoriesModel>? ListCategories;
  bool? StoreStatus;
  bool? InRecommendedStores;
  List<CoreDetailesModel>? ListAttributes;

  File? photoF;
  Uint8List? datatoUpload;
  Uint8List? thumbaleDatatoUpload;
  String? mime = '';
  int filesize = 0;
  bool isBusyForDelete = false;
  int AddEditMode=1;
  bool checkForDelete = false;
  bool checkForUpdate = false;

  void mergeWithMap(Map<String, dynamic> newData) {
    newData.forEach((key, value) {
      switch (key) {
        case 'id':
          id = value ?? id;
          break;
        case 'Index':
          Index = value != null ? int.parse(value.toString()) : Index;
          break;
        case 'UserId':
          UserId = value ?? UserId;
          break;
        case 'TitleStore':
          TitleStore = value ?? TitleStore;
          break;
        case 'DateCreated':
          DateCreated = value != null ? DateTime.parse(value.toString()) : DateCreated;
          break;
        case 'DescriptionStore':
          DescriptionStore = value ?? DescriptionStore;
          break;
        case 'StroeLogoImg':
          if (value != null) {
            StroeLogoImg = MetaDataModel.fromMap(value);
          }
          break;
        case 'StoreslatitudesImg':
          if (value != null) {
            StoreslatitudesImg = MetaDataModel.fromMap(value);
          }
          break;
        case 'StroesLongitudinalImg':
          if (value != null) {
            StroesLongitudinalImg = MetaDataModel.fromMap(value);
          }
          break;
        case 'StoreMob1WhatsApp':
          StoreMob1WhatsApp = value ?? StoreMob1WhatsApp;
          break;
        case 'StoreMob2WhatsApp':
          StoreMob2WhatsApp = value ?? StoreMob2WhatsApp;
          break;
        case 'StoreMob3WhatsApp':
          StoreMob3WhatsApp = value ?? StoreMob3WhatsApp;
          break;
        case 'StorewebsiteURL':
          StorewebsiteURL = value ?? StorewebsiteURL;
          break;
        case 'StoreFacebookURL':
          StoreFacebookURL = value ?? StoreFacebookURL;
          break;
        case 'StoreGovernorate':
          StoreGovernorate = value ?? StoreGovernorate;
          break;
        case 'StroeAddress':
          StroeAddress = value ?? StroeAddress;
          break;
        case 'StroeGPSlatitude':
          StroeGPSlatitude = value != null ? double.parse(value.toString()) : StroeGPSlatitude;
          break;
        case 'StroeGPSlongitude':
          StroeGPSlongitude = value != null ? double.parse(value.toString()) : StroeGPSlongitude;
          break;
        case 'ListDepartmentActive':
          if (value != null && value is List<dynamic>) {
            ListDepartmentActive = value.map((e) => SettingDepartmentModel.fromMap(e)).toList();
          }
          break;
        case 'DepartmentActive':
          DepartmentActive = value ?? DepartmentActive;
          break;
        case 'ListCategories':
          if (value != null && value is List<dynamic>) {
            ListCategories = value.map((e) => SettingCategoriesModel.fromMap(e)).toList();
          }
          break;
        case 'StoreStatus':
          StoreStatus = value ?? StoreStatus;
          break;
        case 'InRecommendedStores':
          InRecommendedStores = value ?? InRecommendedStores;
          break;
        case 'ListAttributes':
          if (value != null && value is List<dynamic>) {
            ListAttributes = value.map((e) => CoreDetailesModel.fromMap(e)).toList();
          }
          break;
        default:
          print("Field '$key' not recognized or not handled.");
      }
    });
  }

  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }
  static String staticNameCollection() {
    return 'StoresModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  UserIdFN () {
    return  'UserId' ;
  }
  static String  TitleStoreFN () {
    return  'TitleStore' ;
  }
  static String  DateCreatedFN () {
    return  'DateCreated' ;
  }
  static String  DescriptionStoreFN () {
    return  'DescriptionStore' ;
  }
  static String  StroeLogoImgFN () {
    return  'StroeLogoImg' ;
  }
  static String  StoreslatitudesImgFN () {
    return  'StoreslatitudesImg' ;
  }
  static String  StroesLongitudinalImgFN () {
    return  'StroesLongitudinalImg' ;
  }
  static String  StoreMob1WhatsAppFN () {
    return  'StoreMob1WhatsApp' ;
  }
  static String  StoreMob2WhatsAppFN () {
    return  'StoreMob2WhatsApp' ;
  }
  static String  StoreMob3WhatsAppFN () {
    return  'StoreMob3WhatsApp' ;
  }
  static String  StorewebsiteURLFN () {
    return  'StorewebsiteURL' ;
  }
  static String  StoreFacebookURLFN () {
    return  'StoreFacebookURL' ;
  }
  static String  StoreGovernorateFN () {
    return  'StoreGovernorate' ;
  }
  static String  StroeAddressFN () {
    return  'StroeAddress' ;
  }
  static String  StroeGPSlatitudeFN () {
    return  'StroeGPSlatitude' ;
  }
  static String  ListDepartmentActiveFN () {
    return  'ListDepartmentActive' ;
  }
  static String  DepartmentActiveFN () {
    return  'DepartmentActive' ;
  }
  static String  StroeGPSlongitudeFN () {
    return  'StroeGPSlongitude' ;
  }
  static String  ListCategoriesFN () {
    return  'ListCategories' ;
  }
  static String  StoreStatusFN () {
    return  'StoreStatus' ;
  }
  static String  InRecommendedStoresFN () {
    return  'InRecommendedStores' ;
  }
  static String  ListAttributesFN () {
    return  'ListAttributes' ;
  }






  void setDynVal(String field, dynamic dynVal) {
    switch (field) {


      case 'id':
        {
          this.id = dynVal;
          break;
        }


      case 'Index':
        {
          this.Index = dynVal;
          break;
        }


      case 'UserId':
        {
          this.UserId = dynVal;
          break;
        }


      case 'TitleStore':
        {
          this.TitleStore = dynVal;
          break;
        }


      case 'DateCreated':
        {
          this.DateCreated = dynVal;
          break;
        }


      case 'DescriptionStore':
        {
          this.DescriptionStore = dynVal;
          break;
        }


      case 'StroeLogoImg':
        {
          this.StroeLogoImg = dynVal;
          break;
        }


      case 'StoreslatitudesImg':
        {
          this.StoreslatitudesImg = dynVal;
          break;
        }


      case 'StroesLongitudinalImg':
        {
          this.StroesLongitudinalImg = dynVal;
          break;
        }


      case 'StoreMob1WhatsApp':
        {
          this.StoreMob1WhatsApp = dynVal;
          break;
        }


      case 'StoreMob2WhatsApp':
        {
          this.StoreMob2WhatsApp = dynVal;
          break;
        }


      case 'StoreMob3WhatsApp':
        {
          this.StoreMob3WhatsApp = dynVal;
          break;
        }


      case 'StorewebsiteURL':
        {
          this.StorewebsiteURL = dynVal;
          break;
        }


      case 'StoreFacebookURL':
        {
          this.StoreFacebookURL = dynVal;
          break;
        }


      case 'StoreGovernorate':
        {
          this.StoreGovernorate = dynVal;
          break;
        }


      case 'StroeAddress':
        {
          this.StroeAddress = dynVal;
          break;
        }


      case 'StroeGPSlatitude':
        {
          this.StroeGPSlatitude = dynVal;
          break;
        }


      case 'ListDepartmentActive':
        {
          this.ListDepartmentActive = dynVal;
          break;
        }


      case 'DepartmentActive':
        {
          this.DepartmentActive = dynVal;
          break;
        }


      case 'StroeGPSlongitude':
        {
          this.StroeGPSlongitude = dynVal;
          break;
        }


      case 'ListCategories':
        {
          this.ListCategories = dynVal;
          break;
        }


      case 'StoreStatus':
        {
          this.StoreStatus = dynVal;
          break;
        }


      case 'InRecommendedStores':
        {
          this.InRecommendedStores = dynVal;
          break;
        }


      case 'ListAttributes':
        {
          this.ListAttributes = dynVal;
          break;
        }

    }
  }

  dynamic getDynVal(String field) {
    switch (field) {


      case 'id':
        {
          return this.id;
        }


      case 'Index':
        {
          return this.Index;
        }


      case 'UserId':
        {
          return this.UserId;
        }


      case 'TitleStore':
        {
          return this.TitleStore;
        }


      case 'DateCreated':
        {
          return this.DateCreated;
        }


      case 'DescriptionStore':
        {
          return this.DescriptionStore;
        }


      case 'StroeLogoImg':
        {
          return this.StroeLogoImg;
        }


      case 'StoreslatitudesImg':
        {
          return this.StoreslatitudesImg;
        }


      case 'StroesLongitudinalImg':
        {
          return this.StroesLongitudinalImg;
        }


      case 'StoreMob1WhatsApp':
        {
          return this.StoreMob1WhatsApp;
        }


      case 'StoreMob2WhatsApp':
        {
          return this.StoreMob2WhatsApp;
        }


      case 'StoreMob3WhatsApp':
        {
          return this.StoreMob3WhatsApp;
        }


      case 'StorewebsiteURL':
        {
          return this.StorewebsiteURL;
        }


      case 'StoreFacebookURL':
        {
          return this.StoreFacebookURL;
        }


      case 'StoreGovernorate':
        {
          return this.StoreGovernorate;
        }


      case 'StroeAddress':
        {
          return this.StroeAddress;
        }


      case 'StroeGPSlatitude':
        {
          return this.StroeGPSlatitude;
        }


      case 'ListDepartmentActive':
        {
          return this.ListDepartmentActive;
        }


      case 'DepartmentActive':
        {
          return this.DepartmentActive;
        }


      case 'StroeGPSlongitude':
        {
          return this.StroeGPSlongitude;
        }


      case 'ListCategories':
        {
          return this.ListCategories;
        }


      case 'StoreStatus':
        {
          return this.StoreStatus;
        }


      case 'InRecommendedStores':
        {
          return this.InRecommendedStores;
        }


      case 'ListAttributes':
        {
          return this.ListAttributes;
        }



    }
  }

  String getTransEnAr(String field, String loc) {
    switch (loc) {
      case 'en':
        {
          switch (field) {



            case 'id':
              {
                return '';
              }


            case 'Index':
              {
                return '';
              }


            case 'UserId':
              {
                return '';
              }


            case 'TitleStore':
              {
                return 'Title Store';
              }


            case 'DateCreated':
              {
                return '';
              }


            case 'DescriptionStore':
              {
                return 'a description';
              }


            case 'StroeLogoImg':
              {
                return 'StroeLogoImg';
              }


            case 'StoreslatitudesImg':
              {
                return 'latitudesImg';
              }


            case 'StroesLongitudinalImg':
              {
                return 'StroesLongitudinalImg';
              }


            case 'StoreMob1WhatsApp':
              {
                return 'Mob1';
              }


            case 'StoreMob2WhatsApp':
              {
                return 'Mob2';
              }


            case 'StoreMob3WhatsApp':
              {
                return 'Mob3';
              }


            case 'StorewebsiteURL':
              {
                return 'website';
              }


            case 'StoreFacebookURL':
              {
                return 'Facebook';
              }


            case 'StoreGovernorate':
              {
                return 'Governorate';
              }


            case 'StroeAddress':
              {
                return 'Address';
              }


            case 'StroeGPSlatitude':
              {
                return 'GPSlatitude';
              }


            case 'ListDepartmentActive':
              {
                return 'DepartmentActive';
              }


            case 'DepartmentActive':
              {
                return 'DepartmentActive';
              }


            case 'StroeGPSlongitude':
              {
                return 'GPSlongitude';
              }


            case 'ListCategories':
              {
                return 'ListCategories';
              }


            case 'StoreStatus':
              {
                return 'StoreStatus';
              }


            case 'InRecommendedStores':
              {
                return 'Recommended';
              }


            case 'ListAttributes':
              {
                return 'لخزن المواصفات المطلوبة';
              }


            default:
              return 'non';
          }
        }
      case 'ar':
        {
          switch (field) {



            case 'id':
              {
                return '';
              }


            case 'Index':
              {
                return '';
              }


            case 'UserId':
              {
                return '';
              }


            case 'TitleStore':
              {
                return 'عنوان المتجر';
              }


            case 'DateCreated':
              {
                return '';
              }


            case 'DescriptionStore':
              {
                return 'وصف المتجر';
              }


            case 'StroeLogoImg':
              {
                return 'StroeLogoImg';
              }


            case 'StoreslatitudesImg':
              {
                return 'صورة عرض';
              }


            case 'StroesLongitudinalImg':
              {
                return 'صورة طولية';
              }


            case 'StoreMob1WhatsApp':
              {
                return 'Mob1';
              }


            case 'StoreMob2WhatsApp':
              {
                return 'Mob2';
              }


            case 'StoreMob3WhatsApp':
              {
                return 'Mob3';
              }


            case 'StorewebsiteURL':
              {
                return 'website';
              }


            case 'StoreFacebookURL':
              {
                return 'Facebook';
              }


            case 'StoreGovernorate':
              {
                return 'Governorate';
              }


            case 'StroeAddress':
              {
                return 'Address';
              }


            case 'StroeGPSlatitude':
              {
                return 'GPSlatitude';
              }


            case 'ListDepartmentActive':
              {
                return 'DepartmentActive';
              }


            case 'DepartmentActive':
              {
                return 'DepartmentActive';
              }


            case 'StroeGPSlongitude':
              {
                return 'GPSlongitude';
              }


            case 'ListCategories':
              {
                return 'ListCategories';
              }


            case 'StoreStatus':
              {
                return 'StoreStatus';
              }


            case 'InRecommendedStores':
              {
                return 'Recommended';
              }


            case 'ListAttributes':
              {
                return '';
              }


            default:
              return 'non';
          }
        }
      case 'kr':
        {
          switch (field) {



            case 'id':
              {
                return '';
              }


            case 'Index':
              {
                return '';
              }


            case 'UserId':
              {
                return '';
              }


            case 'TitleStore':
              {
                return 'عنوان المتجر';
              }


            case 'DateCreated':
              {
                return '';
              }


            case 'DescriptionStore':
              {
                return 'وصف المتجر';
              }


            case 'StroeLogoImg':
              {
                return 'StroeLogoImg';
              }


            case 'StoreslatitudesImg':
              {
                return 'latitudesImg';
              }


            case 'StroesLongitudinalImg':
              {
                return 'StroesLongitudinalImg';
              }


            case 'StoreMob1WhatsApp':
              {
                return 'Mob1';
              }


            case 'StoreMob2WhatsApp':
              {
                return 'Mob2';
              }


            case 'StoreMob3WhatsApp':
              {
                return 'Mob3';
              }


            case 'StorewebsiteURL':
              {
                return 'website';
              }


            case 'StoreFacebookURL':
              {
                return 'Facebook';
              }


            case 'StoreGovernorate':
              {
                return 'Governorate';
              }


            case 'StroeAddress':
              {
                return 'Address';
              }


            case 'StroeGPSlatitude':
              {
                return 'GPSlatitude';
              }


            case 'ListDepartmentActive':
              {
                return 'DepartmentActive';
              }


            case 'DepartmentActive':
              {
                return 'DepartmentActive';
              }


            case 'StroeGPSlongitude':
              {
                return 'GPSlongitude';
              }


            case 'ListCategories':
              {
                return 'ListCategories';
              }


            case 'StoreStatus':
              {
                return 'StoreStatus';
              }


            case 'InRecommendedStores':
              {
                return 'Recommended';
              }


            case 'ListAttributes':
              {
                return '';
              }


            default:
              return 'non';
          }
        }
      default:
        return 'non';
    }
  }

  static List<String> staticHeaderToCSV() {
    return [
      'id',
      'Index',
      'UserId',
      'TitleStore',
      'DateCreated',
      'DescriptionStore',
      'StroeLogoImg',
      'StoreslatitudesImg',
      'StroesLongitudinalImg',
      'StoreMob1WhatsApp',
      'StoreMob2WhatsApp',
      'StoreMob3WhatsApp',
      'StorewebsiteURL',
      'StoreFacebookURL',
      'StoreGovernorate',
      'StroeAddress',
      'StroeGPSlatitude',
      'ListDepartmentActive',
      'DepartmentActive',
      'StroeGPSlongitude',
      'ListCategories',
      'StoreStatus',
      'InRecommendedStores',
      'ListAttributes',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'UserId': '',
      'TitleStore': '',
      'DateCreated': DateTime.now().toIso8601String(),
      'DescriptionStore': '',
      'StroeLogoImg':null,
      'StoreslatitudesImg':null,
      'StroesLongitudinalImg':null,
      'StoreMob1WhatsApp': '',
      'StoreMob2WhatsApp': '',
      'StoreMob3WhatsApp': '',
      'StorewebsiteURL': '',
      'StoreFacebookURL': '',
      'StoreGovernorate': '',
      'StroeAddress': '',
      'StroeGPSlatitude':0.0,
      'ListDepartmentActive':[],
      'DepartmentActive': '',
      'StroeGPSlongitude':0.0,
      'ListCategories':[],
      'StoreStatus':false,
      'InRecommendedStores':false,
      'ListAttributes':[],

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(StoresModel instance) {

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreslatitudesImgtmp= null;
    try{
      StoreslatitudesImgtmp = instance.StoreslatitudesImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroesLongitudinalImgtmp= null;
    try{
      StroesLongitudinalImgtmp = instance.StroesLongitudinalImg!.toJsonID();
    }catch(exp){

    }
    List<dynamic> ldListDepartmentActive=[];
    try{
      instance.ListDepartmentActive!.forEach((elementListDepartmentActive) {
        ldListDepartmentActive.add(elementListDepartmentActive.toJsonID());
      });
    }catch(exp){
      ldListDepartmentActive=[];
    }


    List<dynamic> ldListCategories=[];
    try{
      instance.ListCategories!.forEach((elementListCategories) {
        ldListCategories.add(elementListCategories.toJsonID());
      });
    }catch(exp){
      ldListCategories=[];
    }


    List<dynamic> ldListAttributes=[];
    try{
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    }catch(exp){
      ldListAttributes=[];
    }



    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.UserId ?? '',
      instance.TitleStore ?? '',
      instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      instance.DescriptionStore ?? '',
      StroeLogoImgtmp,
      StoreslatitudesImgtmp,
      StroesLongitudinalImgtmp,
      instance.StoreMob1WhatsApp ?? '',
      instance.StoreMob2WhatsApp ?? '',
      instance.StoreMob3WhatsApp ?? '',
      instance.StorewebsiteURL ?? '',
      instance.StoreFacebookURL ?? '',
      instance.StoreGovernorate ?? '',
      instance.StroeAddress ?? '',
      instance.StroeGPSlatitude ?? 0.0,
      ldListDepartmentActive,
      instance.DepartmentActive ?? '',
      instance.StroeGPSlongitude ?? 0.0,
      ldListCategories,
      instance.StoreStatus ?? false,
      instance.InRecommendedStores ?? false,
      ldListAttributes,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(StoresModel   instance) {

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){
      print('mohito');
print(exp.toString());
    }

    Map<String,dynamic>? StoreslatitudesImgtmp= null;
    try{
      StoreslatitudesImgtmp = instance.StoreslatitudesImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroesLongitudinalImgtmp= null;
    try{
      StroesLongitudinalImgtmp = instance.StroesLongitudinalImg!.toJsonID();
    }catch(exp){

    }
    List<dynamic> ldListDepartmentActive=[];
    try{
      instance.ListDepartmentActive!.forEach((elementListDepartmentActive) {
        ldListDepartmentActive.add(elementListDepartmentActive.toJsonID());
      });
    }catch(exp){
      ldListDepartmentActive=[];
    }


    List<dynamic> ldListCategories=[];
    try{
      instance.ListCategories!.forEach((elementListCategories) {
        ldListCategories.add(elementListCategories.toJsonID());
      });
    }catch(exp){
      ldListCategories=[];
    }


    List<dynamic> ldListAttributes=[];
    try{
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    }catch(exp){
      ldListAttributes=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'TitleStore':  instance.TitleStore ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'DescriptionStore':  instance.DescriptionStore ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'StoreslatitudesImg': StoreslatitudesImgtmp,
      'StroesLongitudinalImg': StroesLongitudinalImgtmp,
      'StoreMob1WhatsApp':  instance.StoreMob1WhatsApp ?? '',
      'StoreMob2WhatsApp':  instance.StoreMob2WhatsApp ?? '',
      'StoreMob3WhatsApp':  instance.StoreMob3WhatsApp ?? '',
      'StorewebsiteURL':  instance.StorewebsiteURL ?? '',
      'StoreFacebookURL':  instance.StoreFacebookURL ?? '',
      'StoreGovernorate':  instance.StoreGovernorate ?? '',
      'StroeAddress':  instance.StroeAddress ?? '',
      'StroeGPSlatitude':  instance.StroeGPSlatitude ?? 0.0,

      'DepartmentActive':  instance.DepartmentActive ?? '',
      'StroeGPSlongitude':  instance.StroeGPSlongitude ?? 0.0,
      'ListCategories': ldListCategories,
      'StoreStatus':  instance.StoreStatus ?? false,
      'InRecommendedStores':  instance.InRecommendedStores ?? false,
      'ListAttributes': ldListAttributes,
      'ListDepartmentActive': ldListDepartmentActive,

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(StoresModel   instance) {

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreslatitudesImgtmp= null;
    try{
      StoreslatitudesImgtmp = instance.StoreslatitudesImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroesLongitudinalImgtmp= null;
    try{
      StroesLongitudinalImgtmp = instance.StroesLongitudinalImg!.toJsonID();
    }catch(exp){

    }
    List<dynamic> ldListDepartmentActive=[];
    try{
      instance.ListDepartmentActive!.forEach((elementListDepartmentActive) {
        ldListDepartmentActive.add(elementListDepartmentActive.toJsonID());
      });
    }catch(exp){
      ldListDepartmentActive=[];
    }


    List<dynamic> ldListCategories=[];
    try{
      instance.ListCategories!.forEach((elementListCategories) {
        ldListCategories.add(elementListCategories.toJsonID());
      });
    }catch(exp){
      ldListCategories=[];
    }


    List<dynamic> ldListAttributes=[];
    try{
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    }catch(exp){
      ldListAttributes=[];
    }



    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'TitleStore':  instance.TitleStore ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'DescriptionStore':  instance.DescriptionStore ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'StoreslatitudesImg': StoreslatitudesImgtmp,
      'StroesLongitudinalImg': StroesLongitudinalImgtmp,
      'StoreMob1WhatsApp':  instance.StoreMob1WhatsApp ?? '',
      'StoreMob2WhatsApp':  instance.StoreMob2WhatsApp ?? '',
      'StoreMob3WhatsApp':  instance.StoreMob3WhatsApp ?? '',
      'StorewebsiteURL':  instance.StorewebsiteURL ?? '',
      'StoreFacebookURL':  instance.StoreFacebookURL ?? '',
      'StoreGovernorate':  instance.StoreGovernorate ?? '',
      'StroeAddress':  instance.StroeAddress ?? '',
      'StroeGPSlatitude':  instance.StroeGPSlatitude ?? 0.0,
      'ListDepartmentActive': ldListDepartmentActive,
      'DepartmentActive':  instance.DepartmentActive ?? '',
      'StroeGPSlongitude':  instance.StroeGPSlongitude ?? 0.0,
      'ListCategories': ldListCategories,
      'StoreStatus':  instance.StoreStatus ?? false,
      'InRecommendedStores':  instance.InRecommendedStores ?? false,
      'ListAttributes': ldListAttributes,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(StoresModel   instance) {

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreslatitudesImgtmp= null;
    try{
      StoreslatitudesImgtmp = instance.StoreslatitudesImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroesLongitudinalImgtmp= null;
    try{
      StroesLongitudinalImgtmp = instance.StroesLongitudinalImg!.toJsonID();
    }catch(exp){

    }
    List<dynamic> ldListDepartmentActive=[];
    try{
      instance.ListDepartmentActive!.forEach((elementListDepartmentActive) {
        ldListDepartmentActive.add(elementListDepartmentActive.toJsonID());
      });
    }catch(exp){
      ldListDepartmentActive=[];
    }


    List<dynamic> ldListCategories=[];
    try{
      instance.ListCategories!.forEach((elementListCategories) {
        ldListCategories.add(elementListCategories.toJsonID());
      });
    }catch(exp){
      ldListCategories=[];
    }


    List<dynamic> ldListAttributes=[];
    try{
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    }catch(exp){
      ldListAttributes=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'TitleStore':  instance.TitleStore ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'DescriptionStore':  instance.DescriptionStore ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'StoreslatitudesImg': StoreslatitudesImgtmp,
      'StroesLongitudinalImg': StroesLongitudinalImgtmp,
      'StoreMob1WhatsApp':  instance.StoreMob1WhatsApp ?? '',
      'StoreMob2WhatsApp':  instance.StoreMob2WhatsApp ?? '',
      'StoreMob3WhatsApp':  instance.StoreMob3WhatsApp ?? '',
      'StorewebsiteURL':  instance.StorewebsiteURL ?? '',
      'StoreFacebookURL':  instance.StoreFacebookURL ?? '',
      'StoreGovernorate':  instance.StoreGovernorate ?? '',
      'StroeAddress':  instance.StroeAddress ?? '',
      'StroeGPSlatitude':  instance.StroeGPSlatitude ?? 0.0,
      'ListDepartmentActive': ldListDepartmentActive,
      'DepartmentActive':  instance.DepartmentActive ?? '',
      'StroeGPSlongitude':  instance.StroeGPSlongitude ?? 0.0,
      'ListCategories': ldListCategories,
      'StoreStatus':  instance.StoreStatus ?? false,
      'InRecommendedStores':  instance.InRecommendedStores ?? false,
      'ListAttributes': ldListAttributes,

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(StoresModel   instance) {

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreslatitudesImgtmp= null;
    try{
      StoreslatitudesImgtmp = instance.StoreslatitudesImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroesLongitudinalImgtmp= null;
    try{
      StroesLongitudinalImgtmp = instance.StroesLongitudinalImg!.toJsonID();
    }catch(exp){

    }
    List<dynamic> ldListDepartmentActive=[];
    try{
      instance.ListDepartmentActive!.forEach((elementListDepartmentActive) {
        ldListDepartmentActive.add(elementListDepartmentActive.toJsonID());
      });
    }catch(exp){
      ldListDepartmentActive=[];
    }


    List<dynamic> ldListCategories=[];
    try{
      instance.ListCategories!.forEach((elementListCategories) {
        ldListCategories.add(elementListCategories.toJsonID());
      });
    }catch(exp){
      ldListCategories=[];
    }


    List<dynamic> ldListAttributes=[];
    try{
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    }catch(exp){
      ldListAttributes=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'TitleStore':  instance.TitleStore ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'DescriptionStore':  instance.DescriptionStore ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'StoreslatitudesImg': StoreslatitudesImgtmp,
      'StroesLongitudinalImg': StroesLongitudinalImgtmp,
      'StoreMob1WhatsApp':  instance.StoreMob1WhatsApp ?? '',
      'StoreMob2WhatsApp':  instance.StoreMob2WhatsApp ?? '',
      'StoreMob3WhatsApp':  instance.StoreMob3WhatsApp ?? '',
      'StorewebsiteURL':  instance.StorewebsiteURL ?? '',
      'StoreFacebookURL':  instance.StoreFacebookURL ?? '',
      'StoreGovernorate':  instance.StoreGovernorate ?? '',
      'StroeAddress':  instance.StroeAddress ?? '',
      'StroeGPSlatitude':  instance.StroeGPSlatitude ?? 0.0,
      'ListDepartmentActive': ldListDepartmentActive,
      'DepartmentActive':  instance.DepartmentActive ?? '',
      'StroeGPSlongitude':  instance.StroeGPSlongitude ?? 0.0,
      'ListCategories': ldListCategories,
      'StoreStatus':  instance.StoreStatus ?? false,
      'InRecommendedStores':  instance.InRecommendedStores ?? false,
      'ListAttributes': ldListAttributes,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  StoresModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.TitleStore = mapData['TitleStore'] ?? '';
    this.DateCreated = mapData['DateCreated'] == null ? null : DateTime.parse(mapData['DateCreated']);
    this.DescriptionStore = mapData['DescriptionStore'] ?? '';
    this.StroeLogoImg = (mapData['StroeLogoImg'] != null  && mapData['StroeLogoImg'] !='')?MetaDataModel.fromMap(mapData['StroeLogoImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreslatitudesImg = (mapData['StoreslatitudesImg'] != null  && mapData['StoreslatitudesImg'] !='')?MetaDataModel.fromMap(mapData['StoreslatitudesImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StroesLongitudinalImg = (mapData['StroesLongitudinalImg'] != null  && mapData['StroesLongitudinalImg'] !='')?MetaDataModel.fromMap(mapData['StroesLongitudinalImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreMob1WhatsApp = mapData['StoreMob1WhatsApp'] ?? '';
    this.StoreMob2WhatsApp = mapData['StoreMob2WhatsApp'] ?? '';
    this.StoreMob3WhatsApp = mapData['StoreMob3WhatsApp'] ?? '';
    this.StorewebsiteURL = mapData['StorewebsiteURL'] ?? '';
    this.StoreFacebookURL = mapData['StoreFacebookURL'] ?? '';
    this.StoreGovernorate = mapData['StoreGovernorate'] ?? '';
    this.StroeAddress = mapData['StroeAddress'] ?? '';
    this.StroeGPSlatitude = double.parse(mapData['StroeGPSlatitude'].toString())  ?? 0.0;
    try{
      this.ListDepartmentActive =[];
      if(mapData['ListDepartmentActive']!=null){

        if(mapData['ListDepartmentActive'].runtimeType == List<dynamic>)
        {
          //print('not else ListDepartmentActive');
          List<dynamic> ld = mapData['ListDepartmentActive'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingDepartmentModel>? ListDepartmentActivetmp=[];
          lmd.forEach((element) {
            SettingDepartmentModel settingdepartmentmodeltmp = new SettingDepartmentModel.fromMap(element);
            ListDepartmentActivetmp.add(settingdepartmentmodeltmp);
          });
          this.ListDepartmentActive =ListDepartmentActivetmp.toList();
        }else{
          print('else ListDepartmentActive');
          this.ListDepartmentActive =mapData['ListDepartmentActive'];
        }

      }else{
        this.ListDepartmentActive =[];
      }
    }catch(exp){
      this.ListDepartmentActive =[];
    }

    this.DepartmentActive = mapData['DepartmentActive'] ?? '';
    this.StroeGPSlongitude = double.parse(mapData['StroeGPSlongitude'].toString())  ?? 0.0;
    try{
      this.ListCategories =[];
      if(mapData['ListCategories']!=null){

        if(mapData['ListCategories'].runtimeType == List<dynamic>)
        {
          //print('not else ListCategories');
          List<dynamic> ld = mapData['ListCategories'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingCategoriesModel>? ListCategoriestmp=[];
          lmd.forEach((element) {
            SettingCategoriesModel settingcategoriesmodeltmp = new SettingCategoriesModel.fromMap(element);
            ListCategoriestmp.add(settingcategoriesmodeltmp);
          });
          this.ListCategories =ListCategoriestmp.toList();
        }else{
          print('else ListCategories');
          this.ListCategories =mapData['ListCategories'];
        }

      }else{
        this.ListCategories =[];
      }
    }catch(exp){
      this.ListCategories =[];
    }

    this.StoreStatus = mapData['StoreStatus'] ?? false;
    this.InRecommendedStores = mapData['InRecommendedStores'] ?? false;
    try{
      this.ListAttributes =[];
      if(mapData['ListAttributes']!=null){

        if(mapData['ListAttributes'].runtimeType == List<dynamic>)
        {
          //print('not else ListAttributes');
          List<dynamic> ld = mapData['ListAttributes'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<CoreDetailesModel>? ListAttributestmp=[];
          lmd.forEach((element) {
            CoreDetailesModel coredetailesmodeltmp = new CoreDetailesModel.fromMap(element);
            ListAttributestmp.add(coredetailesmodeltmp);
          });
          this.ListAttributes =ListAttributestmp.toList();
        }else{
          print('else ListAttributes');
          this.ListAttributes =mapData['ListAttributes'];
        }

      }else{
        this.ListAttributes =[];
      }
    }catch(exp){
      this.ListAttributes =[];
    }


  }

  StoresModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.TitleStore = mapData['TitleStore'] ?? '';
    this.DateCreated = mapData['DateCreated'] == null ? null : DateTime.parse(mapData['DateCreated']);
    this.DescriptionStore = mapData['DescriptionStore'] ?? '';
    this.StroeLogoImg = (mapData['StroeLogoImg'] != null  && mapData['StroeLogoImg'] !='')?MetaDataModel.fromMap(mapData['StroeLogoImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreslatitudesImg = (mapData['StoreslatitudesImg'] != null  && mapData['StoreslatitudesImg'] !='')?MetaDataModel.fromMap(mapData['StoreslatitudesImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StroesLongitudinalImg = (mapData['StroesLongitudinalImg'] != null  && mapData['StroesLongitudinalImg'] !='')?MetaDataModel.fromMap(mapData['StroesLongitudinalImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreMob1WhatsApp = mapData['StoreMob1WhatsApp'] ?? '';
    this.StoreMob2WhatsApp = mapData['StoreMob2WhatsApp'] ?? '';
    this.StoreMob3WhatsApp = mapData['StoreMob3WhatsApp'] ?? '';
    this.StorewebsiteURL = mapData['StorewebsiteURL'] ?? '';
    this.StoreFacebookURL = mapData['StoreFacebookURL'] ?? '';
    this.StoreGovernorate = mapData['StoreGovernorate'] ?? '';
    this.StroeAddress = mapData['StroeAddress'] ?? '';
    this.StroeGPSlatitude = double.parse(mapData['StroeGPSlatitude'].toString())  ?? 0.0;
    try{
      this.ListDepartmentActive =[];
      if(mapData['ListDepartmentActive']!=null){

        if(mapData['ListDepartmentActive'].runtimeType == List<dynamic>)
        {
          //print('not else ListDepartmentActive');
          List<dynamic> ld = mapData['ListDepartmentActive'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingDepartmentModel>? ListDepartmentActivetmp=[];
          lmd.forEach((element) {
            SettingDepartmentModel settingdepartmentmodeltmp = new SettingDepartmentModel.fromMap(element);
            ListDepartmentActivetmp.add(settingdepartmentmodeltmp);
          });
          this.ListDepartmentActive =ListDepartmentActivetmp.toList();
        }else{
          print('else ListDepartmentActive');
          this.ListDepartmentActive =mapData['ListDepartmentActive'];
        }

      }else{
        this.ListDepartmentActive =[];
      }
    }catch(exp){
      this.ListDepartmentActive =[];
    }

    this.DepartmentActive = mapData['DepartmentActive'] ?? '';
    this.StroeGPSlongitude = double.parse(mapData['StroeGPSlongitude'].toString())  ?? 0.0;
    try{
      this.ListCategories =[];
      if(mapData['ListCategories']!=null){

        if(mapData['ListCategories'].runtimeType == List<dynamic>)
        {
          //print('not else ListCategories');
          List<dynamic> ld = mapData['ListCategories'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingCategoriesModel>? ListCategoriestmp=[];
          lmd.forEach((element) {
            SettingCategoriesModel settingcategoriesmodeltmp = new SettingCategoriesModel.fromMap(element);
            ListCategoriestmp.add(settingcategoriesmodeltmp);
          });
          this.ListCategories =ListCategoriestmp.toList();
        }else{
          print('else ListCategories');
          this.ListCategories =mapData['ListCategories'];
        }

      }else{
        this.ListCategories =[];
      }
    }catch(exp){
      this.ListCategories =[];
    }

    this.StoreStatus = mapData['StoreStatus'] ?? false;
    this.InRecommendedStores = mapData['InRecommendedStores'] ?? false;
    try{
      this.ListAttributes =[];
      if(mapData['ListAttributes']!=null){

        if(mapData['ListAttributes'].runtimeType == List<dynamic>)
        {
          //print('not else ListAttributes');
          List<dynamic> ld = mapData['ListAttributes'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<CoreDetailesModel>? ListAttributestmp=[];
          lmd.forEach((element) {
            CoreDetailesModel coredetailesmodeltmp = new CoreDetailesModel.fromMap(element);
            ListAttributestmp.add(coredetailesmodeltmp);
          });
          this.ListAttributes =ListAttributestmp.toList();
        }else{
          print('else ListAttributes');
          this.ListAttributes =mapData['ListAttributes'];
        }

      }else{
        this.ListAttributes =[];
      }
    }catch(exp){
      this.ListAttributes =[];
    }


  }

  StoresModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.TitleStore = mapData['TitleStore'] ?? '';
    this.DateCreated = mapData['DateCreated'] == null ? null : DateTime.parse(mapData['DateCreated']);
    this.DescriptionStore = mapData['DescriptionStore'] ?? '';
    this.StroeLogoImg = (mapData['StroeLogoImg'] != null  && mapData['StroeLogoImg'] !='')?MetaDataModel.fromMap(mapData['StroeLogoImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreslatitudesImg = (mapData['StoreslatitudesImg'] != null  && mapData['StoreslatitudesImg'] !='')?MetaDataModel.fromMap(mapData['StoreslatitudesImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StroesLongitudinalImg = (mapData['StroesLongitudinalImg'] != null  && mapData['StroesLongitudinalImg'] !='')?MetaDataModel.fromMap(mapData['StroesLongitudinalImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreMob1WhatsApp = mapData['StoreMob1WhatsApp'] ?? '';
    this.StoreMob2WhatsApp = mapData['StoreMob2WhatsApp'] ?? '';
    this.StoreMob3WhatsApp = mapData['StoreMob3WhatsApp'] ?? '';
    this.StorewebsiteURL = mapData['StorewebsiteURL'] ?? '';
    this.StoreFacebookURL = mapData['StoreFacebookURL'] ?? '';
    this.StoreGovernorate = mapData['StoreGovernorate'] ?? '';
    this.StroeAddress = mapData['StroeAddress'] ?? '';
    this.StroeGPSlatitude = double.parse(mapData['StroeGPSlatitude'].toString())  ?? 0.0;
    try{
      this.ListDepartmentActive =[];
      if(mapData['ListDepartmentActive']!=null){

        if(mapData['ListDepartmentActive'].runtimeType == List<dynamic>)
        {
          //print('not else ListDepartmentActive');
          List<dynamic> ld = mapData['ListDepartmentActive'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingDepartmentModel>? ListDepartmentActivetmp=[];
          lmd.forEach((element) {
            SettingDepartmentModel settingdepartmentmodeltmp = new SettingDepartmentModel.fromMap(element);
            ListDepartmentActivetmp.add(settingdepartmentmodeltmp);
          });
          this.ListDepartmentActive =ListDepartmentActivetmp.toList();
        }else{
          print('else ListDepartmentActive');
          this.ListDepartmentActive =mapData['ListDepartmentActive'];
        }

      }else{
        this.ListDepartmentActive =[];
      }
    }catch(exp){
      this.ListDepartmentActive =[];
    }

    this.DepartmentActive = mapData['DepartmentActive'] ?? '';
    this.StroeGPSlongitude = double.parse(mapData['StroeGPSlongitude'].toString())  ?? 0.0;
    try{
      this.ListCategories =[];
      if(mapData['ListCategories']!=null){

        if(mapData['ListCategories'].runtimeType == List<dynamic>)
        {
          //print('not else ListCategories');
          List<dynamic> ld = mapData['ListCategories'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingCategoriesModel>? ListCategoriestmp=[];
          lmd.forEach((element) {
            SettingCategoriesModel settingcategoriesmodeltmp = new SettingCategoriesModel.fromMap(element);
            ListCategoriestmp.add(settingcategoriesmodeltmp);
          });
          this.ListCategories =ListCategoriestmp.toList();
        }else{
          print('else ListCategories');
          this.ListCategories =mapData['ListCategories'];
        }

      }else{
        this.ListCategories =[];
      }
    }catch(exp){
      this.ListCategories =[];
    }

    this.StoreStatus = mapData['StoreStatus'] ?? false;
    this.InRecommendedStores = mapData['InRecommendedStores'] ?? false;
    try{
      this.ListAttributes =[];
      if(mapData['ListAttributes']!=null){

        if(mapData['ListAttributes'].runtimeType == List<dynamic>)
        {
          //print('not else ListAttributes');
          List<dynamic> ld = mapData['ListAttributes'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<CoreDetailesModel>? ListAttributestmp=[];
          lmd.forEach((element) {
            CoreDetailesModel coredetailesmodeltmp = new CoreDetailesModel.fromMap(element);
            ListAttributestmp.add(coredetailesmodeltmp);
          });
          this.ListAttributes =ListAttributestmp.toList();
        }else{
          print('else ListAttributes');
          this.ListAttributes =mapData['ListAttributes'];
        }

      }else{
        this.ListAttributes =[];
      }
    }catch(exp){
      this.ListAttributes =[];
    }


    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
