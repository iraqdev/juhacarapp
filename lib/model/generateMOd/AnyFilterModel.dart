import 'dart:typed_data';

class AnyFilterModel {

  AnyFilterModel(
      [
        this.idaVAlaue,
        this.Index,
        this.ValueTitle,
        this.idProperty,
        this.TitleProperty,
        this.OtherValue,
        this.FilterVal,
        this.ImageInfo,
        this.isSelect
      ]);

  String? idaVAlaue;
  int? Index;
  String? ValueTitle;
  String? idProperty;
  String? TitleProperty;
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

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'idaVAlaue': '',
      'Index': 0,
      'ValueTitle': '',
      'idProperty':'',
      'TitleProperty':'',

      'OtherValue':'',
      'FilterVal': '',
      'ImageInfo':null,
      'isSelect':false

    };
  }
  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }
  static String staticNameCollection() {
    return 'AnyFilterModel';
  }

  static String  idaVAlaueFN () {
    return  'idaVAlaue' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  ValueTitleFN () {
    return  'ValueTitle' ;
  }
  static String idPropertyFN(){
    return 'idProperty';
  }
  static String  FilterValFN () {
    return  'FilterVal' ;
  }
  static String  ImageInfoFN () {
    return  'ImageInfo' ;
  }







  static List<String> ListWhoFromLocal() {
    return [


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(AnyFilterModel instance) {
    return [
      instance.idaVAlaue ?? '',
      instance.Index ?? 0,
      instance.ValueTitle ?? '',
      instance.idProperty??'',
      instance.OtherValue ?? '',
      instance.FilterVal ?? '',
      instance.ImageInfo ?? null,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(AnyFilterModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ValueTitle':  instance.ValueTitle ?? '',
      'idProperty':instance.idProperty??'',
      'OtherValue':  instance.OtherValue ?? '',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,

      //without idaVAlaue
    };
  }

  Map<String, dynamic>  toJsonidaVAlaue ()  => _itemtoJsonidaVAlaue(this);
  Map<String, dynamic>  _itemtoJsonidaVAlaue(AnyFilterModel   instance) {
    return  <String, dynamic>{
      'idaVAlaue':  instance.idaVAlaue ?? '',
      'Index':  instance.Index ?? 0,
      'ValueTitle':  instance.ValueTitle ?? '',
      'idProperty':instance.idProperty??'',
      'OtherValue':  instance.OtherValue ?? '',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(AnyFilterModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ValueTitle':  instance.ValueTitle ?? '',
      'idProperty':instance.idProperty??'',
      'OtherValue':  instance.OtherValue ?? '',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,

      //without upload_fields and idaVAlaue
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(AnyFilterModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ValueTitle':  instance.ValueTitle ?? '',
      'idProperty':instance.idProperty??'',
      'OtherValue':  instance.OtherValue ?? '',
      'FilterVal':  instance.FilterVal ?? '',
      'ImageInfo':  instance.ImageInfo ?? null,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  AnyFilterModel.fromMap(Map<String, dynamic> mapData) {
    this.idaVAlaue = mapData['idaVAlaue'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.ValueTitle = mapData['ValueTitle'] ?? '';
    this.idProperty = mapData['idProperty'] ?? '';
    this.OtherValue = mapData['OtherValue'] ?? '';
    this.FilterVal = mapData['FilterVal'] ?? '';
    this.ImageInfo = mapData['ImageInfo']==''?null: mapData['ImageInfo'] ;

  }

  AnyFilterModel.fromMapidaVAlaue(String? didaVAlaue, Map<String, dynamic> mapData) {
    this.idaVAlaue = didaVAlaue;
    this.Index = mapData['Index'] ?? 0;
    this.ValueTitle = mapData['ValueTitle'] ?? '';
    this.idProperty = mapData['idProperty'] ?? '';
    this.OtherValue = mapData['OtherValue'] ?? '';
    this.FilterVal = mapData['FilterVal'] ?? '';
    this.ImageInfo = mapData['ImageInfo']==''?null: mapData['ImageInfo'] ;

  }

  AnyFilterModel.fromMapFromUpload(String? didaVAlaue, Map<String, dynamic> mapData) {

    this.idaVAlaue = didaVAlaue;
    this.Index = mapData['Index'] ?? 0;
    this.ValueTitle = mapData['ValueTitle'] ?? '';
    this.idProperty = mapData['idProperty'] ?? '';
    this.OtherValue = mapData['OtherValue'] ?? '';
    this.FilterVal = mapData['FilterVal'] ?? '';
    this.ImageInfo = mapData['ImageInfo']==''?null: mapData['ImageInfo'] ;

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
