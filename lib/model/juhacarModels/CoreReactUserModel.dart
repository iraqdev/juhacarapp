import 'dart:io';
import 'dart:typed_data';


class CoreReactUserModel {

  CoreReactUserModel(
      [
        this.id,
        this.Index,
        this.React,
        this.Core_id,
        this.User_id,

      ]);

  String? id;
  int? Index;
  int? React;
  String? Core_id;
  String? User_id;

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
    return 'CoreReactUserModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  ReactFN () {
    return  'React' ;
  }
  static String  Core_idFN () {
    return  'Core_id' ;
  }
  static String  User_idFN () {
    return  'User_id' ;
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


      case 'React':
        {
          this.React = dynVal;
          break;
        }


      case 'Core_id':
        {
          this.Core_id = dynVal;
          break;
        }


      case 'User_id':
        {
          this.User_id = dynVal;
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


      case 'React':
        {
          return this.React;
        }


      case 'Core_id':
        {
          return this.Core_id;
        }


      case 'User_id':
        {
          return this.User_id;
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


            case 'React':
              {
                return '';
              }


            case 'Core_id':
              {
                return '';
              }


            case 'User_id':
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
                return '';
              }


            case 'React':
              {
                return '';
              }


            case 'Core_id':
              {
                return '';
              }


            case 'User_id':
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


            case 'React':
              {
                return '';
              }


            case 'Core_id':
              {
                return '';
              }


            case 'User_id':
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
      'React',
      'Core_id',
      'User_id',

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
      'React': 0,
      'Core_id': '',
      'User_id': '',

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(CoreReactUserModel instance) {

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.React ?? 0,
      instance.Core_id ?? '',
      instance.User_id ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(CoreReactUserModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'React':  instance.React ?? 0,
      'Core_id':  instance.Core_id ?? '',
      'User_id':  instance.User_id ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(CoreReactUserModel   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'React':  instance.React ?? 0,
      'Core_id':  instance.Core_id ?? '',
      'User_id':  instance.User_id ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(CoreReactUserModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'React':  instance.React ?? 0,
      'Core_id':  instance.Core_id ?? '',
      'User_id':  instance.User_id ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(CoreReactUserModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'React':  instance.React ?? 0,
      'Core_id':  instance.Core_id ?? '',
      'User_id':  instance.User_id ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  CoreReactUserModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    // this.Index = mapData['Index'] ?? 0;
    // this.React = mapData['React'] ?? 0;
    this.Core_id = mapData['Core_id'] ?? '';
    this.User_id = mapData['User_id'] ?? '';

  }

  CoreReactUserModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    // this.Index = mapData['Index'] ?? 0;
    // this.React = mapData['React'] ?? 0;
    this.Core_id = mapData['Core_id'] ?? '';
    this.User_id = mapData['User_id'] ?? '';

  }

  CoreReactUserModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.React = mapData['React'] ?? 0;
    this.Core_id = mapData['Core_id'] ?? '';
    this.User_id = mapData['User_id'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
