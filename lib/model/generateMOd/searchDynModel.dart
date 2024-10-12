class SearchDynModel {
  SearchDynModel([
    this.id,
    this.nameF,
    this.typeF,
    this.haveRange,
    this.opr1,
    this.valueF1,
    this.opr2,
    this.valueF2,
    this.expr,
    this.isElement,
    this.MasterField,
    this.itsHiden = false,  // Add the new field with default value as false
  ]);

  String? id;
  String? nameF;
  String? typeF;
  bool? haveRange;
  String? opr1;
  dynamic valueF1;
  String? opr2;
  dynamic valueF2;
  String? expr;
  bool? isElement;
  String? MasterField;
  bool itsHiden=false;  // Add the new field here

  static String staticNameCollection() {
    return 'SearchDynModel';
  }

  static String idFN() {
    return 'id';
  }

  static String nameFFN() {
    return 'nameF';
  }

  static String typeFFN() {
    return 'typeF';
  }

  static String haveRangeFN() {
    return 'haveRange';
  }

  static String opr1FN() {
    return 'opr1';
  }

  static String valueF1FN() {
    return 'valueF1';
  }

  static String opr2FN() {
    return 'opr2';
  }

  static String valueF2FN() {
    return 'valueF2';
  }

  void setDynVal(String field, dynamic dynVal) {
    switch (field) {
      case 'id':
        this.id = dynVal;
        break;
      case 'nameF':
        this.nameF = dynVal;
        break;
      case 'typeF':
        this.typeF = dynVal;
        break;
      case 'haveRange':
        this.haveRange = dynVal;
        break;
      case 'opr1':
        this.opr1 = dynVal;
        break;
      case 'valueF1':
        this.valueF1 = dynVal;
        break;
      case 'opr2':
        this.opr2 = dynVal;
        break;
      case 'valueF2':
        this.valueF2 = dynVal;
        break;
      case 'expr':
        this.expr = dynVal;
        break;
      case 'itsHiden':  // Handle the new itsHiden field
        this.itsHiden = dynVal;
        break;
    }
  }

  dynamic getDynVal(String field) {
    switch (field) {
      case 'id':
        return this.id;
      case 'nameF':
        return this.nameF;
      case 'typeF':
        return this.typeF;
      case 'haveRange':
        return this.haveRange;
      case 'opr1':
        return this.opr1;
      case 'valueF1':
        return this.valueF1;
      case 'opr2':
        return this.opr2;
      case 'valueF2':
        return this.valueF2;
      case 'expr':
        return this.expr;
      case 'itsHiden':  // Handle the new itsHiden field
        return this.itsHiden;
    }
  }

  String getTransEnAr(String field, String loc) {
    switch (loc) {
      case 'en':
        switch (field) {
          case 'id':
            return '';
          case 'nameF':
            return '#';
          case 'typeF':
            return 'The name of the BankCoding or authority';
          case 'haveRange':
            return 'BankCoding Number';
          case 'opr1':
            return 'opr1';
          case 'valueF1':
            return 'BankCoding Address';
          default:
            return 'non';
        }
      case 'ar':
        switch (field) {
          case 'id':
            return '';
          case 'nameF':
            return '#';
          case 'typeF':
            return 'اسم المصرف ';
          case 'haveRange':
            return 'رقم الترميز';
          case 'opr1':
            return 'محافظة المصرف';
          case 'valueF1':
            return 'عنوان المصرف';
          default:
            return 'non';
        }
      case 'kr':
        switch (field) {
          case 'id':
            return '';
          case 'nameF':
            return '#';
          case 'typeF':
            return 'اسم المصرف ';
          case 'haveRange':
            return 'رقم الترميز';
          case 'opr1':
            return 'محافظة المصرف';
          case 'valueF1':
            return 'عنوان المصرف';
          default:
            return 'non';
        }
      default:
        return 'non';
    }
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'nameF': '',
      'typeF': '',
      'haveRange': false,
      'opr1': '',
      'valueF1': null,
      'opr2': '',
      'valueF2': null,
      'expr': null,
      'isElement': false,
      'MasterField': '',
      'itsHiden': false,  // Add to JSON serialization
    };
  }

  Map<String, dynamic> toJson() => _itemtoJson(this);

  Map<String, dynamic> _itemtoJson(SearchDynModel instance) {
    return <String, dynamic>{
      'id': instance.id ?? '',
      'nameF': instance.nameF ?? '',
      'typeF': instance.typeF ?? '',
      'haveRange': instance.haveRange ?? false,
      'opr1': instance.opr1 ?? '',
      'valueF1': instance.valueF1 ?? null,
      'opr2': instance.opr2 ?? '',
      'valueF2': instance.valueF2 ?? null,
      'expr': instance.expr ?? '',
      'itsHiden': instance.itsHiden,  // Include in JSON serialization
    };
  }

  Map<String, dynamic> toJsonID() => _itemtoJsonID(this);

  Map<String, dynamic> _itemtoJsonID(SearchDynModel instance) {
    return <String, dynamic>{
      'id': instance.id ?? '',
      'nameF': instance.nameF ?? '',
      'typeF': instance.typeF ?? '',
      'haveRange': instance.haveRange ?? false,
      'opr1': instance.opr1 ?? '',
      'valueF1': instance.valueF1 ?? null,
      'opr2': instance.opr2 ?? '',
      'valueF2': instance.valueF2 ?? null,
      'expr': instance.expr ?? '',
      'itsHiden': instance.itsHiden,  // Include in JSON serialization
    };
  }

  Map<String, dynamic> toJsonWithOutImage() => _itemtoJsonWithOutImage(this);

  Map<String, dynamic> _itemtoJsonWithOutImage(SearchDynModel instance) {
    return <String, dynamic>{
      'id': instance.id ?? '',
      'nameF': instance.nameF ?? '',
      'typeF': instance.typeF ?? '',
      'haveRange': instance.haveRange ?? false,
      'opr1': instance.opr1 ?? '',
      'valueF1': instance.valueF1,
      'opr2': instance.opr2 ?? '',
      'valueF2': instance.valueF2,
      'expr': instance.expr ?? '',
      'itsHiden': instance.itsHiden,  // Include in JSON serialization
    };
  }

  SearchDynModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.nameF = mapData['nameF'] ?? '';
    this.typeF = mapData['typeF'] ?? '';
    this.haveRange = mapData['haveRange'] ?? false;
    this.opr1 = mapData['opr1'] ?? '';
    this.valueF1 = mapData['valueF1'] ?? null;
    this.opr2 = mapData['opr2'] ?? '';
    this.valueF2 = mapData['valueF2'] ?? null;
    this.expr = mapData['expr'] ?? '';
    this.itsHiden = mapData['itsHiden'] ?? false;  // Handle itsHiden
  }

  SearchDynModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did ?? '';
    this.nameF = mapData['nameF'] ?? '';
    this.typeF = mapData['typeF'] ?? '';
    this.haveRange = mapData['haveRange'] ?? false;
    this.opr1 = mapData['opr1'] ?? '';
    this.valueF1 = mapData['valueF1'] ?? null;
    this.opr2 = mapData['opr2'] ?? '';
    this.valueF2 = mapData['valueF2'] ?? null;
    this.expr = mapData['expr'] ?? '';
    this.itsHiden = mapData['itsHiden'] ?? false;  // Handle itsHiden
  }
}


/*
{
            nameF.toString():nameF,
            'nameF':nameF,//'requestStatusnameF',
            'typeF':typeF,//'number',
            'haveRange':haveRange,
            'opr1':opr1,
            'valueF1':valueF1,
            'opr2':opr2,
            'valueF2':valueF2,

          }




class  SearchDynModel {
  SearchDynModel ([
    this.id,
    this.nameF,
    this.typeF,
    this.haveRange,
    this.opr1,
    this.valueF1,
    this.opr2,
    this.valueF2,
    this.expr,
    this.isElement,
    this.MasterField

  ]);



  String? id;  //
  String? nameF;  //
  String? typeF;  //
  bool? haveRange;  //
  String? opr1;  //
  dynamic valueF1;  //
  String? opr2;  //
  dynamic valueF2;  //
  String? expr;
  bool? isElement;
  String? MasterField;



 



  static String  staticNameCollection () {

    return  'SearchDynModel' ;
  }



  static String  idFN () {

    return  'id' ;
  }

  static String  nameFFN () {

    return  'nameF' ;
  }

  static String  typeFFN () {

    return  'typeF' ;
  }

  static String  haveRangeFN () {

    return  'haveRange' ;
  }

  static String  opr1FN () {

    return  'opr1' ;
  }

  static String  valueF1FN () {

    return  'valueF1' ;
  }
  static String  opr2FN () {

    return  'opr2' ;
  }

  static String  valueF2FN () {

    return  'valueF2' ;
  }
  void setDynVal(String field, dynamic dynVal) {
    switch (field) {




      case  'id' :
        {
          this.id = dynVal;
          break;
        }


      case  'nameF' :
        {
          this.nameF = dynVal;
          break;
        }


      case  'typeF' :
        {
          this.typeF = dynVal;
          break;
        }


      case  'haveRange' :
        {
          this.haveRange = dynVal;
          break;
        }


      case  'opr1' :
        {
          this.opr1 = dynVal;
          break;
        }


      case  'valueF1' :
        {
          this.valueF1 = dynVal;
          break;
        }


      case  'opr2' :
        {
          this.opr2 = dynVal;
          break;
        }


      case  'valueF2' :
        {
          this.valueF2 = dynVal;
          break;
        }

      case  'expr' :
        {
          this.expr = dynVal;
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

      case  'nameF' :
        {
          return  this.nameF ;
        }

      case  'typeF' :
        {
          return  this.typeF ;
        }

      case  'haveRange' :
        {
          return  this.haveRange ;
        }

      case  'opr1' :
        {
          return  this.opr1 ;
        }

      case  'valueF1' :
        {
          return  this.valueF1 ;
        }

      case  'opr2' :
        {
          return  this.opr1 ;
        }

      case  'valueF2' :
        {
          return  this.valueF1 ;
        }
      case  'expr' :
        {
          return  this.expr ;
        }



    }
  }
  String getTransEnAr(String field,String loc) {

    switch (loc){
      case 'en':{

        switch (field) {

          case  'id' :
            {
              return  '' ;
            }

          case  'nameF' :
            {
              return  '#' ;
            }

          case  'typeF' :
            {
              return  'The name of the BankCoding or authority' ;
            }

          case  'haveRange' :
            {
              return  'BankCoding Number' ;
            }

          case  'opr1' :
            {
              return  'opr1' ;
            }

          case  'valueF1' :
            {
              return  'BankCoding Address' ;
            }



          default: return 'non';
        }

      }
      case 'ar':{
        switch (field) {

          case  'id' :
            {
              return   '' ;
            }

          case  'nameF' :
            {
              return   '#' ;
            }

          case  'typeF' :
            {
              return   'اسم المصرف ' ;
            }

          case  'haveRange' :
            {
              return   'رقم الترميز' ;
            }

          case  'opr1' :
            {
              return   'محافظة المصرف' ;
            }

          case  'valueF1' :
            {
              return   'عنوان المصرف' ;
            }



          default: return 'non';
        }
      }
      case 'kr':{
        switch (field) {

          case  'id' :
            {
              return   '' ;
            }

          case  'nameF' :
            {
              return   '#' ;
            }

          case  'typeF' :
            {
              return   'اسم المصرف ' ;
            }

          case  'haveRange' :
            {
              return   'رقم الترميز' ;
            }

          case  'opr1' :
            {
              return   'محافظة المصرف' ;
            }

          case  'valueF1' :
            {
              return   'عنوان المصرف' ;
            }



          default: return 'non';
        }
      }
      default: return 'non';
    }
  }

  static Map<String, dynamic>  staticToJsonID () {
    return  <String, dynamic>{
      'id'  : '',
      'nameF'  : '',
      'typeF'  : '',
      'haveRange'  : false,
      'opr1'  : '',
      'valueF1'  : null,
      'opr2'  : '',
      'valueF2'  : null,
      'expr':null,
      'isElement'  : false,
      'MasterField':'',

    };
  }
  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(SearchDynModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'nameF'  : instance.nameF ??'',
      'typeF'  : instance.typeF ?? '',
      'haveRange'  : instance.haveRange ?? false,
      'opr1'  : instance.opr1 ?? '',
      'valueF1'  : instance.valueF1 ?? null,
      'opr2'  : instance.opr2 ?? '',
      'valueF2'  : instance.valueF2 ?? null,
      'expr'  : instance.expr??'',
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(SearchDynModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'nameF'  : instance.nameF ??'',
      'typeF'  : instance.typeF ?? '',
      'haveRange'  : instance.haveRange ?? false,
      'opr1'  : instance.opr1 ?? '',
      'valueF1'  : instance.valueF1 ?? null,
      'opr2'  : instance.opr2 ?? '',
      'valueF2'  : instance.valueF2 ?? null,
      'expr'  : instance.expr??'',
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(SearchDynModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'nameF'  : instance.nameF ??'',
      'typeF'  : instance.typeF ?? '',
      'haveRange'  : instance.haveRange ?? false,
      'opr1'  : instance.opr1 ?? '',
      'valueF1'  : instance.valueF1,
      'opr2'  : instance.opr2 ?? '',
      'valueF2'  : instance.valueF2,
      'expr'  : instance.expr??'',
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(SearchDynModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'nameF'  : instance.nameF ??'',
      'typeF'  : instance.typeF ?? '',
      'haveRange'  : instance.haveRange ?? false,
      'opr1'  : instance.opr1 ?? '',
      'valueF1'  : instance.valueF1,
      'opr2'  : instance.opr2 ?? '',
      'valueF2'  : instance.valueF2,
       'expr'  : instance.expr,
    };
  }

  SearchDynModel.fromMap( Map<String, dynamic> mapData) {

    this.id  = mapData['id'] ?? '';
    this.nameF  = mapData['nameF'] ??'';
    this.typeF  = mapData['typeF'] ?? '';
    this.haveRange  = mapData['haveRange'] ?? false;
    this.opr1  = mapData['opr1'] ?? '';
    this.valueF1  = mapData['valueF1'] ?? null;
    this.opr2  = mapData['opr2'] ?? '';
    this.valueF2  = mapData['valueF2'] ?? null;
    this.expr  = mapData['expr'] ?? '';
  }

  SearchDynModel.fromMapID(String? did, Map<String, dynamic> mapData) {

    this.id  = did?? '';
    this.nameF  = mapData['nameF'] ??'';
    this.typeF  = mapData['typeF'] ?? '';
    this.haveRange  = mapData['haveRange'] ?? false;
    this.opr1  = mapData['opr1'] ?? '';
    this.valueF1  = mapData['valueF1'] ?? null;
    this.opr2  = mapData['opr2'] ?? '';
    this.valueF2  = mapData['valueF2'] ?? null;
    this.expr  = mapData['expr'] ?? '';
  }



}*/