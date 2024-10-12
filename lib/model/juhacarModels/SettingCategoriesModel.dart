import 'dart:io';
import 'dart:typed_data';

import 'MetaDataModel.dart';

class SettingCategoriesModel {

  SettingCategoriesModel(
      [
        this.id,
        this.Index,
        this.Categories,
        this.CategoriesEn,
        this.CategoriesAr,
        this.CategoriesKr,
        this.CategoriesLogoMain,
        this.CategoriesLogSecondry,
        this.DepartmentId,
        this.ActivitiesId,
        this.CategoriesStatus,

      ]);

  String? id;
  int? Index;
  String? Categories;
  String? CategoriesEn;
  String? CategoriesAr;
  String? CategoriesKr;
  MetaDataModel? CategoriesLogoMain;
  MetaDataModel? CategoriesLogSecondry;
  String? DepartmentId;
  String? ActivitiesId;
  String? CategoriesStatus;

  File? photoF;
  Uint8List? datatoUpload;
  Uint8List? thumbaleDatatoUpload;
  String? mime = '';
  int filesize = 0;
  bool isBusyForDelete = false;
  int AddEditMode=1;
  bool checkForDelete = false;
  bool checkForUpdate = false;


  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }
  static String staticNameCollection() {
    return 'SettingCategoriesModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  CategoriesFN () {
    return  'Categories' ;
  }
  static String  CategoriesEnFN () {
    return  'CategoriesEn' ;
  }
  static String  CategoriesArFN () {
    return  'CategoriesAr' ;
  }
  static String  CategoriesKrFN () {
    return  'CategoriesKr' ;
  }
  static String  CategoriesLogoMainFN () {
    return  'CategoriesLogoMain' ;
  }
  static String  CategoriesLogSecondryFN () {
    return  'CategoriesLogSecondry' ;
  }
  static String  DepartmentIdFN () {
    return  'DepartmentId' ;
  }
  static String  ActivitiesIdFN () {
    return  'ActivitiesId' ;
  }
  static String  CategoriesStatusFN () {
    return  'CategoriesStatus' ;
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


      case 'Categories':
        {
          this.Categories = dynVal;
          break;
        }


      case 'CategoriesEn':
        {
          this.CategoriesEn = dynVal;
          break;
        }


      case 'CategoriesAr':
        {
          this.CategoriesAr = dynVal;
          break;
        }


      case 'CategoriesKr':
        {
          this.CategoriesKr = dynVal;
          break;
        }


      case 'CategoriesLogoMain':
        {
          this.CategoriesLogoMain = dynVal;
          break;
        }


      case 'CategoriesLogSecondry':
        {
          this.CategoriesLogSecondry = dynVal;
          break;
        }


      case 'DepartmentId':
        {
          this.DepartmentId = dynVal;
          break;
        }


      case 'ActivitiesId':
        {
          this.ActivitiesId = dynVal;
          break;
        }


      case 'CategoriesStatus':
        {
          this.CategoriesStatus = dynVal;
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


      case 'Categories':
        {
          return this.Categories;
        }


      case 'CategoriesEn':
        {
          return this.CategoriesEn;
        }


      case 'CategoriesAr':
        {
          return this.CategoriesAr;
        }


      case 'CategoriesKr':
        {
          return this.CategoriesKr;
        }


      case 'CategoriesLogoMain':
        {
          return this.CategoriesLogoMain;
        }


      case 'CategoriesLogSecondry':
        {
          return this.CategoriesLogSecondry;
        }


      case 'DepartmentId':
        {
          return this.DepartmentId;
        }


      case 'ActivitiesId':
        {
          return this.ActivitiesId;
        }


      case 'CategoriesStatus':
        {
          return this.CategoriesStatus;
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


            case 'Categories':
              {
                return 'Categories';
              }


            case 'CategoriesEn':
              {
                return 'Categories En';
              }


            case 'CategoriesAr':
              {
                return 'فئة القسم';
              }


            case 'CategoriesKr':
              {
                return 'فئة القسم';
              }


            case 'CategoriesLogoMain':
              {
                return 'LogoMain';
              }


            case 'CategoriesLogSecondry':
              {
                return 'LogoSecondry';
              }


            case 'DepartmentId':
              {
                return 'Department';
              }


            case 'ActivitiesId':
              {
                return 'Activities';
              }


            case 'CategoriesStatus':
              {
                return 'Categories Status';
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


            case 'Categories':
              {
                return 'Categories';
              }


            case 'CategoriesEn':
              {
                return 'Categories En';
              }


            case 'CategoriesAr':
              {
                return 'فئة القسم';
              }


            case 'CategoriesKr':
              {
                return 'فئة القسم';
              }


            case 'CategoriesLogoMain':
              {
                return 'LogoMain';
              }


            case 'CategoriesLogSecondry':
              {
                return 'LogoSecondry';
              }


            case 'DepartmentId':
              {
                return 'القسم';
              }


            case 'ActivitiesId':
              {
                return 'النشاط';
              }


            case 'CategoriesStatus':
              {
                return 'Categories Status';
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


            case 'Categories':
              {
                return 'Categories';
              }


            case 'CategoriesEn':
              {
                return 'Categories En';
              }


            case 'CategoriesAr':
              {
                return 'فئة القسم';
              }


            case 'CategoriesKr':
              {
                return 'فئة القسم';
              }


            case 'CategoriesLogoMain':
              {
                return 'LogoMain';
              }


            case 'CategoriesLogSecondry':
              {
                return 'LogoSecondry';
              }


            case 'DepartmentId':
              {
                return 'القسم';
              }


            case 'ActivitiesId':
              {
                return 'النشاط';
              }


            case 'CategoriesStatus':
              {
                return 'Categories Status';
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
      'Categories',
      'CategoriesEn',
      'CategoriesAr',
      'CategoriesKr',
      'CategoriesLogoMain',
      'CategoriesLogSecondry',
      'DepartmentId',
      'ActivitiesId',
      'CategoriesStatus',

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
      'Categories': '',
      'CategoriesEn': '',
      'CategoriesAr': '',
      'CategoriesKr': '',
      'CategoriesLogoMain':null,
      'CategoriesLogSecondry':null,
      'DepartmentId': '',
      'ActivitiesId': '',
      'CategoriesStatus': '',

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(SettingCategoriesModel instance) {

    Map<String,dynamic>? CategoriesLogoMaintmp= null;
    try{
      CategoriesLogoMaintmp = instance.CategoriesLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? CategoriesLogSecondrytmp= null;
    try{
      CategoriesLogSecondrytmp = instance.CategoriesLogSecondry!.toJsonID();
    }catch(exp){

    }

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.Categories ?? '',
      instance.CategoriesEn ?? '',
      instance.CategoriesAr ?? '',
      instance.CategoriesKr ?? '',
      CategoriesLogoMaintmp,
      CategoriesLogSecondrytmp,
      instance.DepartmentId ?? '',
      instance.ActivitiesId ?? '',
      instance.CategoriesStatus ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SettingCategoriesModel   instance) {

    Map<String,dynamic>? CategoriesLogoMaintmp= null;
    try{
      CategoriesLogoMaintmp = instance.CategoriesLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? CategoriesLogSecondrytmp= null;
    try{
      CategoriesLogSecondrytmp = instance.CategoriesLogSecondry!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'Categories':  instance.Categories ?? '',
      'CategoriesEn':  instance.CategoriesEn ?? '',
      'CategoriesAr':  instance.CategoriesAr ?? '',
      'CategoriesKr':  instance.CategoriesKr ?? '',
      'CategoriesLogoMain': CategoriesLogoMaintmp,
      'CategoriesLogSecondry': CategoriesLogSecondrytmp,
      'DepartmentId':  instance.DepartmentId ?? '',
      'ActivitiesId':  instance.ActivitiesId ?? '',
      'CategoriesStatus':  instance.CategoriesStatus ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SettingCategoriesModel   instance) {

    Map<String,dynamic>? CategoriesLogoMaintmp= null;
    try{
      CategoriesLogoMaintmp = instance.CategoriesLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? CategoriesLogSecondrytmp= null;
    try{
      CategoriesLogSecondrytmp = instance.CategoriesLogSecondry!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'Categories':  instance.Categories ?? '',
      'CategoriesEn':  instance.CategoriesEn ?? '',
      'CategoriesAr':  instance.CategoriesAr ?? '',
      'CategoriesKr':  instance.CategoriesKr ?? '',
      'CategoriesLogoMain': CategoriesLogoMaintmp,
      'CategoriesLogSecondry': CategoriesLogSecondrytmp,
      'DepartmentId':  instance.DepartmentId ?? '',
      'ActivitiesId':  instance.ActivitiesId ?? '',
      'CategoriesStatus':  instance.CategoriesStatus ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SettingCategoriesModel   instance) {

    Map<String,dynamic>? CategoriesLogoMaintmp= null;
    try{
      CategoriesLogoMaintmp = instance.CategoriesLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? CategoriesLogSecondrytmp= null;
    try{
      CategoriesLogSecondrytmp = instance.CategoriesLogSecondry!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'Categories':  instance.Categories ?? '',
      'CategoriesEn':  instance.CategoriesEn ?? '',
      'CategoriesAr':  instance.CategoriesAr ?? '',
      'CategoriesKr':  instance.CategoriesKr ?? '',
      'CategoriesLogoMain': CategoriesLogoMaintmp,
      'CategoriesLogSecondry': CategoriesLogSecondrytmp,
      'DepartmentId':  instance.DepartmentId ?? '',
      'ActivitiesId':  instance.ActivitiesId ?? '',
      'CategoriesStatus':  instance.CategoriesStatus ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SettingCategoriesModel   instance) {

    Map<String,dynamic>? CategoriesLogoMaintmp= null;
    try{
      CategoriesLogoMaintmp = instance.CategoriesLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? CategoriesLogSecondrytmp= null;
    try{
      CategoriesLogSecondrytmp = instance.CategoriesLogSecondry!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'Categories':  instance.Categories ?? '',
      'CategoriesEn':  instance.CategoriesEn ?? '',
      'CategoriesAr':  instance.CategoriesAr ?? '',
      'CategoriesKr':  instance.CategoriesKr ?? '',
      'CategoriesLogoMain': CategoriesLogoMaintmp,
      'CategoriesLogSecondry': CategoriesLogSecondrytmp,
      'DepartmentId':  instance.DepartmentId ?? '',
      'ActivitiesId':  instance.ActivitiesId ?? '',
      'CategoriesStatus':  instance.CategoriesStatus ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  SettingCategoriesModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.Categories = mapData['Categories'] ?? '';
    this.CategoriesEn = mapData['CategoriesEn'] ?? '';
    this.CategoriesAr = mapData['CategoriesAr'] ?? '';
    this.CategoriesKr = mapData['CategoriesKr'] ?? '';
    this.CategoriesLogoMain = (mapData['CategoriesLogoMain'] != null  && mapData['CategoriesLogoMain'] !='')?MetaDataModel.fromMap(mapData['CategoriesLogoMain']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CategoriesLogSecondry = (mapData['CategoriesLogSecondry'] != null  && mapData['CategoriesLogSecondry'] !='')?MetaDataModel.fromMap(mapData['CategoriesLogSecondry']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    this.ActivitiesId = mapData['ActivitiesId'] ?? '';
    this.CategoriesStatus = mapData['CategoriesStatus'] ?? '';

  }

  SettingCategoriesModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.Categories = mapData['Categories'] ?? '';
    this.CategoriesEn = mapData['CategoriesEn'] ?? '';
    this.CategoriesAr = mapData['CategoriesAr'] ?? '';
    this.CategoriesKr = mapData['CategoriesKr'] ?? '';
    this.CategoriesLogoMain = (mapData['CategoriesLogoMain'] != null  && mapData['CategoriesLogoMain'] !='')?MetaDataModel.fromMap(mapData['CategoriesLogoMain']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CategoriesLogSecondry = (mapData['CategoriesLogSecondry'] != null  && mapData['CategoriesLogSecondry'] !='')?MetaDataModel.fromMap(mapData['CategoriesLogSecondry']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    this.ActivitiesId = mapData['ActivitiesId'] ?? '';
    this.CategoriesStatus = mapData['CategoriesStatus'] ?? '';

  }

  SettingCategoriesModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.Categories = mapData['Categories'] ?? '';
    this.CategoriesEn = mapData['CategoriesEn'] ?? '';
    this.CategoriesAr = mapData['CategoriesAr'] ?? '';
    this.CategoriesKr = mapData['CategoriesKr'] ?? '';
    this.CategoriesLogoMain = (mapData['CategoriesLogoMain'] != null  && mapData['CategoriesLogoMain'] !='')?MetaDataModel.fromMap(mapData['CategoriesLogoMain']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CategoriesLogSecondry = (mapData['CategoriesLogSecondry'] != null  && mapData['CategoriesLogSecondry'] !='')?MetaDataModel.fromMap(mapData['CategoriesLogSecondry']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    this.ActivitiesId = mapData['ActivitiesId'] ?? '';
    this.CategoriesStatus = mapData['CategoriesStatus'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
