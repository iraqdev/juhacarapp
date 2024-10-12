import 'dart:typed_data';

class SettingSchemaDetailsModel {

  SettingSchemaDetailsModel(
      [
        this.id,
        this.Index,
        this.TitleProperty,
        this.SingleOrMultiOrLock,
        this.SelectedValueIfLock,
        this.RequiredOrOptional,

      ]);

  String? id;
  int? Index;
  String? TitleProperty;
  String? SingleOrMultiOrLock;
  String? SelectedValueIfLock;
  String? RequiredOrOptional;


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
    return 'SettingSchemaDetailsModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  TitlePropertyFN () {
    return  'TitleProperty' ;
  }
  static String  SingleOrMultiOrLockFN () {
    return  'SingleOrMultiOrLock' ;
  }
  static String  SelectedValueIfLockFN () {
    return  'SelectedValueIfLock' ;
  }
  static String  RequiredOrOptionalFN () {
    return  'RequiredOrOptional' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'TitleProperty': '',
      'SingleOrMultiOrLock': '',
      'SelectedValueIfLock': '',
      'RequiredOrOptional': '',

    };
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


      case 'TitleProperty':
        {
          this.TitleProperty = dynVal;
          break;
        }


      case 'SingleOrMultiOrLock':
        {
          this.SingleOrMultiOrLock = dynVal;
          break;
        }


      case 'SelectedValueIfLock':
        {
          this.SelectedValueIfLock = dynVal;
          break;
        }


      case 'RequiredOrOptional':
        {
          this.RequiredOrOptional = dynVal;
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


      case 'TitleProperty':
        {
          return this.TitleProperty;
        }


      case 'SingleOrMultiOrLock':
        {
          return this.SingleOrMultiOrLock;
        }


      case 'SelectedValueIfLock':
        {
          return this.SelectedValueIfLock;
        }


      case 'RequiredOrOptional':
        {
          return this.RequiredOrOptional;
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


            case 'TitleProperty':
              {
                return 'TitleProperty';
              }


            case 'SingleOrMultiOrLock':
              {
                return 'SingleOrMultiOrLock';
              }


            case 'SelectedValueIfLock':
              {
                return 'SelectedValueIfLock';
              }


            case 'RequiredOrOptional':
              {
                return 'RequiredOrOptional';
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


            case 'TitleProperty':
              {
                return 'TitleProperty';
              }


            case 'SingleOrMultiOrLock':
              {
                return 'SingleOrMultiOrLock';
              }


            case 'SelectedValueIfLock':
              {
                return 'SelectedValueIfLock';
              }


            case 'RequiredOrOptional':
              {
                return 'RequiredOrOptional';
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


            case 'TitleProperty':
              {
                return 'TitleProperty';
              }


            case 'SingleOrMultiOrLock':
              {
                return 'SingleOrMultiOrLock';
              }


            case 'SelectedValueIfLock':
              {
                return 'SelectedValueIfLock';
              }


            case 'RequiredOrOptional':
              {
                return 'RequiredOrOptional';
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
      'TitleProperty',
      'SingleOrMultiOrLock',
      'SelectedValueIfLock',
      'RequiredOrOptional',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(SettingSchemaDetailsModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.TitleProperty ?? '',
      instance.SingleOrMultiOrLock ?? '',
      instance.SelectedValueIfLock ?? '',
      instance.RequiredOrOptional ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SettingSchemaDetailsModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'TitleProperty':  instance.TitleProperty ?? '',
      'SingleOrMultiOrLock':  instance.SingleOrMultiOrLock ?? '',
      'SelectedValueIfLock':  instance.SelectedValueIfLock ?? '',
      'RequiredOrOptional':  instance.RequiredOrOptional ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SettingSchemaDetailsModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'TitleProperty':  instance.TitleProperty ?? '',
      'SingleOrMultiOrLock':  instance.SingleOrMultiOrLock ?? '',
      'SelectedValueIfLock':  instance.SelectedValueIfLock ?? '',
      'RequiredOrOptional':  instance.RequiredOrOptional ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SettingSchemaDetailsModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'TitleProperty':  instance.TitleProperty ?? '',
      'SingleOrMultiOrLock':  instance.SingleOrMultiOrLock ?? '',
      'SelectedValueIfLock':  instance.SelectedValueIfLock ?? '',
      'RequiredOrOptional':  instance.RequiredOrOptional ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SettingSchemaDetailsModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'TitleProperty':  instance.TitleProperty ?? '',
      'SingleOrMultiOrLock':  instance.SingleOrMultiOrLock ?? '',
      'SelectedValueIfLock':  instance.SelectedValueIfLock ?? '',
      'RequiredOrOptional':  instance.RequiredOrOptional ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  SettingSchemaDetailsModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.TitleProperty = mapData['TitleProperty'] ?? '';
    this.SingleOrMultiOrLock = mapData['SingleOrMultiOrLock'] ?? '';
    this.SelectedValueIfLock = mapData['SelectedValueIfLock'] ?? '';
    this.RequiredOrOptional = mapData['RequiredOrOptional'] ?? '';

  }

  SettingSchemaDetailsModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.TitleProperty = mapData['TitleProperty'] ?? '';
    this.SingleOrMultiOrLock = mapData['SingleOrMultiOrLock'] ?? '';
    this.SelectedValueIfLock = mapData['SelectedValueIfLock'] ?? '';
    this.RequiredOrOptional = mapData['RequiredOrOptional'] ?? '';

  }

  SettingSchemaDetailsModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.TitleProperty = mapData['TitleProperty'] ?? '';
    this.SingleOrMultiOrLock = mapData['SingleOrMultiOrLock'] ?? '';
    this.SelectedValueIfLock = mapData['SelectedValueIfLock'] ?? '';
    this.RequiredOrOptional = mapData['RequiredOrOptional'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
