import 'dart:typed_data';

class HierarchyPropertyModel {

  HierarchyPropertyModel(
      [
        this.id,
        this.Index,
        this.HIndex,
        this.ArTitle,
        this.ArDesc,
        this.EnTitle,
        this.EnDesc,
        this.KrTitle,
        this.KrDesc,
        this.ImagePath,
        this.FT,
        this.OtherVal,
        this.LCD,

      ]);

  String? id;
  int? Index;
  String? HIndex;
  String? ArTitle;
  String? ArDesc;
  String? EnTitle;
  String? EnDesc;
  String? KrTitle;
  String? KrDesc;
  Map<dynamic, dynamic>? ImagePath;
  String? FT;
  String? OtherVal;
  DateTime? LCD;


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
    return 'HierarchyPropertyModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  HIndexFN () {
    return  'HIndex' ;
  }
  static String  ArTitleFN () {
    return  'ArTitle' ;
  }
  static String  ArDescFN () {
    return  'ArDesc' ;
  }
  static String  EnTitleFN () {
    return  'EnTitle' ;
  }
  static String  EnDescFN () {
    return  'EnDesc' ;
  }
  static String  KrTitleFN () {
    return  'KrTitle' ;
  }
  static String  KrDescFN () {
    return  'KrDesc' ;
  }
  static String  ImagePathFN () {
    return  'ImagePath' ;
  }
  static String  FTFN () {
    return  'FT' ;
  }
  static String  OtherValFN () {
    return  'OtherVal' ;
  }
  static String  LCDFN () {
    return  'LCD' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'HIndex': '',
      'ArTitle': '',
      'ArDesc': '',
      'EnTitle': '',
      'EnDesc': '',
      'KrTitle': '',
      'KrDesc': '',
      'ImagePath':null,
      'FT': '',
      'OtherVal': '',
      'LCD': DateTime.now().toIso8601String(),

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


      case 'HIndex':
        {
          this.HIndex = dynVal;
          break;
        }


      case 'ArTitle':
        {
          this.ArTitle = dynVal;
          break;
        }


      case 'ArDesc':
        {
          this.ArDesc = dynVal;
          break;
        }


      case 'EnTitle':
        {
          this.EnTitle = dynVal;
          break;
        }


      case 'EnDesc':
        {
          this.EnDesc = dynVal;
          break;
        }


      case 'KrTitle':
        {
          this.KrTitle = dynVal;
          break;
        }


      case 'KrDesc':
        {
          this.KrDesc = dynVal;
          break;
        }


      case 'ImagePath':
        {
          this.ImagePath = dynVal;
          break;
        }


      case 'FT':
        {
          this.FT = dynVal;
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


      case 'HIndex':
        {
          return this.HIndex;
        }


      case 'ArTitle':
        {
          return this.ArTitle;
        }


      case 'ArDesc':
        {
          return this.ArDesc;
        }


      case 'EnTitle':
        {
          return this.EnTitle;
        }


      case 'EnDesc':
        {
          return this.EnDesc;
        }


      case 'KrTitle':
        {
          return this.KrTitle;
        }


      case 'KrDesc':
        {
          return this.KrDesc;
        }


      case 'ImagePath':
        {
          return this.ImagePath;
        }


      case 'FT':
        {
          return this.FT;
        }


      case 'OtherVal':
        {
          return this.OtherVal;
        }


      case 'LCD':
        {
          return this.LCD;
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
                return 'Index';
              }


            case 'HIndex':
              {
                return 'H-Index';
              }


            case 'ArTitle':
              {
                return 'ArTitle';
              }


            case 'ArDesc':
              {
                return 'ArDesc';
              }


            case 'EnTitle':
              {
                return 'EnTitle';
              }


            case 'EnDesc':
              {
                return 'EnDesc';
              }


            case 'KrTitle':
              {
                return 'KrTitle';
              }


            case 'KrDesc':
              {
                return 'KrDesc';
              }


            case 'ImagePath':
              {
                return 'Image';
              }


            case 'FT':
              {
                return '';
              }


            case 'OtherVal':
              {
                return '';
              }


            case 'LCD':
              {
                return 'lcd';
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
                return 'Index';
              }


            case 'HIndex':
              {
                return 'H-Index';
              }


            case 'ArTitle':
              {
                return 'ArTitle';
              }


            case 'ArDesc':
              {
                return 'ArDesc';
              }


            case 'EnTitle':
              {
                return 'EnTitle';
              }


            case 'EnDesc':
              {
                return 'EnDesc';
              }


            case 'KrTitle':
              {
                return 'KrTitle';
              }


            case 'KrDesc':
              {
                return 'KrDesc';
              }


            case 'ImagePath':
              {
                return 'Image';
              }


            case 'FT':
              {
                return '';
              }


            case 'OtherVal':
              {
                return '';
              }


            case 'LCD':
              {
                return 'lcd';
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
                return 'Index';
              }


            case 'HIndex':
              {
                return 'H-Index';
              }


            case 'ArTitle':
              {
                return 'ArTitle';
              }


            case 'ArDesc':
              {
                return 'ArDesc';
              }


            case 'EnTitle':
              {
                return 'EnTitle';
              }


            case 'EnDesc':
              {
                return 'EnDesc';
              }


            case 'KrTitle':
              {
                return 'KrTitle';
              }


            case 'KrDesc':
              {
                return 'KrDesc';
              }


            case 'ImagePath':
              {
                return 'Image';
              }


            case 'FT':
              {
                return '';
              }


            case 'OtherVal':
              {
                return '';
              }


            case 'LCD':
              {
                return 'lcd';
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
      'HIndex',
      'ArTitle',
      'ArDesc',
      'EnTitle',
      'EnDesc',
      'KrTitle',
      'KrDesc',
      'ImagePath',
      'FT',
      'OtherVal',
      'LCD',

    ];
  }

  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(HierarchyPropertyModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.HIndex ?? '',
      instance.ArTitle ?? '',
      instance.ArDesc ?? '',
      instance.EnTitle ?? '',
      instance.EnDesc ?? '',
      instance.KrTitle ?? '',
      instance.KrDesc ?? '',
      instance.ImagePath ?? null,
      instance.FT ?? '',
      instance.OtherVal ?? '',
      instance.LCD != null ? instance.LCD!.toIso8601String() : '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(HierarchyPropertyModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'HIndex':  instance.HIndex ?? '',
      'ArTitle':  instance.ArTitle ?? '',
      'ArDesc':  instance.ArDesc ?? '',
      'EnTitle':  instance.EnTitle ?? '',
      'EnDesc':  instance.EnDesc ?? '',
      'KrTitle':  instance.KrTitle ?? '',
      'KrDesc':  instance.KrDesc ?? '',
      'ImagePath':  instance.ImagePath ?? null,
      'FT':  instance.FT ?? '',
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(HierarchyPropertyModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'HIndex':  instance.HIndex ?? '',
      'ArTitle':  instance.ArTitle ?? '',
      'ArDesc':  instance.ArDesc ?? '',
      'EnTitle':  instance.EnTitle ?? '',
      'EnDesc':  instance.EnDesc ?? '',
      'KrTitle':  instance.KrTitle ?? '',
      'KrDesc':  instance.KrDesc ?? '',
      'ImagePath':  instance.ImagePath ?? null,
      'FT':  instance.FT ?? '',
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(HierarchyPropertyModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'HIndex':  instance.HIndex ?? '',
      'ArTitle':  instance.ArTitle ?? '',
      'ArDesc':  instance.ArDesc ?? '',
      'EnTitle':  instance.EnTitle ?? '',
      'EnDesc':  instance.EnDesc ?? '',
      'KrTitle':  instance.KrTitle ?? '',
      'KrDesc':  instance.KrDesc ?? '',
      'ImagePath':  instance.ImagePath ?? null,
      'FT':  instance.FT ?? '',
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(HierarchyPropertyModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'HIndex':  instance.HIndex ?? '',
      'ArTitle':  instance.ArTitle ?? '',
      'ArDesc':  instance.ArDesc ?? '',
      'EnTitle':  instance.EnTitle ?? '',
      'EnDesc':  instance.EnDesc ?? '',
      'KrTitle':  instance.KrTitle ?? '',
      'KrDesc':  instance.KrDesc ?? '',
      'ImagePath':  instance.ImagePath ?? null,
      'FT':  instance.FT ?? '',
      'OtherVal':  instance.OtherVal ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  HierarchyPropertyModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.HIndex = mapData['HIndex'] ?? '';
    this.ArTitle = mapData['ArTitle'] ?? '';
    this.ArDesc = mapData['ArDesc'] ?? '';
    this.EnTitle = mapData['EnTitle'] ?? '';
    this.EnDesc = mapData['EnDesc'] ?? '';
    this.KrTitle = mapData['KrTitle'] ?? '';
    this.KrDesc = mapData['KrDesc'] ?? '';
    this.ImagePath = mapData['ImagePath']==''?null: mapData['ImagePath'] ;
    this.FT = mapData['FT'] ?? '';
    this.OtherVal = mapData['OtherVal'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);

  }

  HierarchyPropertyModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.HIndex = mapData['HIndex'] ?? '';
    this.ArTitle = mapData['ArTitle'] ?? '';
    this.ArDesc = mapData['ArDesc'] ?? '';
    this.EnTitle = mapData['EnTitle'] ?? '';
    this.EnDesc = mapData['EnDesc'] ?? '';
    this.KrTitle = mapData['KrTitle'] ?? '';
    this.KrDesc = mapData['KrDesc'] ?? '';
    this.ImagePath = mapData['ImagePath']==''?null: mapData['ImagePath'] ;
    this.FT = mapData['FT'] ?? '';
    this.OtherVal = mapData['OtherVal'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);

  }

  HierarchyPropertyModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.HIndex = mapData['HIndex'] ?? '';
    this.ArTitle = mapData['ArTitle'] ?? '';
    this.ArDesc = mapData['ArDesc'] ?? '';
    this.EnTitle = mapData['EnTitle'] ?? '';
    this.EnDesc = mapData['EnDesc'] ?? '';
    this.KrTitle = mapData['KrTitle'] ?? '';
    this.KrDesc = mapData['KrDesc'] ?? '';
    this.ImagePath = mapData['ImagePath']==''?null: mapData['ImagePath'] ;
    this.FT = mapData['FT'] ?? '';
    this.OtherVal = mapData['OtherVal'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
