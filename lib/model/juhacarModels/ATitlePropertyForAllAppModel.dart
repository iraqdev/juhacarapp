import 'dart:typed_data';

class ATitlePropertyForAllAppModel {

  ATitlePropertyForAllAppModel(
      [
        this.id,
        this.Index,
        this.ATitleProperty,
        this.ATitlePropertyLogo,
        this.ATitlePropertyDeclareName,
        this.ATitlePropertyValEn,
        this.ATitlePropertyValAr,
        this.ATitlePropertyValKr,
        this.ATitlePropertyTypeValue,
        this.ATitlePropertyTypeInput,
        this.ATitlePropertyTypeFillter,
        this.ATitlePropertyTypeSource,
        this.ATitlePropertyHaveImage,
        this.ATValueHaveImage,
        this.ATitlePropertyChildren,
        this.ATitlePropertyParent,
        this.ATypePropertyId,

      ]);

  String? id;
  int? Index;
  String? ATitleProperty;
  Map<dynamic, dynamic>? ATitlePropertyLogo;
  String? ATitlePropertyDeclareName;
  String? ATitlePropertyValEn;
  String? ATitlePropertyValAr;
  String? ATitlePropertyValKr;
  String? ATitlePropertyTypeValue;
  String? ATitlePropertyTypeInput;
  String? ATitlePropertyTypeFillter;
  String? ATitlePropertyTypeSource;
  int? ATitlePropertyHaveImage;
  int? ATValueHaveImage;
  List<Map<String, dynamic>>? ATitlePropertyChildren;
  List<Map<String, dynamic>>? ATitlePropertyParent;
  String? ATypePropertyId;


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
    return 'ATitlePropertyForAllAppModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  ATitlePropertyFN () {
    return  'ATitleProperty' ;
  }
  static String  ATitlePropertyLogoFN () {
    return  'ATitlePropertyLogo' ;
  }
  static String  ATitlePropertyDeclareNameFN () {
    return  'ATitlePropertyDeclareName' ;
  }
  static String  ATitlePropertyValEnFN () {
    return  'ATitlePropertyValEn' ;
  }
  static String  ATitlePropertyValArFN () {
    return  'ATitlePropertyValAr' ;
  }
  static String  ATitlePropertyValKrFN () {
    return  'ATitlePropertyValKr' ;
  }
  static String  ATitlePropertyTypeValueFN () {
    return  'ATitlePropertyTypeValue' ;
  }
  static String  ATitlePropertyTypeInputFN () {
    return  'ATitlePropertyTypeInput' ;
  }
  static String  ATitlePropertyTypeFillterFN () {
    return  'ATitlePropertyTypeFillter' ;
  }
  static String  ATitlePropertyTypeSourceFN () {
    return  'ATitlePropertyTypeSource' ;
  }
  static String  ATitlePropertyHaveImageFN () {
    return  'ATitlePropertyHaveImage' ;
  }
  static String  ATValueHaveImageFN () {
    return  'ATValueHaveImage' ;
  }
  static String  ATitlePropertyChildrenFN () {
    return  'ATitlePropertyChildren' ;
  }
  static String  ATitlePropertyParentFN () {
    return  'ATitlePropertyParent' ;
  }
  static String  ATypePropertyIdFN () {
    return  'ATypePropertyId' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'ATitleProperty': '',
      'ATitlePropertyLogo':null,
      'ATitlePropertyDeclareName': '',
      'ATitlePropertyValEn': '',
      'ATitlePropertyValAr': '',
      'ATitlePropertyValKr': '',
      'ATitlePropertyTypeValue': '',
      'ATitlePropertyTypeInput': '',
      'ATitlePropertyTypeFillter': '',
      'ATitlePropertyTypeSource': '',
      'ATitlePropertyHaveImage': 0,
      'ATValueHaveImage': 0,
      'ATitlePropertyChildren':[],
      'ATitlePropertyParent':[],
      'ATypePropertyId': '',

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


      case 'ATitleProperty':
        {
          this.ATitleProperty = dynVal;
          break;
        }


      case 'ATitlePropertyLogo':
        {
          this.ATitlePropertyLogo = dynVal;
          break;
        }


      case 'ATitlePropertyDeclareName':
        {
          this.ATitlePropertyDeclareName = dynVal;
          break;
        }


      case 'ATitlePropertyValEn':
        {
          this.ATitlePropertyValEn = dynVal;
          break;
        }


      case 'ATitlePropertyValAr':
        {
          this.ATitlePropertyValAr = dynVal;
          break;
        }


      case 'ATitlePropertyValKr':
        {
          this.ATitlePropertyValKr = dynVal;
          break;
        }


      case 'ATitlePropertyTypeValue':
        {
          this.ATitlePropertyTypeValue = dynVal;
          break;
        }


      case 'ATitlePropertyTypeInput':
        {
          this.ATitlePropertyTypeInput = dynVal;
          break;
        }


      case 'ATitlePropertyTypeFillter':
        {
          this.ATitlePropertyTypeFillter = dynVal;
          break;
        }


      case 'ATitlePropertyTypeSource':
        {
          this.ATitlePropertyTypeSource = dynVal;
          break;
        }


      case 'ATitlePropertyHaveImage':
        {
          this.ATitlePropertyHaveImage = dynVal;
          break;
        }


      case 'ATValueHaveImage':
        {
          this.ATValueHaveImage = dynVal;
          break;
        }


      case 'ATitlePropertyChildren':
        {
          this.ATitlePropertyChildren = dynVal;
          break;
        }


      case 'ATitlePropertyParent':
        {
          this.ATitlePropertyParent = dynVal;
          break;
        }


      case 'ATypePropertyId':
        {
          this.ATypePropertyId = dynVal;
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


      case 'ATitleProperty':
        {
          return this.ATitleProperty;
        }


      case 'ATitlePropertyLogo':
        {
          return this.ATitlePropertyLogo;
        }


      case 'ATitlePropertyDeclareName':
        {
          return this.ATitlePropertyDeclareName;
        }


      case 'ATitlePropertyValEn':
        {
          return this.ATitlePropertyValEn;
        }


      case 'ATitlePropertyValAr':
        {
          return this.ATitlePropertyValAr;
        }


      case 'ATitlePropertyValKr':
        {
          return this.ATitlePropertyValKr;
        }


      case 'ATitlePropertyTypeValue':
        {
          return this.ATitlePropertyTypeValue;
        }


      case 'ATitlePropertyTypeInput':
        {
          return this.ATitlePropertyTypeInput;
        }


      case 'ATitlePropertyTypeFillter':
        {
          return this.ATitlePropertyTypeFillter;
        }


      case 'ATitlePropertyTypeSource':
        {
          return this.ATitlePropertyTypeSource;
        }


      case 'ATitlePropertyHaveImage':
        {
          return this.ATitlePropertyHaveImage;
        }


      case 'ATValueHaveImage':
        {
          return this.ATValueHaveImage;
        }


      case 'ATitlePropertyChildren':
        {
          return this.ATitlePropertyChildren;
        }


      case 'ATitlePropertyParent':
        {
          return this.ATitlePropertyParent;
        }


      case 'ATypePropertyId':
        {
          return this.ATypePropertyId;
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


            case 'ATitleProperty':
              {
                return 'Title property';
              }


            case 'ATitlePropertyLogo':
              {
                return 'Property Logo';
              }


            case 'ATitlePropertyDeclareName':
              {
                return 'DeclareName';
              }


            case 'ATitlePropertyValEn':
              {
                return 'EnVal';
              }


            case 'ATitlePropertyValAr':
              {
                return 'ArVal';
              }


            case 'ATitlePropertyValKr':
              {
                return 'KrVal';
              }


            case 'ATitlePropertyTypeValue':
              {
                return 'TypeValue';
              }


            case 'ATitlePropertyTypeInput':
              {
                return 'TypeInput';
              }


            case 'ATitlePropertyTypeFillter':
              {
                return 'TypeFillter';
              }


            case 'ATitlePropertyTypeSource':
              {
                return 'Type Source';
              }


            case 'ATitlePropertyHaveImage':
              {
                return 'Have Image';
              }


            case 'ATValueHaveImage':
              {
                return 'ATvalue Have Image';
              }


            case 'ATitlePropertyChildren':
              {
                return 'ATitlePropertyChildren';
              }


            case 'ATitlePropertyParent':
              {
                return 'ATitlePropertyParent';
              }


            case 'ATypePropertyId':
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


            case 'ATitleProperty':
              {
                return 'Title property';
              }


            case 'ATitlePropertyLogo':
              {
                return 'Property Logo';
              }


            case 'ATitlePropertyDeclareName':
              {
                return 'DeclareName';
              }


            case 'ATitlePropertyValEn':
              {
                return 'EnVal';
              }


            case 'ATitlePropertyValAr':
              {
                return 'ArVal';
              }


            case 'ATitlePropertyValKr':
              {
                return 'KrVal';
              }


            case 'ATitlePropertyTypeValue':
              {
                return 'TypeValue';
              }


            case 'ATitlePropertyTypeInput':
              {
                return 'TypeInput';
              }


            case 'ATitlePropertyTypeFillter':
              {
                return 'TypeFillter';
              }


            case 'ATitlePropertyTypeSource':
              {
                return 'Type Source';
              }


            case 'ATitlePropertyHaveImage':
              {
                return 'Have Image';
              }


            case 'ATValueHaveImage':
              {
                return 'ATvalue Have Image';
              }


            case 'ATitlePropertyChildren':
              {
                return 'ATitlePropertyChildren';
              }


            case 'ATitlePropertyParent':
              {
                return 'ATitlePropertyParent';
              }


            case 'ATypePropertyId':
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


            case 'ATitleProperty':
              {
                return 'Title property';
              }


            case 'ATitlePropertyLogo':
              {
                return 'Property Logo';
              }


            case 'ATitlePropertyDeclareName':
              {
                return 'DeclareName';
              }


            case 'ATitlePropertyValEn':
              {
                return 'EnVal';
              }


            case 'ATitlePropertyValAr':
              {
                return 'ArVal';
              }


            case 'ATitlePropertyValKr':
              {
                return 'KrVal';
              }


            case 'ATitlePropertyTypeValue':
              {
                return 'TypeValue';
              }


            case 'ATitlePropertyTypeInput':
              {
                return 'TypeInput';
              }


            case 'ATitlePropertyTypeFillter':
              {
                return 'TypeFillter';
              }


            case 'ATitlePropertyTypeSource':
              {
                return 'Type Source';
              }


            case 'ATitlePropertyHaveImage':
              {
                return 'Have Image';
              }


            case 'ATValueHaveImage':
              {
                return 'ATvalue Have Image';
              }


            case 'ATitlePropertyChildren':
              {
                return 'ATitlePropertyChildren';
              }


            case 'ATitlePropertyParent':
              {
                return 'ATitlePropertyParent';
              }


            case 'ATypePropertyId':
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
      'ATitleProperty',
      'ATitlePropertyLogo',
      'ATitlePropertyDeclareName',
      'ATitlePropertyValEn',
      'ATitlePropertyValAr',
      'ATitlePropertyValKr',
      'ATitlePropertyTypeValue',
      'ATitlePropertyTypeInput',
      'ATitlePropertyTypeFillter',
      'ATitlePropertyTypeSource',
      'ATitlePropertyHaveImage',
      'ATValueHaveImage',
      'ATitlePropertyChildren',
      'ATitlePropertyParent',
      'ATypePropertyId',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [
      'ATitlePropertyTypeSource',


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(ATitlePropertyForAllAppModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.ATitleProperty ?? '',
      instance.ATitlePropertyLogo ?? null,
      instance.ATitlePropertyDeclareName ?? '',
      instance.ATitlePropertyValEn ?? '',
      instance.ATitlePropertyValAr ?? '',
      instance.ATitlePropertyValKr ?? '',
      instance.ATitlePropertyTypeValue ?? '',
      instance.ATitlePropertyTypeInput ?? '',
      instance.ATitlePropertyTypeFillter ?? '',
      instance.ATitlePropertyTypeSource ?? '',
      instance.ATitlePropertyHaveImage ?? 0,
      instance.ATValueHaveImage ?? 0,
      instance.ATitlePropertyChildren ?? [],
      instance.ATitlePropertyParent ?? [],
      instance.ATypePropertyId ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(ATitlePropertyForAllAppModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ATitleProperty':  instance.ATitleProperty ?? '',
      'ATitlePropertyLogo':  instance.ATitlePropertyLogo ?? null,
      'ATitlePropertyDeclareName':  instance.ATitlePropertyDeclareName ?? '',
      'ATitlePropertyValEn':  instance.ATitlePropertyValEn ?? '',
      'ATitlePropertyValAr':  instance.ATitlePropertyValAr ?? '',
      'ATitlePropertyValKr':  instance.ATitlePropertyValKr ?? '',
      'ATitlePropertyTypeValue':  instance.ATitlePropertyTypeValue ?? '',
      'ATitlePropertyTypeInput':  instance.ATitlePropertyTypeInput ?? '',
      'ATitlePropertyTypeFillter':  instance.ATitlePropertyTypeFillter ?? '',
      'ATitlePropertyTypeSource':  instance.ATitlePropertyTypeSource ?? '',
      'ATitlePropertyHaveImage':  instance.ATitlePropertyHaveImage ?? 0,
      'ATValueHaveImage':  instance.ATValueHaveImage ?? 0,
      'ATitlePropertyChildren':  instance.ATitlePropertyChildren ?? [],
      'ATitlePropertyParent':  instance.ATitlePropertyParent ?? [],
      'ATypePropertyId':  instance.ATypePropertyId ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(ATitlePropertyForAllAppModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'ATitleProperty':  instance.ATitleProperty ?? '',
      'ATitlePropertyLogo':  instance.ATitlePropertyLogo ?? null,
      'ATitlePropertyDeclareName':  instance.ATitlePropertyDeclareName ?? '',
      'ATitlePropertyValEn':  instance.ATitlePropertyValEn ?? '',
      'ATitlePropertyValAr':  instance.ATitlePropertyValAr ?? '',
      'ATitlePropertyValKr':  instance.ATitlePropertyValKr ?? '',
      'ATitlePropertyTypeValue':  instance.ATitlePropertyTypeValue ?? '',
      'ATitlePropertyTypeInput':  instance.ATitlePropertyTypeInput ?? '',
      'ATitlePropertyTypeFillter':  instance.ATitlePropertyTypeFillter ?? '',
      'ATitlePropertyTypeSource':  instance.ATitlePropertyTypeSource ?? '',
      'ATitlePropertyHaveImage':  instance.ATitlePropertyHaveImage ?? 0,
      'ATValueHaveImage':  instance.ATValueHaveImage ?? 0,
      'ATitlePropertyChildren':  instance.ATitlePropertyChildren ?? [],
      'ATitlePropertyParent':  instance.ATitlePropertyParent ?? [],
      'ATypePropertyId':  instance.ATypePropertyId ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(ATitlePropertyForAllAppModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ATitleProperty':  instance.ATitleProperty ?? '',
      'ATitlePropertyDeclareName':  instance.ATitlePropertyDeclareName ?? '',
      'ATitlePropertyValEn':  instance.ATitlePropertyValEn ?? '',
      'ATitlePropertyValAr':  instance.ATitlePropertyValAr ?? '',
      'ATitlePropertyValKr':  instance.ATitlePropertyValKr ?? '',
      'ATitlePropertyTypeValue':  instance.ATitlePropertyTypeValue ?? '',
      'ATitlePropertyTypeInput':  instance.ATitlePropertyTypeInput ?? '',
      'ATitlePropertyTypeFillter':  instance.ATitlePropertyTypeFillter ?? '',
      'ATitlePropertyTypeSource':  instance.ATitlePropertyTypeSource ?? '',
      'ATitlePropertyHaveImage':  instance.ATitlePropertyHaveImage ?? 0,
      'ATValueHaveImage':  instance.ATValueHaveImage ?? 0,
      'ATitlePropertyChildren':  instance.ATitlePropertyChildren ?? [],
      'ATitlePropertyParent':  instance.ATitlePropertyParent ?? [],
      'ATypePropertyId':  instance.ATypePropertyId ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(ATitlePropertyForAllAppModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ATitleProperty':  instance.ATitleProperty ?? '',
      'ATitlePropertyLogo':  instance.ATitlePropertyLogo ?? null,
      'ATitlePropertyDeclareName':  instance.ATitlePropertyDeclareName ?? '',
      'ATitlePropertyValEn':  instance.ATitlePropertyValEn ?? '',
      'ATitlePropertyValAr':  instance.ATitlePropertyValAr ?? '',
      'ATitlePropertyValKr':  instance.ATitlePropertyValKr ?? '',
      'ATitlePropertyTypeValue':  instance.ATitlePropertyTypeValue ?? '',
      'ATitlePropertyTypeInput':  instance.ATitlePropertyTypeInput ?? '',
      'ATitlePropertyTypeFillter':  instance.ATitlePropertyTypeFillter ?? '',
      'ATitlePropertyTypeSource':  instance.ATitlePropertyTypeSource ?? '',
      'ATitlePropertyHaveImage':  instance.ATitlePropertyHaveImage ?? 0,
      'ATValueHaveImage':  instance.ATValueHaveImage ?? 0,
      'ATitlePropertyChildren':  instance.ATitlePropertyChildren ?? [],
      'ATitlePropertyParent':  instance.ATitlePropertyParent ?? [],
      'ATypePropertyId':  instance.ATypePropertyId ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  ATitlePropertyForAllAppModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.ATitleProperty = mapData['ATitleProperty'] ?? '';
    this.ATitlePropertyLogo = mapData['ATitlePropertyLogo']==''?null: mapData['ATitlePropertyLogo'] ;
    this.ATitlePropertyDeclareName = mapData['ATitlePropertyDeclareName'] ?? '';
    this.ATitlePropertyValEn = mapData['ATitlePropertyValEn'] ?? '';
    this.ATitlePropertyValAr = mapData['ATitlePropertyValAr'] ?? '';
    this.ATitlePropertyValKr = mapData['ATitlePropertyValKr'] ?? '';
    this.ATitlePropertyTypeValue = mapData['ATitlePropertyTypeValue'] ?? '';
    this.ATitlePropertyTypeInput = mapData['ATitlePropertyTypeInput'] ?? '';
    this.ATitlePropertyTypeFillter = mapData['ATitlePropertyTypeFillter'] ?? '';
    this.ATitlePropertyTypeSource = mapData['ATitlePropertyTypeSource'] ?? '';
    this.ATitlePropertyHaveImage = mapData['ATitlePropertyHaveImage'] ?? 0;
    this.ATValueHaveImage = mapData['ATValueHaveImage'] ?? 0;
    try{
      this.ATitlePropertyChildren =[];
      if(mapData['ATitlePropertyChildren']!=null){
        List<dynamic> ld = mapData['ATitlePropertyChildren'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.ATitlePropertyChildren =lmd;
      }else{
        this.ATitlePropertyChildren =[];
      }
    }catch(exp){
      this.ATitlePropertyChildren =[];
    }

    try{
      this.ATitlePropertyParent =[];
      if(mapData['ATitlePropertyParent']!=null){
        List<dynamic> ld = mapData['ATitlePropertyParent'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.ATitlePropertyParent =lmd;
      }else{
        this.ATitlePropertyParent =[];
      }
    }catch(exp){
      this.ATitlePropertyParent =[];
    }

    this.ATypePropertyId = mapData['ATypePropertyId'] ?? '';

  }

  ATitlePropertyForAllAppModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.ATitleProperty = mapData['ATitleProperty'] ?? '';
    this.ATitlePropertyLogo = mapData['ATitlePropertyLogo']==''?null: mapData['ATitlePropertyLogo'] ;
    this.ATitlePropertyDeclareName = mapData['ATitlePropertyDeclareName'] ?? '';
    this.ATitlePropertyValEn = mapData['ATitlePropertyValEn'] ?? '';
    this.ATitlePropertyValAr = mapData['ATitlePropertyValAr'] ?? '';
    this.ATitlePropertyValKr = mapData['ATitlePropertyValKr'] ?? '';
    this.ATitlePropertyTypeValue = mapData['ATitlePropertyTypeValue'] ?? '';
    this.ATitlePropertyTypeInput = mapData['ATitlePropertyTypeInput'] ?? '';
    this.ATitlePropertyTypeFillter = mapData['ATitlePropertyTypeFillter'] ?? '';
    this.ATitlePropertyTypeSource = mapData['ATitlePropertyTypeSource'] ?? '';
    this.ATitlePropertyHaveImage = mapData['ATitlePropertyHaveImage'] ?? 0;
    this.ATValueHaveImage = mapData['ATValueHaveImage'] ?? 0;
    try{
      this.ATitlePropertyChildren =[];
      if(mapData['ATitlePropertyChildren']!=null){
        List<dynamic> ld = mapData['ATitlePropertyChildren'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.ATitlePropertyChildren =lmd;
      }else{
        this.ATitlePropertyChildren =[];
      }
    }catch(exp){
      this.ATitlePropertyChildren =[];
    }

    try{
      this.ATitlePropertyParent =[];
      if(mapData['ATitlePropertyParent']!=null){
        List<dynamic> ld = mapData['ATitlePropertyParent'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.ATitlePropertyParent =lmd;
      }else{
        this.ATitlePropertyParent =[];
      }
    }catch(exp){
      this.ATitlePropertyParent =[];
    }

    this.ATypePropertyId = mapData['ATypePropertyId'] ?? '';

  }

  ATitlePropertyForAllAppModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.ATitleProperty = mapData['ATitleProperty'] ?? '';
    this.ATitlePropertyLogo = mapData['ATitlePropertyLogo']==''?null: mapData['ATitlePropertyLogo'] ;
    this.ATitlePropertyDeclareName = mapData['ATitlePropertyDeclareName'] ?? '';
    this.ATitlePropertyValEn = mapData['ATitlePropertyValEn'] ?? '';
    this.ATitlePropertyValAr = mapData['ATitlePropertyValAr'] ?? '';
    this.ATitlePropertyValKr = mapData['ATitlePropertyValKr'] ?? '';
    this.ATitlePropertyTypeValue = mapData['ATitlePropertyTypeValue'] ?? '';
    this.ATitlePropertyTypeInput = mapData['ATitlePropertyTypeInput'] ?? '';
    this.ATitlePropertyTypeFillter = mapData['ATitlePropertyTypeFillter'] ?? '';
    this.ATitlePropertyTypeSource = mapData['ATitlePropertyTypeSource'] ?? '';
    this.ATitlePropertyHaveImage = mapData['ATitlePropertyHaveImage'] ?? 0;
    this.ATValueHaveImage = mapData['ATValueHaveImage'] ?? 0;
    try{
      this.ATitlePropertyChildren =[];
      if(mapData['ATitlePropertyChildren']!=null){
        List<dynamic> ld = mapData['ATitlePropertyChildren'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.ATitlePropertyChildren =lmd;
      }else{
        this.ATitlePropertyChildren =[];
      }
    }catch(exp){
      this.ATitlePropertyChildren =[];
    }

    try{
      this.ATitlePropertyParent =[];
      if(mapData['ATitlePropertyParent']!=null){
        List<dynamic> ld = mapData['ATitlePropertyParent'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.ATitlePropertyParent =lmd;
      }else{
        this.ATitlePropertyParent =[];
      }
    }catch(exp){
      this.ATitlePropertyParent =[];
    }

    this.ATypePropertyId = mapData['ATypePropertyId'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
 