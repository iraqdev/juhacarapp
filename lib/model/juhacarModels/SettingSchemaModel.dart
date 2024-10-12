import 'dart:io';
import 'dart:typed_data';

import 'SettingSchemaDetailsModel.dart';

class SettingSchemaModel {

  SettingSchemaModel(
      [
        this.id,
        this.Index,
        this.SchemaTitle,
        this.OperationId,
        this.Roles,
        this.CategurayId,
        this.DepartmentId,
        this.SchemaDetails,
        this.SchemaStatus,

      ]);

  String? id;
  int? Index;
  String? SchemaTitle;
  String? OperationId;
  String? Roles;
  String? CategurayId;
  String? DepartmentId;
  List<SettingSchemaDetailsModel>? SchemaDetails;
  String? SchemaStatus;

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
    return 'SettingSchemaModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  SchemaTitleFN () {
    return  'SchemaTitle' ;
  }
  static String  OperationIdFN () {
    return  'OperationId' ;
  }
  static String  RolesFN () {
    return  'Roles' ;
  }
  static String  CategurayIdFN () {
    return  'CategurayId' ;
  }
  static String  DepartmentIdFN () {
    return  'DepartmentId' ;
  }
  static String  SchemaDetailsFN () {
    return  'SchemaDetails' ;
  }
  static String  SchemaStatusFN () {
    return  'SchemaStatus' ;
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


      case 'SchemaTitle':
        {
          this.SchemaTitle = dynVal;
          break;
        }


      case 'OperationId':
        {
          this.OperationId = dynVal;
          break;
        }


      case 'Roles':
        {
          this.Roles = dynVal;
          break;
        }


      case 'CategurayId':
        {
          this.CategurayId = dynVal;
          break;
        }


      case 'DepartmentId':
        {
          this.DepartmentId = dynVal;
          break;
        }


      case 'SchemaDetails':
        {
          this.SchemaDetails = dynVal;
          break;
        }


      case 'SchemaStatus':
        {
          this.SchemaStatus = dynVal;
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


      case 'SchemaTitle':
        {
          return this.SchemaTitle;
        }


      case 'OperationId':
        {
          return this.OperationId;
        }


      case 'Roles':
        {
          return this.Roles;
        }


      case 'CategurayId':
        {
          return this.CategurayId;
        }


      case 'DepartmentId':
        {
          return this.DepartmentId;
        }


      case 'SchemaDetails':
        {
          return this.SchemaDetails;
        }


      case 'SchemaStatus':
        {
          return this.SchemaStatus;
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
                return '#';
              }


            case 'SchemaTitle':
              {
                return 'Schema Title';
              }


            case 'OperationId':
              {
                return 'الغرض من العملية';
              }


            case 'Roles':
              {
                return 'Roles';
              }


            case 'CategurayId':
              {
                return 'الفئة القسم';
              }


            case 'DepartmentId':
              {
                return 'القسم';
              }


            case 'SchemaDetails':
              {
                return 'تفاصيل السكيما';
              }


            case 'SchemaStatus':
              {
                return '';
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
                return '#';
              }


            case 'SchemaTitle':
              {
                return 'Schema Title';
              }


            case 'OperationId':
              {
                return 'الغرض من العملية';
              }


            case 'Roles':
              {
                return 'Roles';
              }


            case 'CategurayId':
              {
                return 'الفئة القسم';
              }


            case 'DepartmentId':
              {
                return 'القسم';
              }


            case 'SchemaDetails':
              {
                return 'تفاصيل السكيما';
              }


            case 'SchemaStatus':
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
                return '#';
              }


            case 'SchemaTitle':
              {
                return 'Schema Title';
              }


            case 'OperationId':
              {
                return 'الغرض من العملية';
              }


            case 'Roles':
              {
                return 'Roles';
              }


            case 'CategurayId':
              {
                return 'الفئة القسم';
              }


            case 'DepartmentId':
              {
                return 'القسم';
              }


            case 'SchemaDetails':
              {
                return 'تفاصيل السكيما';
              }


            case 'SchemaStatus':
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
      'SchemaTitle',
      'OperationId',
      'Roles',
      'CategurayId',
      'DepartmentId',
      'SchemaDetails',
      'SchemaStatus',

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
      'SchemaTitle': '',
      'OperationId': '',
      'Roles': '',
      'CategurayId': '',
      'DepartmentId': '',
      'SchemaDetails':[],
      'SchemaStatus': '',

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(SettingSchemaModel instance) {
    List<dynamic> ldSchemaDetails=[];
    try{
      instance.SchemaDetails!.forEach((elementSchemaDetails) {
        ldSchemaDetails.add(elementSchemaDetails.toJsonID());
      });
    }catch(exp){
      ldSchemaDetails=[];
    }



    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.SchemaTitle ?? '',
      instance.OperationId ?? '',
      instance.Roles ?? '',
      instance.CategurayId ?? '',
      instance.DepartmentId ?? '',
      ldSchemaDetails,
      instance.SchemaStatus ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SettingSchemaModel   instance) {
    List<dynamic> ldSchemaDetails=[];
    try{
      instance.SchemaDetails!.forEach((elementSchemaDetails) {
        ldSchemaDetails.add(elementSchemaDetails.toJsonID());
      });
    }catch(exp){
      ldSchemaDetails=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'SchemaTitle':  instance.SchemaTitle ?? '',
      'OperationId':  instance.OperationId ?? '',
      'Roles':  instance.Roles ?? '',
      'CategurayId':  instance.CategurayId ?? '',
      'DepartmentId':  instance.DepartmentId ?? '',
      'SchemaDetails': ldSchemaDetails,
      'SchemaStatus':  instance.SchemaStatus ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SettingSchemaModel   instance) {
    List<dynamic> ldSchemaDetails=[];
    try{
      instance.SchemaDetails!.forEach((elementSchemaDetails) {
        ldSchemaDetails.add(elementSchemaDetails.toJsonID());
      });
    }catch(exp){
      ldSchemaDetails=[];
    }



    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'SchemaTitle':  instance.SchemaTitle ?? '',
      'OperationId':  instance.OperationId ?? '',
      'Roles':  instance.Roles ?? '',
      'CategurayId':  instance.CategurayId ?? '',
      'DepartmentId':  instance.DepartmentId ?? '',
      'SchemaDetails': ldSchemaDetails,
      'SchemaStatus':  instance.SchemaStatus ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SettingSchemaModel   instance) {
    List<dynamic> ldSchemaDetails=[];
    try{
      instance.SchemaDetails!.forEach((elementSchemaDetails) {
        ldSchemaDetails.add(elementSchemaDetails.toJsonID());
      });
    }catch(exp){
      ldSchemaDetails=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'SchemaTitle':  instance.SchemaTitle ?? '',
      'OperationId':  instance.OperationId ?? '',
      'Roles':  instance.Roles ?? '',
      'CategurayId':  instance.CategurayId ?? '',
      'DepartmentId':  instance.DepartmentId ?? '',
      'SchemaDetails': ldSchemaDetails,
      'SchemaStatus':  instance.SchemaStatus ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SettingSchemaModel   instance) {
    List<dynamic> ldSchemaDetails=[];
    try{
      instance.SchemaDetails!.forEach((elementSchemaDetails) {
        ldSchemaDetails.add(elementSchemaDetails.toJsonID());
      });
    }catch(exp){
      ldSchemaDetails=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'SchemaTitle':  instance.SchemaTitle ?? '',
      'OperationId':  instance.OperationId ?? '',
      'Roles':  instance.Roles ?? '',
      'CategurayId':  instance.CategurayId ?? '',
      'DepartmentId':  instance.DepartmentId ?? '',
      'SchemaDetails': ldSchemaDetails,
      'SchemaStatus':  instance.SchemaStatus ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  SettingSchemaModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.SchemaTitle = mapData['SchemaTitle'] ?? '';
    this.OperationId = mapData['OperationId'] ?? '';
    this.Roles = mapData['Roles'] ?? '';
    this.CategurayId = mapData['CategurayId'] ?? '';
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    try{
      this.SchemaDetails =[];
      if(mapData['SchemaDetails']!=null){

        if(mapData['SchemaDetails'].runtimeType == List<dynamic>)
        {
          //print('not else SchemaDetails');
          List<dynamic> ld = mapData['SchemaDetails'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingSchemaDetailsModel>? SchemaDetailstmp=[];
          lmd.forEach((element) {
            SettingSchemaDetailsModel settingschemadetailsmodeltmp = new SettingSchemaDetailsModel.fromMap(element);
            SchemaDetailstmp.add(settingschemadetailsmodeltmp);
          });
          this.SchemaDetails =SchemaDetailstmp.toList();
        }else{
          print('else SchemaDetails');
          this.SchemaDetails =mapData['SchemaDetails'];
        }

      }else{
        this.SchemaDetails =[];
      }
    }catch(exp){
      this.SchemaDetails =[];
    }

    this.SchemaStatus = mapData['SchemaStatus'] ?? '';

  }

  SettingSchemaModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.SchemaTitle = mapData['SchemaTitle'] ?? '';
    this.OperationId = mapData['OperationId'] ?? '';
    this.Roles = mapData['Roles'] ?? '';
    this.CategurayId = mapData['CategurayId'] ?? '';
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    try{
      this.SchemaDetails =[];
      if(mapData['SchemaDetails']!=null){

        if(mapData['SchemaDetails'].runtimeType == List<dynamic>)
        {
          //print('not else SchemaDetails');
          List<dynamic> ld = mapData['SchemaDetails'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingSchemaDetailsModel>? SchemaDetailstmp=[];
          lmd.forEach((element) {
            SettingSchemaDetailsModel settingschemadetailsmodeltmp = new SettingSchemaDetailsModel.fromMap(element);
            SchemaDetailstmp.add(settingschemadetailsmodeltmp);
          });
          this.SchemaDetails =SchemaDetailstmp.toList();
        }else{
          print('else SchemaDetails');
          this.SchemaDetails =mapData['SchemaDetails'];
        }

      }else{
        this.SchemaDetails =[];
      }
    }catch(exp){
      this.SchemaDetails =[];
    }

    this.SchemaStatus = mapData['SchemaStatus'] ?? '';

  }

  SettingSchemaModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.SchemaTitle = mapData['SchemaTitle'] ?? '';
    this.OperationId = mapData['OperationId'] ?? '';
    this.Roles = mapData['Roles'] ?? '';
    this.CategurayId = mapData['CategurayId'] ?? '';
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    try{
      this.SchemaDetails =[];
      if(mapData['SchemaDetails']!=null){

        if(mapData['SchemaDetails'].runtimeType == List<dynamic>)
        {
          //print('not else SchemaDetails');
          List<dynamic> ld = mapData['SchemaDetails'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<SettingSchemaDetailsModel>? SchemaDetailstmp=[];
          lmd.forEach((element) {
            SettingSchemaDetailsModel settingschemadetailsmodeltmp = new SettingSchemaDetailsModel.fromMap(element);
            SchemaDetailstmp.add(settingschemadetailsmodeltmp);
          });
          this.SchemaDetails =SchemaDetailstmp.toList();
        }else{
          print('else SchemaDetails');
          this.SchemaDetails =mapData['SchemaDetails'];
        }

      }else{
        this.SchemaDetails =[];
      }
    }catch(exp){
      this.SchemaDetails =[];
    }

    this.SchemaStatus = mapData['SchemaStatus'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
