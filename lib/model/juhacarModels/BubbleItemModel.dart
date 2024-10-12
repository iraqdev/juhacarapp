import 'dart:io';
import 'dart:typed_data';

import 'MetaDataModel.dart';

class BubbleItemModel {

  BubbleItemModel(
      [
        this.id,
        this.Index,
        this.durationlimit,
        this.FullMedia,
        this.StatusShow,
        this.DurationsLimited,

      ]);

  String? id;
  int? Index;
  int? durationlimit;
  MetaDataModel? FullMedia;
  int? StatusShow;
  int? DurationsLimited;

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
    return 'BubbleItemModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  durationlimitFN () {
    return  'durationlimit' ;
  }
  static String  FullMediaFN () {
    return  'FullMedia' ;
  }
  static String  StatusShowFN () {
    return  'StatusShow' ;
  }
  static String  DurationsLimitedFN () {
    return  'DurationsLimited' ;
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


      case 'durationlimit':
        {
          this.durationlimit = dynVal;
          break;
        }


      case 'FullMedia':
        {
          this.FullMedia = dynVal;
          break;
        }


      case 'StatusShow':
        {
          this.StatusShow = dynVal;
          break;
        }


      case 'DurationsLimited':
        {
          this.DurationsLimited = dynVal;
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


      case 'durationlimit':
        {
          return this.durationlimit;
        }


      case 'FullMedia':
        {
          return this.FullMedia;
        }


      case 'StatusShow':
        {
          return this.StatusShow;
        }


      case 'DurationsLimited':
        {
          return this.DurationsLimited;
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


            case 'durationlimit':
              {
                return '';
              }


            case 'FullMedia':
              {
                return '';
              }


            case 'StatusShow':
              {
                return '';
              }


            case 'DurationsLimited':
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


            case 'durationlimit':
              {
                return '';
              }


            case 'FullMedia':
              {
                return '';
              }


            case 'StatusShow':
              {
                return '';
              }


            case 'DurationsLimited':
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


            case 'durationlimit':
              {
                return '';
              }


            case 'FullMedia':
              {
                return '';
              }


            case 'StatusShow':
              {
                return '';
              }


            case 'DurationsLimited':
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
      'durationlimit',
      'FullMedia',
      'StatusShow',
      'DurationsLimited',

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
      'durationlimit': 0,
      'FullMedia':null,
      'StatusShow': 0,
      'DurationsLimited': 0,

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(BubbleItemModel instance) {

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.durationlimit ?? 0,
      FullMediatmp,
      instance.StatusShow ?? 0,
      instance.DurationsLimited ?? 0,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(BubbleItemModel   instance) {

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'durationlimit':  instance.durationlimit ?? 0,
      'FullMedia': FullMediatmp,
      'StatusShow':  instance.StatusShow ?? 0,
      'DurationsLimited':  instance.DurationsLimited ?? 0,

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(BubbleItemModel   instance) {

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'durationlimit':  instance.durationlimit ?? 0,
      'FullMedia': FullMediatmp,
      'StatusShow':  instance.StatusShow ?? 0,
      'DurationsLimited':  instance.DurationsLimited ?? 0,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(BubbleItemModel   instance) {

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'durationlimit':  instance.durationlimit ?? 0,
      'FullMedia': FullMediatmp,
      'StatusShow':  instance.StatusShow ?? 0,
      'DurationsLimited':  instance.DurationsLimited ?? 0,

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(BubbleItemModel   instance) {

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'durationlimit':  instance.durationlimit ?? 0,
      'FullMedia': FullMediatmp,
      'StatusShow':  instance.StatusShow ?? 0,
      'DurationsLimited':  instance.DurationsLimited ?? 0,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  BubbleItemModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.durationlimit = mapData['durationlimit'] ?? 0;
    this.FullMedia = (mapData['FullMedia'] != null  && mapData['FullMedia'] !='')?MetaDataModel.fromMap(mapData['FullMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StatusShow = mapData['StatusShow'] ?? 0;
    this.DurationsLimited = mapData['DurationsLimited'] ?? 0;

  }

  BubbleItemModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.durationlimit = mapData['durationlimit'] ?? 0;
    this.FullMedia = (mapData['FullMedia'] != null  && mapData['FullMedia'] !='')?MetaDataModel.fromMap(mapData['FullMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StatusShow = mapData['StatusShow'] ?? 0;
    this.DurationsLimited = mapData['DurationsLimited'] ?? 0;

  }

  BubbleItemModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.durationlimit = mapData['durationlimit'] ?? 0;
    this.FullMedia = (mapData['FullMedia'] != null  && mapData['FullMedia'] !='')?MetaDataModel.fromMap(mapData['FullMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StatusShow = mapData['StatusShow'] ?? 0;
    this.DurationsLimited = mapData['DurationsLimited'] ?? 0;

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
 