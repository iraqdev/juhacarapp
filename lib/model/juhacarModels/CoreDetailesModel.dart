import 'dart:typed_data';

class CoreDetailesModel {

  CoreDetailesModel(
      [
        this.id,
        this.Core_id,
        this.Index,
        this.HaveLogoAProperty,
        this.APropertyLogo,
        this.AProperty,
        this.HaveLogoAValue,
        this.LogoAValue,
        this.AValueId,
        this.AValueString,
        this.AValueInt,
        this.AValueDouble,
        this.AValueDateTime,
        this.AValueBool,
        this.AValueTypeRefrence,

      ]);

  String? id;
  String? Core_id;
  int? Index;
  bool? HaveLogoAProperty;
  Map<String, dynamic>? APropertyLogo;
  String? AProperty;
  String? HaveLogoAValue;
  Map<String, dynamic>? LogoAValue;
  String? AValueId;
  String? AValueString;
  int? AValueInt;
  double? AValueDouble;
  DateTime? AValueDateTime;
  bool? AValueBool;
  String? AValueTypeRefrence;
  // FilterValue
  //ListValue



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
    return 'CoreDetailesModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  Core_idFN () {
    return  'Core_id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  HaveLogoAPropertyFN () {
    return  'HaveLogoAProperty' ;
  }
  static String  APropertyLogoFN () {
    return  'APropertyLogo' ;
  }
  static String  APropertyFN () {
    return  'AProperty' ;
  }
  static String  HaveLogoAValueFN () {
    return  'HaveLogoAValue' ;
  }
  static String  LogoAValueFN () {
    return  'LogoAValue' ;
  }
  static String  AValueIdFN () {
    return  'AValueId' ;
  }
  static String  AValueStringFN () {
    return  'AValueString' ;
  }
  static String  AValueIntFN () {
    return  'AValueInt' ;
  }
  static String  AValueDoubleFN () {
    return  'AValueDouble' ;
  }
  static String  AValueDateTimeFN () {
    return  'AValueDateTime' ;
  }
  static String  AValueBoolFN () {
    return  'AValueBool' ;
  }
  static String  AValueTypeRefrenceFN () {
    return  'AValueTypeRefrence' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Core_id': '',
      'Index': 0,
      'HaveLogoAProperty':false,
      'APropertyLogo':null,
      'AProperty': '',
      'HaveLogoAValue': '',
      'LogoAValue':null,
      'AValueId': '',
      'AValueString': '',
      'AValueInt': 0,
      'AValueDouble':0.0,
      'AValueDateTime': DateTime.now().toIso8601String(),
      'AValueBool':false,
      'AValueTypeRefrence': '',

    };
  }

  void setDynVal(String field, dynamic dynVal) {
    switch (field) {


      case 'id':
        {
          this.id = dynVal;
          break;
        }


      case 'Core_id':
        {
          this.Core_id = dynVal;
          break;
        }


      case 'Index':
        {
          this.Index = dynVal;
          break;
        }


      case 'HaveLogoAProperty':
        {
          this.HaveLogoAProperty = dynVal;
          break;
        }


      case 'APropertyLogo':
        {
          this.APropertyLogo = dynVal;
          break;
        }


      case 'AProperty':
        {
          this.AProperty = dynVal;
          break;
        }


      case 'HaveLogoAValue':
        {
          this.HaveLogoAValue = dynVal;
          break;
        }


      case 'LogoAValue':
        {
          this.LogoAValue = dynVal;
          break;
        }


      case 'AValueId':
        {
          this.AValueId = dynVal;
          break;
        }


      case 'AValueString':
        {
          this.AValueString = dynVal;
          break;
        }


      case 'AValueInt':
        {
          this.AValueInt = dynVal;
          break;
        }


      case 'AValueDouble':
        {
          this.AValueDouble = dynVal;
          break;
        }


      case 'AValueDateTime':
        {
          this.AValueDateTime = dynVal;
          break;
        }


      case 'AValueBool':
        {
          this.AValueBool = dynVal;
          break;
        }


      case 'AValueTypeRefrence':
        {
          this.AValueTypeRefrence = dynVal;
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


      case 'Core_id':
        {
          return this.Core_id;
        }


      case 'Index':
        {
          return this.Index;
        }


      case 'HaveLogoAProperty':
        {
          return this.HaveLogoAProperty;
        }


      case 'APropertyLogo':
        {
          return this.APropertyLogo;
        }


      case 'AProperty':
        {
          return this.AProperty;
        }


      case 'HaveLogoAValue':
        {
          return this.HaveLogoAValue;
        }


      case 'LogoAValue':
        {
          return this.LogoAValue;
        }


      case 'AValueId':
        {
          return this.AValueId;
        }


      case 'AValueString':
        {
          return this.AValueString;
        }


      case 'AValueInt':
        {
          return this.AValueInt;
        }


      case 'AValueDouble':
        {
          return this.AValueDouble;
        }


      case 'AValueDateTime':
        {
          return this.AValueDateTime;
        }


      case 'AValueBool':
        {
          return this.AValueBool;
        }


      case 'AValueTypeRefrence':
        {
          return this.AValueTypeRefrence;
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


            case 'Core_id':
              {
                return 'Core_id';
              }


            case 'Index':
              {
                return '';
              }


            case 'HaveLogoAProperty':
              {
                return 'HaveLogoAProperty';
              }


            case 'APropertyLogo':
              {
                return 'APropertyLogo';
              }


            case 'AProperty':
              {
                return 'AProperty';
              }


            case 'HaveLogoAValue':
              {
                return 'HaveLogoAValue';
              }


            case 'LogoAValue':
              {
                return 'LogoAValue';
              }


            case 'AValueId':
              {
                return 'AValueID';
              }


            case 'AValueString':
              {
                return 'AValueString';
              }


            case 'AValueInt':
              {
                return 'AValueInt';
              }


            case 'AValueDouble':
              {
                return 'AValueDouble';
              }


            case 'AValueDateTime':
              {
                return 'AValueDateTime';
              }


            case 'AValueBool':
              {
                return 'AValueBool';
              }


            case 'AValueTypeRefrence':
              {
                return 'AValueTypeRefrence';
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


            case 'Core_id':
              {
                return 'Core_id';
              }


            case 'Index':
              {
                return '';
              }


            case 'HaveLogoAProperty':
              {
                return 'HaveLogoAProperty';
              }


            case 'APropertyLogo':
              {
                return 'APropertyLogo';
              }


            case 'AProperty':
              {
                return 'AProperty';
              }


            case 'HaveLogoAValue':
              {
                return 'HaveLogoAValue';
              }


            case 'LogoAValue':
              {
                return 'LogoAValue';
              }


            case 'AValueId':
              {
                return 'AValueID';
              }


            case 'AValueString':
              {
                return 'AValueString';
              }


            case 'AValueInt':
              {
                return 'AValueInt';
              }


            case 'AValueDouble':
              {
                return 'AValueDouble';
              }


            case 'AValueDateTime':
              {
                return 'AValueDateTime';
              }


            case 'AValueBool':
              {
                return 'AValueBool';
              }


            case 'AValueTypeRefrence':
              {
                return 'AValueTypeRefrence';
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


            case 'Core_id':
              {
                return 'Core_id';
              }


            case 'Index':
              {
                return '';
              }


            case 'HaveLogoAProperty':
              {
                return 'HaveLogoAProperty';
              }


            case 'APropertyLogo':
              {
                return 'APropertyLogo';
              }


            case 'AProperty':
              {
                return 'AProperty';
              }


            case 'HaveLogoAValue':
              {
                return 'HaveLogoAValue';
              }


            case 'LogoAValue':
              {
                return 'LogoAValue';
              }


            case 'AValueId':
              {
                return 'AValueID';
              }


            case 'AValueString':
              {
                return 'AValueString';
              }


            case 'AValueInt':
              {
                return 'AValueInt';
              }


            case 'AValueDouble':
              {
                return 'AValueDouble';
              }


            case 'AValueDateTime':
              {
                return 'AValueDateTime';
              }


            case 'AValueBool':
              {
                return 'AValueBool';
              }


            case 'AValueTypeRefrence':
              {
                return 'AValueTypeRefrence';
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
      'Core_id',
      'Index',
      'HaveLogoAProperty',
      'APropertyLogo',
      'AProperty',
      'HaveLogoAValue',
      'LogoAValue',
      'AValueId',
      'AValueString',
      'AValueInt',
      'AValueDouble',
      'AValueDateTime',
      'AValueBool',
      'AValueTypeRefrence',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(CoreDetailesModel instance) {
    return [
      instance.id ?? '',
      instance.Core_id ?? '',
      instance.Index ?? 0,
      instance.HaveLogoAProperty ?? false,
      instance.APropertyLogo ?? null,
      instance.AProperty ?? '',
      instance.HaveLogoAValue ?? '',
      instance.LogoAValue ?? null,
      instance.AValueId ?? '',
      instance.AValueString ?? '',
      instance.AValueInt ?? 0,
      instance.AValueDouble ?? 0.0,
      instance.AValueDateTime != null ? instance.AValueDateTime!.toIso8601String() : '',
      instance.AValueBool ?? false,
      instance.AValueTypeRefrence ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(CoreDetailesModel   instance) {
    return  <String, dynamic>{

      'Core_id':  instance.Core_id ?? '',
      'Index':  instance.Index ?? 0,
      'HaveLogoAProperty':  instance.HaveLogoAProperty ?? false,
      'APropertyLogo':  instance.APropertyLogo ?? null,
      'AProperty':  instance.AProperty ?? '',
      'HaveLogoAValue':  instance.HaveLogoAValue ?? '',
      'LogoAValue':  instance.LogoAValue ?? null,
      'AValueId':  instance.AValueId ?? '',
      'AValueString':  instance.AValueString ?? '',
      'AValueInt':  instance.AValueInt ?? 0,
      'AValueDouble':  instance.AValueDouble ?? 0.0,
      'AValueDateTime': instance.AValueDateTime != null ? instance.AValueDateTime!.toIso8601String() : '',
      'AValueBool':  instance.AValueBool ?? false,
      'AValueTypeRefrence':  instance.AValueTypeRefrence ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(CoreDetailesModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Core_id':  instance.Core_id ?? '',
      'Index':  instance.Index ?? 0,
      'HaveLogoAProperty':  instance.HaveLogoAProperty ?? false,
      'APropertyLogo':  instance.APropertyLogo ?? null,
      'AProperty':  instance.AProperty ?? '',
      'HaveLogoAValue':  instance.HaveLogoAValue ?? '',
      'LogoAValue':  instance.LogoAValue ?? null,
      'AValueId':  instance.AValueId ?? '',
      'AValueString':  instance.AValueString ?? '',
      'AValueInt':  instance.AValueInt ?? 0,
      'AValueDouble':  instance.AValueDouble ?? 0.0,
      'AValueDateTime': instance.AValueDateTime != null ? instance.AValueDateTime!.toIso8601String() : '',
      'AValueBool':  instance.AValueBool ?? false,
      'AValueTypeRefrence':  instance.AValueTypeRefrence ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(CoreDetailesModel   instance) {
    return  <String, dynamic>{

      'Core_id':  instance.Core_id ?? '',
      'Index':  instance.Index ?? 0,
      'HaveLogoAProperty':  instance.HaveLogoAProperty ?? false,
      'APropertyLogo':  instance.APropertyLogo ?? null,
      'AProperty':  instance.AProperty ?? '',
      'HaveLogoAValue':  instance.HaveLogoAValue ?? '',
      'LogoAValue':  instance.LogoAValue ?? null,
      'AValueId':  instance.AValueId ?? '',
      'AValueString':  instance.AValueString ?? '',
      'AValueInt':  instance.AValueInt ?? 0,
      'AValueDouble':  instance.AValueDouble ?? 0.0,
      'AValueDateTime': instance.AValueDateTime != null ? instance.AValueDateTime!.toIso8601String() : '',
      'AValueBool':  instance.AValueBool ?? false,
      'AValueTypeRefrence':  instance.AValueTypeRefrence ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(CoreDetailesModel   instance) {
    return  <String, dynamic>{

      'Core_id':  instance.Core_id ?? '',
      'Index':  instance.Index ?? 0,
      'HaveLogoAProperty':  instance.HaveLogoAProperty ?? false,
      'APropertyLogo':  instance.APropertyLogo ?? null,
      'AProperty':  instance.AProperty ?? '',
      'HaveLogoAValue':  instance.HaveLogoAValue ?? '',
      'LogoAValue':  instance.LogoAValue ?? null,
      'AValueId':  instance.AValueId ?? '',
      'AValueString':  instance.AValueString ?? '',
      'AValueInt':  instance.AValueInt ?? 0,
      'AValueDouble':  instance.AValueDouble ?? 0.0,
      'AValueDateTime': instance.AValueDateTime != null ? instance.AValueDateTime!.toIso8601String() : '',
      'AValueBool':  instance.AValueBool ?? false,
      'AValueTypeRefrence':  instance.AValueTypeRefrence ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  Map<String, dynamic>  toJsonToCompare ()  => _itemtoJsonToCompare(this);
  Map<String, dynamic>  _itemtoJsonToCompare(CoreDetailesModel   instance) {
    return  <String, dynamic>{

      'AProperty':  instance.AProperty ?? '',
      'AValueId':  instance.AValueId ?? '',

      //without id
    };
  }



  CoreDetailesModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Core_id = mapData['Core_id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.HaveLogoAProperty = mapData['HaveLogoAProperty'] ?? false;
    this.APropertyLogo = mapData['APropertyLogo']==''?null: mapData['APropertyLogo'] ;
    this.AProperty = mapData['AProperty'] ?? '';
    this.HaveLogoAValue = mapData['HaveLogoAValue'] ?? '';
    this.LogoAValue = mapData['LogoAValue']==''?null: mapData['LogoAValue'] ;
    this.AValueId = mapData['AValueId'] ?? '';
    this.AValueString = mapData['AValueString'] ?? '';
    this.AValueInt = mapData['AValueInt'] ?? 0;
    this.AValueDouble = double.parse(mapData['AValueDouble']!=null? mapData['AValueDouble'].toString():"0.0");
    this.AValueDateTime = mapData['AValueDateTime'] == null ? null : DateTime.parse(mapData['AValueDateTime']);
    this.AValueBool = mapData['AValueBool'] ?? false;
    this.AValueTypeRefrence = mapData['AValueTypeRefrence'] ?? '';

  }

  CoreDetailesModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Core_id = mapData['Core_id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.HaveLogoAProperty = mapData['HaveLogoAProperty'] ?? false;
    this.APropertyLogo = mapData['APropertyLogo']==''?null: mapData['APropertyLogo'] ;
    this.AProperty = mapData['AProperty'] ?? '';
    this.HaveLogoAValue = mapData['HaveLogoAValue'] ?? '';
    this.LogoAValue = mapData['LogoAValue']==''?null: mapData['LogoAValue'] ;
    this.AValueId = mapData['AValueId'] ?? '';
    this.AValueString = mapData['AValueString'] ?? '';
    this.AValueInt = mapData['AValueInt'] ?? 0;
    this.AValueDouble = double.parse(mapData['AValueDouble']!=null? mapData['AValueDouble'].toString():"0.0");
    this.AValueDateTime = mapData['AValueDateTime'] == null ? null : DateTime.parse(mapData['AValueDateTime']);
    this.AValueBool = mapData['AValueBool'] ?? false;
    this.AValueTypeRefrence = mapData['AValueTypeRefrence'] ?? '';

  }

  CoreDetailesModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Core_id = mapData['Core_id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.HaveLogoAProperty = mapData['HaveLogoAProperty'] ?? false;
    this.APropertyLogo = mapData['APropertyLogo']==''?null: mapData['APropertyLogo'] ;
    this.AProperty = mapData['AProperty'] ?? '';
    this.HaveLogoAValue = mapData['HaveLogoAValue'] ?? '';
    this.LogoAValue = mapData['LogoAValue']==''?null: mapData['LogoAValue'] ;
    this.AValueId = mapData['AValueId'] ?? '';
    this.AValueString = mapData['AValueString'] ?? '';
    this.AValueInt = mapData['AValueInt'] ?? 0;
    this.AValueDouble = double.parse(mapData['AValueDouble']!=null? mapData['AValueDouble'].toString():"0.0");
    this.AValueDateTime = mapData['AValueDateTime'] == null ? null : DateTime.parse(mapData['AValueDateTime']);
    this.AValueBool = mapData['AValueBool'] ?? false;
    this.AValueTypeRefrence = mapData['AValueTypeRefrence'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
