import 'dart:typed_data';

class ATypePropertyModel {

  ATypePropertyModel(
      [
        this.id,
        this.Index,
        this.ATypeProperty,
        this.ATypePropertyEn,
        this.ATypePropertyAr,
        this.ATypePropertyKr,

      ]);

  String? id;
  int? Index;
  String? ATypeProperty;
  String? ATypePropertyEn;
  String? ATypePropertyAr;
  String? ATypePropertyKr;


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
    return 'ATypePropertyModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  ATypePropertyFN () {
    return  'ATypeProperty' ;
  }
  static String  ATypePropertyEnFN () {
    return  'ATypePropertyEn' ;
  }
  static String  ATypePropertyArFN () {
    return  'ATypePropertyAr' ;
  }
  static String  ATypePropertyKrFN () {
    return  'ATypePropertyKr' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'ATypeProperty': '',
      'ATypePropertyEn': '',
      'ATypePropertyAr': '',
      'ATypePropertyKr': '',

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


      case 'ATypeProperty':
        {
          this.ATypeProperty = dynVal;
          break;
        }


      case 'ATypePropertyEn':
        {
          this.ATypePropertyEn = dynVal;
          break;
        }


      case 'ATypePropertyAr':
        {
          this.ATypePropertyAr = dynVal;
          break;
        }


      case 'ATypePropertyKr':
        {
          this.ATypePropertyKr = dynVal;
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


      case 'ATypeProperty':
        {
          return this.ATypeProperty;
        }


      case 'ATypePropertyEn':
        {
          return this.ATypePropertyEn;
        }


      case 'ATypePropertyAr':
        {
          return this.ATypePropertyAr;
        }


      case 'ATypePropertyKr':
        {
          return this.ATypePropertyKr;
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


            case 'ATypeProperty':
              {
                return '';
              }


            case 'ATypePropertyEn':
              {
                return '';
              }


            case 'ATypePropertyAr':
              {
                return '';
              }


            case 'ATypePropertyKr':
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


            case 'ATypeProperty':
              {
                return '';
              }


            case 'ATypePropertyEn':
              {
                return '';
              }


            case 'ATypePropertyAr':
              {
                return '';
              }


            case 'ATypePropertyKr':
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


            case 'ATypeProperty':
              {
                return '';
              }


            case 'ATypePropertyEn':
              {
                return '';
              }


            case 'ATypePropertyAr':
              {
                return '';
              }


            case 'ATypePropertyKr':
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
      'ATypeProperty',
      'ATypePropertyEn',
      'ATypePropertyAr',
      'ATypePropertyKr',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(ATypePropertyModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.ATypeProperty ?? '',
      instance.ATypePropertyEn ?? '',
      instance.ATypePropertyAr ?? '',
      instance.ATypePropertyKr ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(ATypePropertyModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ATypeProperty':  instance.ATypeProperty ?? '',
      'ATypePropertyEn':  instance.ATypePropertyEn ?? '',
      'ATypePropertyAr':  instance.ATypePropertyAr ?? '',
      'ATypePropertyKr':  instance.ATypePropertyKr ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(ATypePropertyModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'ATypeProperty':  instance.ATypeProperty ?? '',
      'ATypePropertyEn':  instance.ATypePropertyEn ?? '',
      'ATypePropertyAr':  instance.ATypePropertyAr ?? '',
      'ATypePropertyKr':  instance.ATypePropertyKr ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(ATypePropertyModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ATypeProperty':  instance.ATypeProperty ?? '',
      'ATypePropertyEn':  instance.ATypePropertyEn ?? '',
      'ATypePropertyAr':  instance.ATypePropertyAr ?? '',
      'ATypePropertyKr':  instance.ATypePropertyKr ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(ATypePropertyModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ATypeProperty':  instance.ATypeProperty ?? '',
      'ATypePropertyEn':  instance.ATypePropertyEn ?? '',
      'ATypePropertyAr':  instance.ATypePropertyAr ?? '',
      'ATypePropertyKr':  instance.ATypePropertyKr ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  ATypePropertyModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.ATypeProperty = mapData['ATypeProperty'] ?? '';
    this.ATypePropertyEn = mapData['ATypePropertyEn'] ?? '';
    this.ATypePropertyAr = mapData['ATypePropertyAr'] ?? '';
    this.ATypePropertyKr = mapData['ATypePropertyKr'] ?? '';

  }

  ATypePropertyModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.ATypeProperty = mapData['ATypeProperty'] ?? '';
    this.ATypePropertyEn = mapData['ATypePropertyEn'] ?? '';
    this.ATypePropertyAr = mapData['ATypePropertyAr'] ?? '';
    this.ATypePropertyKr = mapData['ATypePropertyKr'] ?? '';

  }

  ATypePropertyModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.ATypeProperty = mapData['ATypeProperty'] ?? '';
    this.ATypePropertyEn = mapData['ATypePropertyEn'] ?? '';
    this.ATypePropertyAr = mapData['ATypePropertyAr'] ?? '';
    this.ATypePropertyKr = mapData['ATypePropertyKr'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
