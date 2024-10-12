import 'dart:typed_data';

class SettingOperationModel {

  SettingOperationModel(
      [
        this.id,
        this.Index,
        this.OperationType,
        this.OperationTypeEn,
        this.OperationTypeAr,
        this.OperationTypeKr,

      ]);

  String? id;
  int? Index;
  String? OperationType;
  String? OperationTypeEn;
  String? OperationTypeAr;
  String? OperationTypeKr;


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
    return 'SettingOperationModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  OperationTypeFN () {
    return  'OperationType' ;
  }
  static String  OperationTypeEnFN () {
    return  'OperationTypeEn' ;
  }
  static String  OperationTypeArFN () {
    return  'OperationTypeAr' ;
  }
  static String  OperationTypeKrFN () {
    return  'OperationTypeKr' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'OperationType': '',
      'OperationTypeEn': '',
      'OperationTypeAr': '',
      'OperationTypeKr': '',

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


      case 'OperationType':
        {
          this.OperationType = dynVal;
          break;
        }


      case 'OperationTypeEn':
        {
          this.OperationTypeEn = dynVal;
          break;
        }


      case 'OperationTypeAr':
        {
          this.OperationTypeAr = dynVal;
          break;
        }


      case 'OperationTypeKr':
        {
          this.OperationTypeKr = dynVal;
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


      case 'OperationType':
        {
          return this.OperationType;
        }


      case 'OperationTypeEn':
        {
          return this.OperationTypeEn;
        }


      case 'OperationTypeAr':
        {
          return this.OperationTypeAr;
        }


      case 'OperationTypeKr':
        {
          return this.OperationTypeKr;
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


            case 'OperationType':
              {
                return 'Operation purpose ';
              }


            case 'OperationTypeEn':
              {
                return 'Operation purpose ';
              }


            case 'OperationTypeAr':
              {
                return 'Operation purpose ';
              }


            case 'OperationTypeKr':
              {
                return 'Operation purpose ';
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


            case 'OperationType':
              {
                return 'الغرض من العملية';
              }


            case 'OperationTypeEn':
              {
                return 'الغرض من العملية';
              }


            case 'OperationTypeAr':
              {
                return 'الغرض من العملية';
              }


            case 'OperationTypeKr':
              {
                return 'الغرض من العملية';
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


            case 'OperationType':
              {
                return 'الغرض من العملية';
              }


            case 'OperationTypeEn':
              {
                return 'الغرض من العملية';
              }


            case 'OperationTypeAr':
              {
                return 'الغرض من العملية';
              }


            case 'OperationTypeKr':
              {
                return 'الغرض من العملية';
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
      'OperationType',
      'OperationTypeEn',
      'OperationTypeAr',
      'OperationTypeKr',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(SettingOperationModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.OperationType ?? '',
      instance.OperationTypeEn ?? '',
      instance.OperationTypeAr ?? '',
      instance.OperationTypeKr ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SettingOperationModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'OperationType':  instance.OperationType ?? '',
      'OperationTypeEn':  instance.OperationTypeEn ?? '',
      'OperationTypeAr':  instance.OperationTypeAr ?? '',
      'OperationTypeKr':  instance.OperationTypeKr ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SettingOperationModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'OperationType':  instance.OperationType ?? '',
      'OperationTypeEn':  instance.OperationTypeEn ?? '',
      'OperationTypeAr':  instance.OperationTypeAr ?? '',
      'OperationTypeKr':  instance.OperationTypeKr ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SettingOperationModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'OperationType':  instance.OperationType ?? '',
      'OperationTypeEn':  instance.OperationTypeEn ?? '',
      'OperationTypeAr':  instance.OperationTypeAr ?? '',
      'OperationTypeKr':  instance.OperationTypeKr ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SettingOperationModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'OperationType':  instance.OperationType ?? '',
      'OperationTypeEn':  instance.OperationTypeEn ?? '',
      'OperationTypeAr':  instance.OperationTypeAr ?? '',
      'OperationTypeKr':  instance.OperationTypeKr ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  SettingOperationModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.OperationType = mapData['OperationType'] ?? '';
    this.OperationTypeEn = mapData['OperationTypeEn'] ?? '';
    this.OperationTypeAr = mapData['OperationTypeAr'] ?? '';
    this.OperationTypeKr = mapData['OperationTypeKr'] ?? '';

  }

  SettingOperationModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.OperationType = mapData['OperationType'] ?? '';
    this.OperationTypeEn = mapData['OperationTypeEn'] ?? '';
    this.OperationTypeAr = mapData['OperationTypeAr'] ?? '';
    this.OperationTypeKr = mapData['OperationTypeKr'] ?? '';

  }

  SettingOperationModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.OperationType = mapData['OperationType'] ?? '';
    this.OperationTypeEn = mapData['OperationTypeEn'] ?? '';
    this.OperationTypeAr = mapData['OperationTypeAr'] ?? '';
    this.OperationTypeKr = mapData['OperationTypeKr'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
