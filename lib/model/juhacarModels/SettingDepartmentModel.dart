import 'dart:io';
import 'dart:typed_data';

import 'MetaDataModel.dart';

class SettingDepartmentModel {

  SettingDepartmentModel(
      [
        this.id,
        this.Index,
        this.Department,
        this.DepartmentEn,
        this.DepartmentAr,
        this.DepartmentKr,
        this.DepartmentLogoMain,
        this.DepartmentLogoSecond,
        this.AssetsImg,

      ]);

  String? id;
  int? Index;
  String? Department;
  String? DepartmentEn;
  String? DepartmentAr;
  String? DepartmentKr;
  MetaDataModel? DepartmentLogoMain;
  MetaDataModel? DepartmentLogoSecond;
  String? AssetsImg;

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
    return 'SettingDepartmentModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  DepartmentFN () {
    return  'Department' ;
  }
  static String  DepartmentEnFN () {
    return  'DepartmentEn' ;
  }
  static String  DepartmentArFN () {
    return  'DepartmentAr' ;
  }
  static String  DepartmentKrFN () {
    return  'DepartmentKr' ;
  }
  static String  DepartmentLogoMainFN () {
    return  'DepartmentLogoMain' ;
  }
  static String  DepartmentLogoSecondFN () {
    return  'DepartmentLogoSecond' ;
  }
  static String  AssetsImgFN () {
    return  'AssetsImg' ;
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


      case 'Department':
        {
          this.Department = dynVal;
          break;
        }


      case 'DepartmentEn':
        {
          this.DepartmentEn = dynVal;
          break;
        }


      case 'DepartmentAr':
        {
          this.DepartmentAr = dynVal;
          break;
        }


      case 'DepartmentKr':
        {
          this.DepartmentKr = dynVal;
          break;
        }


      case 'DepartmentLogoMain':
        {
          this.DepartmentLogoMain = dynVal;
          break;
        }


      case 'DepartmentLogoSecond':
        {
          this.DepartmentLogoSecond = dynVal;
          break;
        }


      case 'AssetsImg':
        {
          this.AssetsImg = dynVal;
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


      case 'Department':
        {
          return this.Department;
        }


      case 'DepartmentEn':
        {
          return this.DepartmentEn;
        }


      case 'DepartmentAr':
        {
          return this.DepartmentAr;
        }


      case 'DepartmentKr':
        {
          return this.DepartmentKr;
        }


      case 'DepartmentLogoMain':
        {
          return this.DepartmentLogoMain;
        }


      case 'DepartmentLogoSecond':
        {
          return this.DepartmentLogoSecond;
        }


      case 'AssetsImg':
        {
          return this.AssetsImg;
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


            case 'Department':
              {
                return '';
              }


            case 'DepartmentEn':
              {
                return '';
              }


            case 'DepartmentAr':
              {
                return '';
              }


            case 'DepartmentKr':
              {
                return '';
              }


            case 'DepartmentLogoMain':
              {
                return '';
              }


            case 'DepartmentLogoSecond':
              {
                return '';
              }


            case 'AssetsImg':
              {
                return 'AssetsImg';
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


            case 'Department':
              {
                return '';
              }


            case 'DepartmentEn':
              {
                return '';
              }


            case 'DepartmentAr':
              {
                return '';
              }


            case 'DepartmentKr':
              {
                return '';
              }


            case 'DepartmentLogoMain':
              {
                return '';
              }


            case 'DepartmentLogoSecond':
              {
                return '';
              }


            case 'AssetsImg':
              {
                return 'AssetsImg';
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


            case 'Department':
              {
                return '';
              }


            case 'DepartmentEn':
              {
                return '';
              }


            case 'DepartmentAr':
              {
                return '';
              }


            case 'DepartmentKr':
              {
                return '';
              }


            case 'DepartmentLogoMain':
              {
                return '';
              }


            case 'DepartmentLogoSecond':
              {
                return '';
              }


            case 'AssetsImg':
              {
                return 'AssetsImg';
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
      'Department',
      'DepartmentEn',
      'DepartmentAr',
      'DepartmentKr',
      'DepartmentLogoMain',
      'DepartmentLogoSecond',
      'AssetsImg',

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
      'Department': '',
      'DepartmentEn': '',
      'DepartmentAr': '',
      'DepartmentKr': '',
      'DepartmentLogoMain':null,
      'DepartmentLogoSecond':null,
      'AssetsImg': '',

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(SettingDepartmentModel instance) {

    Map<String,dynamic>? DepartmentLogoMaintmp= null;
    try{
      DepartmentLogoMaintmp = instance.DepartmentLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? DepartmentLogoSecondtmp= null;
    try{
      DepartmentLogoSecondtmp = instance.DepartmentLogoSecond!.toJsonID();
    }catch(exp){

    }

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.Department ?? '',
      instance.DepartmentEn ?? '',
      instance.DepartmentAr ?? '',
      instance.DepartmentKr ?? '',
      DepartmentLogoMaintmp,
      DepartmentLogoSecondtmp,
      instance.AssetsImg ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SettingDepartmentModel   instance) {

    Map<String,dynamic>? DepartmentLogoMaintmp= null;
    try{
      DepartmentLogoMaintmp = instance.DepartmentLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? DepartmentLogoSecondtmp= null;
    try{
      DepartmentLogoSecondtmp = instance.DepartmentLogoSecond!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'Department':  instance.Department ?? '',
      'DepartmentEn':  instance.DepartmentEn ?? '',
      'DepartmentAr':  instance.DepartmentAr ?? '',
      'DepartmentKr':  instance.DepartmentKr ?? '',
      'DepartmentLogoMain': DepartmentLogoMaintmp,
      'DepartmentLogoSecond': DepartmentLogoSecondtmp,
      'AssetsImg':  instance.AssetsImg ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SettingDepartmentModel   instance) {

    Map<String,dynamic>? DepartmentLogoMaintmp= null;
    try{
      DepartmentLogoMaintmp = instance.DepartmentLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? DepartmentLogoSecondtmp= null;
    try{
      DepartmentLogoSecondtmp = instance.DepartmentLogoSecond!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'Department':  instance.Department ?? '',
      'DepartmentEn':  instance.DepartmentEn ?? '',
      'DepartmentAr':  instance.DepartmentAr ?? '',
      'DepartmentKr':  instance.DepartmentKr ?? '',
      'DepartmentLogoMain': DepartmentLogoMaintmp,
      'DepartmentLogoSecond': DepartmentLogoSecondtmp,
      'AssetsImg':  instance.AssetsImg ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SettingDepartmentModel   instance) {

    Map<String,dynamic>? DepartmentLogoMaintmp= null;
    try{
      DepartmentLogoMaintmp = instance.DepartmentLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? DepartmentLogoSecondtmp= null;
    try{
      DepartmentLogoSecondtmp = instance.DepartmentLogoSecond!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'Department':  instance.Department ?? '',
      'DepartmentEn':  instance.DepartmentEn ?? '',
      'DepartmentAr':  instance.DepartmentAr ?? '',
      'DepartmentKr':  instance.DepartmentKr ?? '',
      'DepartmentLogoMain': DepartmentLogoMaintmp,
      'DepartmentLogoSecond': DepartmentLogoSecondtmp,
      'AssetsImg':  instance.AssetsImg ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SettingDepartmentModel   instance) {

    Map<String,dynamic>? DepartmentLogoMaintmp= null;
    try{
      DepartmentLogoMaintmp = instance.DepartmentLogoMain!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? DepartmentLogoSecondtmp= null;
    try{
      DepartmentLogoSecondtmp = instance.DepartmentLogoSecond!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'Department':  instance.Department ?? '',
      'DepartmentEn':  instance.DepartmentEn ?? '',
      'DepartmentAr':  instance.DepartmentAr ?? '',
      'DepartmentKr':  instance.DepartmentKr ?? '',
      'DepartmentLogoMain': DepartmentLogoMaintmp,
      'DepartmentLogoSecond': DepartmentLogoSecondtmp,
      'AssetsImg':  instance.AssetsImg ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  SettingDepartmentModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.Department = mapData['Department'] ?? '';
    this.DepartmentEn = mapData['DepartmentEn'] ?? '';
    this.DepartmentAr = mapData['DepartmentAr'] ?? '';
    this.DepartmentKr = mapData['DepartmentKr'] ?? '';
    this.DepartmentLogoMain = (mapData['DepartmentLogoMain'] != null  && mapData['DepartmentLogoMain'] !='')?MetaDataModel.fromMap(mapData['DepartmentLogoMain']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DepartmentLogoSecond = (mapData['DepartmentLogoSecond'] != null  && mapData['DepartmentLogoSecond'] !='')?MetaDataModel.fromMap(mapData['DepartmentLogoSecond']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.AssetsImg = mapData['AssetsImg'] ?? '';

  }

  SettingDepartmentModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.Department = mapData['Department'] ?? '';
    this.DepartmentEn = mapData['DepartmentEn'] ?? '';
    this.DepartmentAr = mapData['DepartmentAr'] ?? '';
    this.DepartmentKr = mapData['DepartmentKr'] ?? '';
    this.DepartmentLogoMain = (mapData['DepartmentLogoMain'] != null  && mapData['DepartmentLogoMain'] !='')?MetaDataModel.fromMap(mapData['DepartmentLogoMain']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DepartmentLogoSecond = (mapData['DepartmentLogoSecond'] != null  && mapData['DepartmentLogoSecond'] !='')?MetaDataModel.fromMap(mapData['DepartmentLogoSecond']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.AssetsImg = mapData['AssetsImg'] ?? '';

  }

  SettingDepartmentModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.Department = mapData['Department'] ?? '';
    this.DepartmentEn = mapData['DepartmentEn'] ?? '';
    this.DepartmentAr = mapData['DepartmentAr'] ?? '';
    this.DepartmentKr = mapData['DepartmentKr'] ?? '';
    this.DepartmentLogoMain = (mapData['DepartmentLogoMain'] != null  && mapData['DepartmentLogoMain'] !='')?MetaDataModel.fromMap(mapData['DepartmentLogoMain']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DepartmentLogoSecond = (mapData['DepartmentLogoSecond'] != null  && mapData['DepartmentLogoSecond'] !='')?MetaDataModel.fromMap(mapData['DepartmentLogoSecond']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.AssetsImg = mapData['AssetsImg'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
