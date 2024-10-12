import 'dart:typed_data';

class SubLinkModel {

  SubLinkModel(
      [
        this.id,
        this.Index,
        this.IdParentMasterProperty,
        this.ParentMasterProperty,
        this.IdMainValue,
        this.MainValue,
        this.IdMainSubLink,
        this.IdSubValue,
        this.SubValue,
        this.IdParentSubProperty,
        this.ParentSubProperty,
        this.LCD,
        this.IdParentMainSubLink,

      ]);

  String? id;
  int? Index;
  String? IdParentMasterProperty;
  String? ParentMasterProperty;
  String? IdMainValue;
  String? MainValue;
  String? IdMainSubLink;
  String? IdSubValue;
  String? SubValue;
  String? IdParentSubProperty;
  String? ParentSubProperty;
  DateTime? LCD;
  String? IdParentMainSubLink;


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
    return 'SubLinkModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  IdParentMasterPropertyFN () {
    return  'IdParentMasterProperty' ;
  }
  static String  ParentMasterPropertyFN () {
    return  'ParentMasterProperty' ;
  }
  static String  IdMainValueFN () {
    return  'IdMainValue' ;
  }
  static String  MainValueFN () {
    return  'MainValue' ;
  }
  static String  IdMainSubLinkFN () {
    return  'IdMainSubLink' ;
  }
  static String  IdSubValueFN () {
    return  'IdSubValue' ;
  }
  static String  SubValueFN () {
    return  'SubValue' ;
  }
  static String  IdParentSubPropertyFN () {
    return  'IdParentSubProperty' ;
  }
  static String  ParentSubPropertyFN () {
    return  'ParentSubProperty' ;
  }
  static String  LCDFN () {
    return  'LCD' ;
  }
  static String  IdParentMainSubLinkFN () {
    return  'IdParentMainSubLink' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'IdParentMasterProperty': '',
      'ParentMasterProperty': '',
      'IdMainValue': '',
      'MainValue': '',
      'IdMainSubLink': '',
      'IdSubValue': '',
      'SubValue': '',
      'IdParentSubProperty': '',
      'ParentSubProperty': '',
      'LCD': DateTime.now().toIso8601String(),
      'IdParentMainSubLink': '',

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


      case 'IdParentMasterProperty':
        {
          this.IdParentMasterProperty = dynVal;
          break;
        }


      case 'ParentMasterProperty':
        {
          this.ParentMasterProperty = dynVal;
          break;
        }


      case 'IdMainValue':
        {
          this.IdMainValue = dynVal;
          break;
        }


      case 'MainValue':
        {
          this.MainValue = dynVal;
          break;
        }


      case 'IdMainSubLink':
        {
          this.IdMainSubLink = dynVal;
          break;
        }


      case 'IdSubValue':
        {
          this.IdSubValue = dynVal;
          break;
        }


      case 'SubValue':
        {
          this.SubValue = dynVal;
          break;
        }


      case 'IdParentSubProperty':
        {
          this.IdParentSubProperty = dynVal;
          break;
        }


      case 'ParentSubProperty':
        {
          this.ParentSubProperty = dynVal;
          break;
        }


      case 'LCD':
        {
          this.LCD = dynVal;
          break;
        }


      case 'IdParentMainSubLink':
        {
          this.IdParentMainSubLink = dynVal;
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


      case 'IdParentMasterProperty':
        {
          return this.IdParentMasterProperty;
        }


      case 'ParentMasterProperty':
        {
          return this.ParentMasterProperty;
        }


      case 'IdMainValue':
        {
          return this.IdMainValue;
        }


      case 'MainValue':
        {
          return this.MainValue;
        }


      case 'IdMainSubLink':
        {
          return this.IdMainSubLink;
        }


      case 'IdSubValue':
        {
          return this.IdSubValue;
        }


      case 'SubValue':
        {
          return this.SubValue;
        }


      case 'IdParentSubProperty':
        {
          return this.IdParentSubProperty;
        }


      case 'ParentSubProperty':
        {
          return this.ParentSubProperty;
        }


      case 'LCD':
        {
          return this.LCD;
        }


      case 'IdParentMainSubLink':
        {
          return this.IdParentMainSubLink;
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


            case 'IdParentMasterProperty':
              {
                return 'Parent Master Property';
              }


            case 'ParentMasterProperty':
              {
                return 'Parent Master Property';
              }


            case 'IdMainValue':
              {
                return 'Main Value';
              }


            case 'MainValue':
              {
                return 'Main Value';
              }


            case 'IdMainSubLink':
              {
                return 'Main Value';
              }


            case 'IdSubValue':
              {
                return 'Sub Value';
              }


            case 'SubValue':
              {
                return 'Sub Value';
              }


            case 'IdParentSubProperty':
              {
                return 'Parent Sub Property';
              }


            case 'ParentSubProperty':
              {
                return 'Parent Sub Property';
              }


            case 'LCD':
              {
                return 'LCD';
              }


            case 'IdParentMainSubLink':
              {
                return 'IdParentMainSubLink';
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


            case 'IdParentMasterProperty':
              {
                return 'Parent Master Property';
              }


            case 'ParentMasterProperty':
              {
                return 'Parent Master Property';
              }


            case 'IdMainValue':
              {
                return 'Main Value';
              }


            case 'MainValue':
              {
                return 'Main Value';
              }


            case 'IdMainSubLink':
              {
                return 'Main Value';
              }


            case 'IdSubValue':
              {
                return 'Sub Value';
              }


            case 'SubValue':
              {
                return 'Sub Value';
              }


            case 'IdParentSubProperty':
              {
                return 'Parent Sub Property';
              }


            case 'ParentSubProperty':
              {
                return 'Parent Sub Property';
              }


            case 'LCD':
              {
                return 'LCD';
              }


            case 'IdParentMainSubLink':
              {
                return 'IdParentMainSubLink';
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


            case 'IdParentMasterProperty':
              {
                return 'Parent Master Property';
              }


            case 'ParentMasterProperty':
              {
                return 'Parent Master Property';
              }


            case 'IdMainValue':
              {
                return 'Main Value';
              }


            case 'MainValue':
              {
                return 'Main Value';
              }


            case 'IdMainSubLink':
              {
                return 'Main Value';
              }


            case 'IdSubValue':
              {
                return 'Sub Value';
              }


            case 'SubValue':
              {
                return 'Sub Value';
              }


            case 'IdParentSubProperty':
              {
                return 'Parent Sub Property';
              }


            case 'ParentSubProperty':
              {
                return 'Parent Sub Property';
              }


            case 'LCD':
              {
                return 'LCD';
              }


            case 'IdParentMainSubLink':
              {
                return 'IdParentMainSubLink';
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
      'IdParentMasterProperty',
      'ParentMasterProperty',
      'IdMainValue',
      'MainValue',
      'IdMainSubLink',
      'IdSubValue',
      'SubValue',
      'IdParentSubProperty',
      'ParentSubProperty',
      'LCD',
      'IdParentMainSubLink',

    ];
  }

  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(SubLinkModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.IdParentMasterProperty ?? '',
      instance.ParentMasterProperty ?? '',
      instance.IdMainValue ?? '',
      instance.MainValue ?? '',
      instance.IdMainSubLink ?? '',
      instance.IdSubValue ?? '',
      instance.SubValue ?? '',
      instance.IdParentSubProperty ?? '',
      instance.ParentSubProperty ?? '',
      instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      instance.IdParentMainSubLink ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SubLinkModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'IdParentMasterProperty':  instance.IdParentMasterProperty ?? '',
      'ParentMasterProperty':  instance.ParentMasterProperty ?? '',
      'IdMainValue':  instance.IdMainValue ?? '',
      'MainValue':  instance.MainValue ?? '',
      'IdMainSubLink':  instance.IdMainSubLink ?? '',
      'IdSubValue':  instance.IdSubValue ?? '',
      'SubValue':  instance.SubValue ?? '',
      'IdParentSubProperty':  instance.IdParentSubProperty ?? '',
      'ParentSubProperty':  instance.ParentSubProperty ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'IdParentMainSubLink':  instance.IdParentMainSubLink ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SubLinkModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'IdParentMasterProperty':  instance.IdParentMasterProperty ?? '',
      'ParentMasterProperty':  instance.ParentMasterProperty ?? '',
      'IdMainValue':  instance.IdMainValue ?? '',
      'MainValue':  instance.MainValue ?? '',
      'IdMainSubLink':  instance.IdMainSubLink ?? '',
      'IdSubValue':  instance.IdSubValue ?? '',
      'SubValue':  instance.SubValue ?? '',
      'IdParentSubProperty':  instance.IdParentSubProperty ?? '',
      'ParentSubProperty':  instance.ParentSubProperty ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'IdParentMainSubLink':  instance.IdParentMainSubLink ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SubLinkModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'IdParentMasterProperty':  instance.IdParentMasterProperty ?? '',
      'ParentMasterProperty':  instance.ParentMasterProperty ?? '',
      'IdMainValue':  instance.IdMainValue ?? '',
      'MainValue':  instance.MainValue ?? '',
      'IdMainSubLink':  instance.IdMainSubLink ?? '',
      'IdSubValue':  instance.IdSubValue ?? '',
      'SubValue':  instance.SubValue ?? '',
      'IdParentSubProperty':  instance.IdParentSubProperty ?? '',
      'ParentSubProperty':  instance.ParentSubProperty ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'IdParentMainSubLink':  instance.IdParentMainSubLink ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SubLinkModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'IdParentMasterProperty':  instance.IdParentMasterProperty ?? '',
      'ParentMasterProperty':  instance.ParentMasterProperty ?? '',
      'IdMainValue':  instance.IdMainValue ?? '',
      'MainValue':  instance.MainValue ?? '',
      'IdMainSubLink':  instance.IdMainSubLink ?? '',
      'IdSubValue':  instance.IdSubValue ?? '',
      'SubValue':  instance.SubValue ?? '',
      'IdParentSubProperty':  instance.IdParentSubProperty ?? '',
      'ParentSubProperty':  instance.ParentSubProperty ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'IdParentMainSubLink':  instance.IdParentMainSubLink ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  SubLinkModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.IdParentMasterProperty = mapData['IdParentMasterProperty'] ?? '';
    this.ParentMasterProperty = mapData['ParentMasterProperty'] ?? '';
    this.IdMainValue = mapData['IdMainValue'] ?? '';
    this.MainValue = mapData['MainValue'] ?? '';
    this.IdMainSubLink = mapData['IdMainSubLink'] ?? '';
    this.IdSubValue = mapData['IdSubValue'] ?? '';
    this.SubValue = mapData['SubValue'] ?? '';
    this.IdParentSubProperty = mapData['IdParentSubProperty'] ?? '';
    this.ParentSubProperty = mapData['ParentSubProperty'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.IdParentMainSubLink = mapData['IdParentMainSubLink'] ?? '';

  }

  SubLinkModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.IdParentMasterProperty = mapData['IdParentMasterProperty'] ?? '';
    this.ParentMasterProperty = mapData['ParentMasterProperty'] ?? '';
    this.IdMainValue = mapData['IdMainValue'] ?? '';
    this.MainValue = mapData['MainValue'] ?? '';
    this.IdMainSubLink = mapData['IdMainSubLink'] ?? '';
    this.IdSubValue = mapData['IdSubValue'] ?? '';
    this.SubValue = mapData['SubValue'] ?? '';
    this.IdParentSubProperty = mapData['IdParentSubProperty'] ?? '';
    this.ParentSubProperty = mapData['ParentSubProperty'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.IdParentMainSubLink = mapData['IdParentMainSubLink'] ?? '';

  }

  SubLinkModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.IdParentMasterProperty = mapData['IdParentMasterProperty'] ?? '';
    this.ParentMasterProperty = mapData['ParentMasterProperty'] ?? '';
    this.IdMainValue = mapData['IdMainValue'] ?? '';
    this.MainValue = mapData['MainValue'] ?? '';
    this.IdMainSubLink = mapData['IdMainSubLink'] ?? '';
    this.IdSubValue = mapData['IdSubValue'] ?? '';
    this.SubValue = mapData['SubValue'] ?? '';
    this.IdParentSubProperty = mapData['IdParentSubProperty'] ?? '';
    this.ParentSubProperty = mapData['ParentSubProperty'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.IdParentMainSubLink = mapData['IdParentMainSubLink'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
