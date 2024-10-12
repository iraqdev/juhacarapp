import 'dart:typed_data';

class AValuePropertyForAllAppModel {

  AValuePropertyForAllAppModel(
      [
        this.id,
        this.Index,
        this.parentPropertyID,
        this.AValueDescpKr,
        this.AValueDescp,
        this.AValueDescpAr,
        this.AValueDescpFT,
        this.AValueLogo,
        this.OtherVal,
        this.LCD,
        this.keywordAVlaue,
        this.AVGroup,
        this.AVHideProperty,
        this.AVShowProperty,

      ]);

  String? id;
  int? Index;
  String? parentPropertyID;
  String? AValueDescpKr;
  String? AValueDescp;
  String? AValueDescpAr;
  String? AValueDescpFT;
  Map<dynamic, dynamic>? AValueLogo;
  String? OtherVal;
  DateTime? LCD;
  String? keywordAVlaue;
  String? AVGroup;
  String? AVHideProperty;
  String? AVShowProperty;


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
    return 'AValuePropertyForAllAppModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  parentPropertyIDFN () {
    return  'parentPropertyID' ;
  }
  static String  AValueDescpKrFN () {
    return  'AValueDescpKr' ;
  }
  static String  AValueDescpFN () {
    return  'AValueDescp' ;
  }
  static String  AValueDescpArFN () {
    return  'AValueDescpAr' ;
  }
  static String  AValueDescpFTFN () {
    return  'AValueDescpFT' ;
  }
  static String  AValueLogoFN () {
    return  'AValueLogo' ;
  }
  static String  OtherValFN () {
    return  'OtherVal' ;
  }
  static String  LCDFN () {
    return  'LCD' ;
  }
  static String  keywordAVlaueFN () {
    return  'keywordAVlaue' ;
  }
  static String  AVGroupFN () {
    return  'AVGroup' ;
  }
  static String  AVHidePropertyFN () {
    return  'AVHideProperty' ;
  }
  static String  AVShowPropertyFN () {
    return  'AVShowProperty' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'parentPropertyID': '',
      'AValueDescpKr': '',
      'AValueDescp': '',
      'AValueDescpAr': '',
      'AValueDescpFT': '',
      'AValueLogo':null,
      'OtherVal': '',
      'LCD': DateTime.now().toIso8601String(),
      'keywordAVlaue': '',
      'AVGroup': '',
      'AVHideProperty': '',
      'AVShowProperty': '',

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


      case 'parentPropertyID':
        {
          this.parentPropertyID = dynVal;
          break;
        }


      case 'AValueDescpKr':
        {
          this.AValueDescpKr = dynVal;
          break;
        }


      case 'AValueDescp':
        {
          this.AValueDescp = dynVal;
          break;
        }


      case 'AValueDescpAr':
        {
          this.AValueDescpAr = dynVal;
          break;
        }


      case 'AValueDescpFT':
        {
          this.AValueDescpFT = dynVal;
          break;
        }


      case 'AValueLogo':
        {
          this.AValueLogo = dynVal;
          break;
        }


      case 'OtherVal':
        {
          this.OtherVal = dynVal;
          break;
        }


      case 'LCD':
        {
          this.LCD = dynVal;
          break;
        }


      case 'keywordAVlaue':
        {
          this.keywordAVlaue = dynVal;
          break;
        }


      case 'AVGroup':
        {
          this.AVGroup = dynVal;
          break;
        }


      case 'AVHideProperty':
        {
          this.AVHideProperty = dynVal;
          break;
        }


      case 'AVShowProperty':
        {
          this.AVShowProperty = dynVal;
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


      case 'parentPropertyID':
        {
          return this.parentPropertyID;
        }


      case 'AValueDescpKr':
        {
          return this.AValueDescpKr;
        }


      case 'AValueDescp':
        {
          return this.AValueDescp;
        }


      case 'AValueDescpAr':
        {
          return this.AValueDescpAr;
        }


      case 'AValueDescpFT':
        {
          return this.AValueDescpFT;
        }


      case 'AValueLogo':
        {
          return this.AValueLogo;
        }


      case 'OtherVal':
        {
          return this.OtherVal;
        }


      case 'LCD':
        {
          return this.LCD;
        }


      case 'keywordAVlaue':
        {
          return this.keywordAVlaue;
        }


      case 'AVGroup':
        {
          return this.AVGroup;
        }


      case 'AVHideProperty':
        {
          return this.AVHideProperty;
        }


      case 'AVShowProperty':
        {
          return this.AVShowProperty;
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
                return 'id';
              }


            case 'Index':
              {
                return '#';
              }


            case 'parentPropertyID':
              {
                return 'Parent Property';
              }


            case 'AValueDescpKr':
              {
                return 'AValueDescpKr';
              }


            case 'AValueDescp':
              {
                return 'AValueDescp';
              }


            case 'AValueDescpAr':
              {
                return 'AValueDescpAr';
              }


            case 'AValueDescpFT':
              {
                return 'AValueDescpFT';
              }


            case 'AValueLogo':
              {
                return 'AValue Logo';
              }


            case 'OtherVal':
              {
                return 'OtherVal';
              }


            case 'LCD':
              {
                return 'last change date';
              }


            case 'keywordAVlaue':
              {
                return 'keywords';
              }


            case 'AVGroup':
              {
                return '';
              }


            case 'AVHideProperty':
              {
                return '';
              }


            case 'AVShowProperty':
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
                return 'id';
              }


            case 'Index':
              {
                return '#';
              }


            case 'parentPropertyID':
              {
                return 'Parent Property';
              }


            case 'AValueDescpKr':
              {
                return 'AValueDescpKr';
              }


            case 'AValueDescp':
              {
                return 'AValueDescp';
              }


            case 'AValueDescpAr':
              {
                return 'AValueDescpAr';
              }


            case 'AValueDescpFT':
              {
                return 'AValueDescpFT';
              }


            case 'AValueLogo':
              {
                return 'AValue Logo';
              }


            case 'OtherVal':
              {
                return 'OtherVal';
              }


            case 'LCD':
              {
                return 'last change date';
              }


            case 'keywordAVlaue':
              {
                return 'كلمات مفتاحية';
              }


            case 'AVGroup':
              {
                return '';
              }


            case 'AVHideProperty':
              {
                return '';
              }


            case 'AVShowProperty':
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
                return 'id';
              }


            case 'Index':
              {
                return '#';
              }


            case 'parentPropertyID':
              {
                return 'Parent Property';
              }


            case 'AValueDescpKr':
              {
                return 'AValueDescpKr';
              }


            case 'AValueDescp':
              {
                return 'AValueDescp';
              }


            case 'AValueDescpAr':
              {
                return 'AValueDescpAr';
              }


            case 'AValueDescpFT':
              {
                return 'AValueDescpFT';
              }


            case 'AValueLogo':
              {
                return 'AValue Logo';
              }


            case 'OtherVal':
              {
                return 'OtherVal';
              }


            case 'LCD':
              {
                return 'last change date';
              }


            case 'keywordAVlaue':
              {
                return 'keyword';
              }


            case 'AVGroup':
              {
                return '';
              }


            case 'AVHideProperty':
              {
                return '';
              }


            case 'AVShowProperty':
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
      'parentPropertyID',
      'AValueDescpKr',
      'AValueDescp',
      'AValueDescpAr',
      'AValueDescpFT',
      'AValueLogo',
      'OtherVal',
      'LCD',
      'keywordAVlaue',
      'AVGroup',
      'AVHideProperty',
      'AVShowProperty',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(AValuePropertyForAllAppModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.parentPropertyID ?? '',
      instance.AValueDescpKr ?? '',
      instance.AValueDescp ?? '',
      instance.AValueDescpAr ?? '',
      instance.AValueDescpFT ?? '',
      instance.AValueLogo ?? null,
      instance.OtherVal ?? '',
      instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      instance.keywordAVlaue ?? '',
      instance.AVGroup ?? '',
      instance.AVHideProperty ?? '',
      instance.AVShowProperty ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(AValuePropertyForAllAppModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'parentPropertyID':  instance.parentPropertyID ?? '',
      'AValueDescpKr':  instance.AValueDescpKr ?? '',
      'AValueDescp':  instance.AValueDescp ?? '',
      'AValueDescpAr':  instance.AValueDescpAr ?? '',
      'AValueDescpFT':  instance.AValueDescpFT ?? '',
      'AValueLogo':  instance.AValueLogo ?? null,
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'keywordAVlaue':  instance.keywordAVlaue ?? '',
      'AVGroup':  instance.AVGroup ?? '',
      'AVHideProperty':  instance.AVHideProperty ?? '',
      'AVShowProperty':  instance.AVShowProperty ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(AValuePropertyForAllAppModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'parentPropertyID':  instance.parentPropertyID ?? '',
      'AValueDescpKr':  instance.AValueDescpKr ?? '',
      'AValueDescp':  instance.AValueDescp ?? '',
      'AValueDescpAr':  instance.AValueDescpAr ?? '',
      'AValueDescpFT':  instance.AValueDescpFT ?? '',
      'AValueLogo':  instance.AValueLogo ?? null,
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'keywordAVlaue':  instance.keywordAVlaue ?? '',
      'AVGroup':  instance.AVGroup ?? '',
      'AVHideProperty':  instance.AVHideProperty ?? '',
      'AVShowProperty':  instance.AVShowProperty ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(AValuePropertyForAllAppModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'parentPropertyID':  instance.parentPropertyID ?? '',
      'AValueDescpKr':  instance.AValueDescpKr ?? '',
      'AValueDescp':  instance.AValueDescp ?? '',
      'AValueDescpAr':  instance.AValueDescpAr ?? '',
      'AValueDescpFT':  instance.AValueDescpFT ?? '',
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'keywordAVlaue':  instance.keywordAVlaue ?? '',
      'AVGroup':  instance.AVGroup ?? '',
      'AVHideProperty':  instance.AVHideProperty ?? '',
      'AVShowProperty':  instance.AVShowProperty ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(AValuePropertyForAllAppModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'parentPropertyID':  instance.parentPropertyID ?? '',
      'AValueDescpKr':  instance.AValueDescpKr ?? '',
      'AValueDescp':  instance.AValueDescp ?? '',
      'AValueDescpAr':  instance.AValueDescpAr ?? '',
      'AValueDescpFT':  instance.AValueDescpFT ?? '',
      'AValueLogo':  instance.AValueLogo ?? null,
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'keywordAVlaue':  instance.keywordAVlaue ?? '',
      'AVGroup':  instance.AVGroup ?? '',
      'AVHideProperty':  instance.AVHideProperty ?? '',
      'AVShowProperty':  instance.AVShowProperty ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  AValuePropertyForAllAppModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.parentPropertyID = mapData['parentPropertyID'] ?? '';
    this.AValueDescpKr = mapData['AValueDescpKr'] ?? '';
    this.AValueDescp = mapData['AValueDescp'] ?? '';
    this.AValueDescpAr = mapData['AValueDescpAr'] ?? '';
    this.AValueDescpFT = mapData['AValueDescpFT'] ?? '';
    this.AValueLogo = mapData['AValueLogo']==''?null: mapData['AValueLogo'] ;
    this.OtherVal = mapData['OtherVal'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.keywordAVlaue = mapData['keywordAVlaue'] ?? '';
    this.AVGroup = mapData['AVGroup'] ?? '';
    this.AVHideProperty = mapData['AVHideProperty'] ?? '';
    this.AVShowProperty = mapData['AVShowProperty'] ?? '';

  }

  AValuePropertyForAllAppModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.parentPropertyID = mapData['parentPropertyID'] ?? '';
    this.AValueDescpKr = mapData['AValueDescpKr'] ?? '';
    this.AValueDescp = mapData['AValueDescp'] ?? '';
    this.AValueDescpAr = mapData['AValueDescpAr'] ?? '';
    this.AValueDescpFT = mapData['AValueDescpFT'] ?? '';
    this.AValueLogo = mapData['AValueLogo']==''?null: mapData['AValueLogo'] ;
    this.OtherVal = mapData['OtherVal'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.keywordAVlaue = mapData['keywordAVlaue'] ?? '';
    this.AVGroup = mapData['AVGroup'] ?? '';
    this.AVHideProperty = mapData['AVHideProperty'] ?? '';
    this.AVShowProperty = mapData['AVShowProperty'] ?? '';

  }

  AValuePropertyForAllAppModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.parentPropertyID = mapData['parentPropertyID'] ?? '';
    this.AValueDescpKr = mapData['AValueDescpKr'] ?? '';
    this.AValueDescp = mapData['AValueDescp'] ?? '';
    this.AValueDescpAr = mapData['AValueDescpAr'] ?? '';
    this.AValueDescpFT = mapData['AValueDescpFT'] ?? '';
    this.AValueLogo = mapData['AValueLogo']==''?null: mapData['AValueLogo'] ;
    this.OtherVal = mapData['OtherVal'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.keywordAVlaue = mapData['keywordAVlaue'] ?? '';
    this.AVGroup = mapData['AVGroup'] ?? '';
    this.AVHideProperty = mapData['AVHideProperty'] ?? '';
    this.AVShowProperty = mapData['AVShowProperty'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
