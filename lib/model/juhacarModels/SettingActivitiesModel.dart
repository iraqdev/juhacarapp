import 'dart:typed_data';

class SettingActivitiesModel {

  SettingActivitiesModel(
      [
        this.id,
        this.Index,
        this.ActivitiesSystem,
        this.ActivitiesSystemEn,
        this.ActivitiesSystemAr,
        this.ActivitiesSystemKr,

      ]);

  String? id;
  int? Index;
  String? ActivitiesSystem;
  String? ActivitiesSystemEn;
  String? ActivitiesSystemAr;
  String? ActivitiesSystemKr;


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
    return 'SettingActivitiesModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  ActivitiesSystemFN () {
    return  'ActivitiesSystem' ;
  }
  static String  ActivitiesSystemEnFN () {
    return  'ActivitiesSystemEn' ;
  }
  static String  ActivitiesSystemArFN () {
    return  'ActivitiesSystemAr' ;
  }
  static String  ActivitiesSystemKrFN () {
    return  'ActivitiesSystemKr' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'ActivitiesSystem': '',
      'ActivitiesSystemEn': '',
      'ActivitiesSystemAr': '',
      'ActivitiesSystemKr': '',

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


      case 'ActivitiesSystem':
        {
          this.ActivitiesSystem = dynVal;
          break;
        }


      case 'ActivitiesSystemEn':
        {
          this.ActivitiesSystemEn = dynVal;
          break;
        }


      case 'ActivitiesSystemAr':
        {
          this.ActivitiesSystemAr = dynVal;
          break;
        }


      case 'ActivitiesSystemKr':
        {
          this.ActivitiesSystemKr = dynVal;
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


      case 'ActivitiesSystem':
        {
          return this.ActivitiesSystem;
        }


      case 'ActivitiesSystemEn':
        {
          return this.ActivitiesSystemEn;
        }


      case 'ActivitiesSystemAr':
        {
          return this.ActivitiesSystemAr;
        }


      case 'ActivitiesSystemKr':
        {
          return this.ActivitiesSystemKr;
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


            case 'ActivitiesSystem':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemEn':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemAr':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemKr':
              {
                return 'Activities';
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


            case 'ActivitiesSystem':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemEn':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemAr':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemKr':
              {
                return 'Activities';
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


            case 'ActivitiesSystem':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemEn':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemAr':
              {
                return 'Activities';
              }


            case 'ActivitiesSystemKr':
              {
                return 'Activities';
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
      'ActivitiesSystem',
      'ActivitiesSystemEn',
      'ActivitiesSystemAr',
      'ActivitiesSystemKr',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [
      'ActivitiesSystem',
      'ActivitiesSystemEn',
      'ActivitiesSystemAr',
      'ActivitiesSystemKr',


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(SettingActivitiesModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.ActivitiesSystem ?? '',
      instance.ActivitiesSystemEn ?? '',
      instance.ActivitiesSystemAr ?? '',
      instance.ActivitiesSystemKr ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SettingActivitiesModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ActivitiesSystem':  instance.ActivitiesSystem ?? '',
      'ActivitiesSystemEn':  instance.ActivitiesSystemEn ?? '',
      'ActivitiesSystemAr':  instance.ActivitiesSystemAr ?? '',
      'ActivitiesSystemKr':  instance.ActivitiesSystemKr ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SettingActivitiesModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'ActivitiesSystem':  instance.ActivitiesSystem ?? '',
      'ActivitiesSystemEn':  instance.ActivitiesSystemEn ?? '',
      'ActivitiesSystemAr':  instance.ActivitiesSystemAr ?? '',
      'ActivitiesSystemKr':  instance.ActivitiesSystemKr ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SettingActivitiesModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ActivitiesSystem':  instance.ActivitiesSystem ?? '',
      'ActivitiesSystemEn':  instance.ActivitiesSystemEn ?? '',
      'ActivitiesSystemAr':  instance.ActivitiesSystemAr ?? '',
      'ActivitiesSystemKr':  instance.ActivitiesSystemKr ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SettingActivitiesModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ActivitiesSystem':  instance.ActivitiesSystem ?? '',
      'ActivitiesSystemEn':  instance.ActivitiesSystemEn ?? '',
      'ActivitiesSystemAr':  instance.ActivitiesSystemAr ?? '',
      'ActivitiesSystemKr':  instance.ActivitiesSystemKr ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  SettingActivitiesModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.ActivitiesSystem = mapData['ActivitiesSystem'] ?? '';
    this.ActivitiesSystemEn = mapData['ActivitiesSystemEn'] ?? '';
    this.ActivitiesSystemAr = mapData['ActivitiesSystemAr'] ?? '';
    this.ActivitiesSystemKr = mapData['ActivitiesSystemKr'] ?? '';

  }

  SettingActivitiesModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.ActivitiesSystem = mapData['ActivitiesSystem'] ?? '';
    this.ActivitiesSystemEn = mapData['ActivitiesSystemEn'] ?? '';
    this.ActivitiesSystemAr = mapData['ActivitiesSystemAr'] ?? '';
    this.ActivitiesSystemKr = mapData['ActivitiesSystemKr'] ?? '';

  }

  SettingActivitiesModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.ActivitiesSystem = mapData['ActivitiesSystem'] ?? '';
    this.ActivitiesSystemEn = mapData['ActivitiesSystemEn'] ?? '';
    this.ActivitiesSystemAr = mapData['ActivitiesSystemAr'] ?? '';
    this.ActivitiesSystemKr = mapData['ActivitiesSystemKr'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
