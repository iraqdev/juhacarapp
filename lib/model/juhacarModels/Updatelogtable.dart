import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';



class Updatelogtable implements BaseModel {


  // Instance methods required for the database handler
  @override
  String nameCollection() {
    return 'Updatelogtable';
  }

  // @override
  // List<String> headerToLight() {
  //   return ['id', 'Index', 'table_name', 'last_updated'];
  // }
  @override
  List<String> headerToLight() => [
    'id', 'logTabIndex', 'table_name', 'last_updated',  'table_content'

  ]; // Fields

  @override
  Map<String, dynamic>  toLightJsonID ()  => _itemtoLightJsonID(this);
  Map<String, dynamic>  _itemtoLightJsonID(Updatelogtable   instance) {

    return  <String, dynamic>{

      'id' :  instance.id ?? '',
      'logTabIndex':  instance.Index ?? 0,
      'table_name':  instance.table_name ?? '',
      'last_updated': instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
      'table_content': instance.table_content != null ? jsonEncode(instance.table_content) : null,

      //without id
    };
  }
  // @override
  // Map<String, dynamic> toLightJsonID() {
  //   return <String, dynamic>{
  //     'id': id ?? '',
  //     'logTabIndex': Index ?? 0,
  //     'table_name': table_name ?? '',
  //     'last_updated': instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
  //     'last_updated': last_updated?.toIso8601String() ?? DateTime.now().toIso8601String(),
  //   };
  // }
  // @override
  // Map<String, dynamic> toLightJsonID() {
  //   return <String, dynamic>{
  //     'Index': Index ?? 0,
  //     'table_name': table_name ?? '',
  //     'last_updated': last_updated?.toIso8601String() ?? DateTime.now().toIso8601String(),
  //   };
  // }
  @override
  Map<String, dynamic>  toLightJson ()  => _itemtoLightJson(this);
  Map<String, dynamic>  _itemtoLightJson(Updatelogtable   instance) {
    return  <String, dynamic>{
      'logTabIndex':  instance.Index ?? 0,
      'table_name':  instance.table_name ?? '',
      'last_updated': instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
      'table_content': instance.table_content != null ? jsonEncode(instance.table_content) : null,

      //without id
    };
  }
  // @override
  // Map<String, dynamic> toLightJson() {
  //   return <String, dynamic>{
  //     'logTabIndex': Index ?? 0,
  //     'table_name': table_name ?? '',
  //     'last_updated': last_updated?.toIso8601String() ?? DateTime.now().toIso8601String(),
  //   };
  // }

  @override
  Updatelogtable fromMapLight(Map<String, dynamic> map) {
    return Updatelogtable.fromMapLight(map);
  }

  @override
  Updatelogtable fromMapIDLight(String id, Map<String, dynamic> map) {
    return Updatelogtable.fromMapIDLight(id, map);
  }


  Updatelogtable(
      [
        this.id,
        this.Index,
        this.table_name,
        this.last_updated,
        this.table_content,
      ]);

  String? id;
  int? Index;
  String? table_name;
  DateTime? last_updated;
  Map<String, dynamic>? table_content;
  File? photoF;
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
    return 'Updatelogtable';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  table_nameFN () {
    return  'table_name' ;
  }
  static String  last_updatedFN () {
    return  'last_updated' ;
  }
  static String  table_contentFN () {
    return  'table_content' ;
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


      case 'table_name':
        {
          this.table_name = dynVal;
          break;
        }


      case 'last_updated':
        {
          this.last_updated = dynVal;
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


      case 'table_name':
        {
          return this.table_name;
        }


      case 'last_updated':
        {
          return this.last_updated;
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


            case 'table_name':
              {
                return '';
              }


            case 'last_updated':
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
                return '';
              }


            case 'Index':
              {
                return '';
              }


            case 'table_name':
              {
                return '';
              }


            case 'last_updated':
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
                return '';
              }


            case 'Index':
              {
                return '';
              }


            case 'table_name':
              {
                return '';
              }


            case 'last_updated':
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
      'table_name',
      'last_updated',
      'table_content'

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'table_name': '',
      'last_updated': DateTime.now().toIso8601String(),
      'table_content':{}

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(Updatelogtable instance) {

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.table_name ?? '',
      instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
      instance.table_content != null ? instance.table_content:{}


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(Updatelogtable   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'table_name':  instance.table_name ?? '',
      'last_updated': instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
      'table_content': instance.table_content != null ? instance.table_content:{}
      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(Updatelogtable   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'table_name':  instance.table_name ?? '',
      'last_updated': instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
      'table_content': instance.table_content != null ? instance.table_content:{}
      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(Updatelogtable   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'table_name':  instance.table_name ?? '',
      'last_updated': instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
      'table_content': instance.table_content != null ? instance.table_content:{}
      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(Updatelogtable   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'table_name':  instance.table_name ?? '',
      'last_updated': instance.last_updated != null ? instance.last_updated!.toIso8601String() : '',
      'table_content': instance.table_content != null ? instance.table_content:{},

      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  Updatelogtable.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['logTabIndex']!=null? mapData['logTabIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.table_name = mapData['table_name'] ?? '';
    this.last_updated = mapData['last_updated'] == null ? null : DateTime.parse(mapData['last_updated']);
    this.table_content = (mapData['table_content'] != null && mapData['table_content'] !='')
        ? jsonDecode(mapData['table_content'])
        : {};
  }

  Updatelogtable.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['logTabIndex']!=null? mapData['logTabIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.table_name = mapData['table_name'] ?? '';
    this.last_updated = mapData['last_updated'] == null ? null : DateTime.parse(mapData['last_updated']);
    this.table_content = (mapData['table_content'] != null && mapData['table_content'] !='')
        ? jsonDecode(mapData['table_content'])
        : {};
  }




  Updatelogtable.fromMapLight(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['logTabIndex']!=null? mapData['logTabIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.table_name = mapData['table_name'] ?? '';
    this.last_updated = mapData['last_updated'] == null ? null : DateTime.parse(mapData['last_updated']);
    this.table_content = (mapData['table_content'] != null && mapData['table_content'] !='')
        ? jsonDecode(mapData['table_content'])
        : {};

  }

  Updatelogtable.fromMapIDLight(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['logTabIndex']!=null? mapData['logTabIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.table_name = mapData['table_name'] ?? '';
    this.last_updated = mapData['last_updated'] == null ? null : DateTime.parse(mapData['last_updated']);
    this.table_content = (mapData['table_content'] != null && mapData['table_content'] !='')
        ? jsonDecode(mapData['table_content'])
        : {};
  }



}
