import 'dart:typed_data';

class AnyListModel {

  AnyListModel(
      [
        this.id,
        this.Index,
        this.NameVal,
        this.DiscrptionVal,
        this.OtherValue,
        this.FilterVal,
        this.ImageInfo,
        this.isSelect
      ]);

  String? id;
  int? Index;
  String? NameVal;
  String? DiscrptionVal;
  String? OtherValue;
  String? FilterVal;
  Map<dynamic, dynamic>? ImageInfo;
  bool? isSelect;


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
    return 'AnyListModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  NameValFN () {
    return  'NameVal' ;
  }
  static String DiscrptionValFN(){
    return 'DiscrptionVal';
  }
  static String  FilterValFN () {
    return  'FilterVal' ;
  }
  static String  ImageInfoFN () {
    return  'ImageInfo' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'NameVal': '',
      'DiscrptionVal':'',
      'FilterVal': '',
      'OtherValue':'',
      'ImageInfo':null,
      'isSelect':false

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


      case 'NameVal':
        {
          this.NameVal = dynVal;
          break;
        }

      case 'DiscrptionVal':
        {
          this.DiscrptionVal=dynVal;
          break;
        }

      case 'FilterVal':
        {
          this.FilterVal = dynVal;
          break;
        }


      case 'ImageInfo':
        {
          this.ImageInfo = dynVal;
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


      case 'NameVal':
        {
          return this.NameVal;
        }
      case 'DiscrptionVal':
        {
          return this.DiscrptionVal;
        }


      case 'FilterVal':
        {
          return this.FilterVal;
        }


      case 'ImageInfo':
        {
          return this.ImageInfo;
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


            case 'NameVal':
              {
                return 'NameVal';
              }
            case 'DiscrptionVal':
              {
                return 'DiscrptionVal';
              }

            case 'FilterVal':
              {
                return 'FilterVal';
              }


            case 'ImageInfo':
              {
                return 'ImageInfo';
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


            case 'NameVal':
              {
                return 'NameVal';
              }
            case 'DiscrptionVal':
              {
                return 'DiscrptionVal';
              }

            case 'FilterVal':
              {
                return 'FilterVal';
              }


            case 'ImageInfo':
              {
                return 'ImageInfo';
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


            case 'NameVal':
              {
                return 'NameVal';
              }
            case 'DiscrptionVal':
              {
                return 'DiscrptionVal';
              }


            case 'FilterVal':
              {
                return 'FilterVal';
              }


            case 'ImageInfo':
              {
                return 'ImageInfo';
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
      'NameVal',
      'DiscrptionVal',
      'FilterVal',
      'ImageInfo',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(AnyListModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.NameVal ?? '',
      instance.DiscrptionVal??'',
      instance.FilterVal ?? '',
      instance.ImageInfo ?? null,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(AnyListModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'NameVal':  instance.NameVal ?? '',
      'DiscrptionVal':instance.DiscrptionVal??'',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(AnyListModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'NameVal':  instance.NameVal ?? '',
      'DiscrptionVal':instance.DiscrptionVal??'',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(AnyListModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'NameVal':  instance.NameVal ?? '',
      'DiscrptionVal':instance.DiscrptionVal??'',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(AnyListModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'NameVal':  instance.NameVal ?? '',
      'DiscrptionVal':instance.DiscrptionVal??'',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  AnyListModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.NameVal = mapData['NameVal'] ?? '';
    this.DiscrptionVal = mapData['DiscrptionVal'] ?? '';
    this.FilterVal = mapData['FilterVal'] ?? '';
    this.ImageInfo = mapData['ImageInfo']==''?null: mapData['ImageInfo'] ;

  }

  AnyListModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.NameVal = mapData['NameVal'] ?? '';
    this.DiscrptionVal = mapData['DiscrptionVal'] ?? '';
    this.FilterVal = mapData['FilterVal'] ?? '';
    this.ImageInfo = mapData['ImageInfo']==''?null: mapData['ImageInfo'] ;

  }

  AnyListModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.NameVal = mapData['NameVal'] ?? '';
    this.DiscrptionVal = mapData['DiscrptionVal'] ?? '';
    this.FilterVal = mapData['FilterVal'] ?? '';
    this.ImageInfo = mapData['ImageInfo']==''?null: mapData['ImageInfo'] ;

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
