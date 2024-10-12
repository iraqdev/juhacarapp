
import 'dart:typed_data';


class  MainTableModel {
  MainTableModel ([
    this.id,
    this.NameClass,
  ]);



  String? id;  //
  String? NameClass;  //

  String? FieldInClass;  //
  String? PathOfClass;  //



  Uint8List? datatoUpload;
  bool? isBusyForDelete= false;

  String?  AllFieldWantSearch () {

    return  this.id.toString();
  }




  static String  staticNameCollection () {

    return  'MainTableModel' ;
  }



  static String  idFN () {

    return  'id' ;
  }

  static String  NameClassFN () {

    return  'NameClass' ;
  }

  void setDynVal(String field, dynamic dynVal) {
    switch (field) {




      case  'id' :
        {
          this.id = dynVal;
          break;
        }


      case  'NameClass' :
        {
          this.NameClass = dynVal;
          break;
        }



    }
  }

  dynamic getDynVal(String field) {
    switch (field) {

      case  'id' :
        {
          return  this.id ;
        }

      case  'NameClass' :
        {
          return  this.NameClass ;
        }



    }
  }

  static Map<String, dynamic>  staticToJsonID () {
    return  <String, dynamic>{
      'id'  : '',
      'NameClass'  : '',
      'FieldInClass':'',  //
      'PathOfClass':''
    };
  }

  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(MainTableModel   instance) {
    return  <String, dynamic>{

      'NameClass'  : instance.NameClass ?? '',
      'FieldInClass':instance.FieldInClass ??'',  //
      'PathOfClass':instance.PathOfClass ??''
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(MainTableModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'NameClass'  : instance.NameClass ?? '',
      'FieldInClass':instance.FieldInClass ??'',  //
      'PathOfClass':instance.PathOfClass ??''
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(MainTableModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'NameClass'  : instance.NameClass ?? '',
      'FieldInClass':instance.FieldInClass ??'',  //
      'PathOfClass':instance.PathOfClass ??''
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(MainTableModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'NameClass'  : instance.NameClass ?? '',
      'FieldInClass':instance.FieldInClass ??'',  //
      'PathOfClass':instance.PathOfClass ??''
    };
  }

  MainTableModel.fromMap(  Map<String, dynamic> mapData) {

    this.id  = mapData['id'] ?? '';
    this.NameClass  = mapData['NameClass'] ?? '';
    this.FieldInClass  = mapData['FieldInClass'] ?? '';
    this.PathOfClass  = mapData['PathOfClass'] ?? '';

  }

  MainTableModel.fromMapID(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.NameClass  = mapData['NameClass'] ?? '';
    this.FieldInClass  = mapData['FieldInClass'] ?? '';
    this.PathOfClass  = mapData['PathOfClass'] ?? '';

  }

  MainTableModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.NameClass  = mapData['NameClass'] ?? '';
    this.FieldInClass  = mapData['FieldInClass'] ?? '';
    this.PathOfClass  = mapData['PathOfClass'] ?? '';

  }

}