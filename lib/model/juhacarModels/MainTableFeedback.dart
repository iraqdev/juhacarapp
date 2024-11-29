import 'dart:io';
import 'dart:typed_data';

import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';


class MainTableFeedback {

  MainTableFeedback(
      [
        this.id,
        this.Index,
        this.ID_Core_Feeded,
        this.TotalFeedbackCount,
        this.hasProcessed,

      ]);

  String? id;
  int? Index;
  String? ID_Core_Feeded;
  int? TotalFeedbackCount;
  int? hasProcessed;


  CoreMainModel? coreMainModel;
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
    return 'MainTableFeedback';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  ID_Core_FeededFN () {
    return  'ID_Core_Feeded' ;
  }
  static String  TotalFeedbackCountFN () {
    return  'TotalFeedbackCount' ;
  }
  static String  hasProcessedFN () {
    return  'hasProcessed' ;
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


      case 'ID_Core_Feeded':
        {
          this.ID_Core_Feeded = dynVal;
          break;
        }


      case 'TotalFeedbackCount':
        {
          this.TotalFeedbackCount = dynVal;
          break;
        }


      case 'hasProcessed':
        {
          this.hasProcessed = dynVal;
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


      case 'ID_Core_Feeded':
        {
          return this.ID_Core_Feeded;
        }


      case 'TotalFeedbackCount':
        {
          return this.TotalFeedbackCount;
        }


      case 'hasProcessed':
        {
          return this.hasProcessed;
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


            case 'ID_Core_Feeded':
              {
                return '';
              }


            case 'TotalFeedbackCount':
              {
                return '';
              }


            case 'hasProcessed':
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


            case 'ID_Core_Feeded':
              {
                return '';
              }


            case 'TotalFeedbackCount':
              {
                return '';
              }


            case 'hasProcessed':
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


            case 'ID_Core_Feeded':
              {
                return '';
              }


            case 'TotalFeedbackCount':
              {
                return '';
              }


            case 'hasProcessed':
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
      'ID_Core_Feeded',
      'TotalFeedbackCount',
      'hasProcessed',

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
      'ID_Core_Feeded': '',
      'TotalFeedbackCount': 0,
      'hasProcessed': 0,

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(MainTableFeedback instance) {

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.ID_Core_Feeded ?? '',
      instance.TotalFeedbackCount ?? 0,
      instance.hasProcessed ?? 0,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(MainTableFeedback   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',
      'TotalFeedbackCount':  instance.TotalFeedbackCount ?? 0,
      'hasProcessed':  instance.hasProcessed ?? 0,

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(MainTableFeedback   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',
      'TotalFeedbackCount':  instance.TotalFeedbackCount ?? 0,
      'hasProcessed':  instance.hasProcessed ?? 0,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(MainTableFeedback   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',
      'TotalFeedbackCount':  instance.TotalFeedbackCount ?? 0,
      'hasProcessed':  instance.hasProcessed ?? 0,

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(MainTableFeedback   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',
      'TotalFeedbackCount':  instance.TotalFeedbackCount ?? 0,
      'hasProcessed':  instance.hasProcessed ?? 0,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  MainTableFeedback.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    this.ID_Core_Feeded = mapData['ID_Core_Feeded'] ?? '';
    this.TotalFeedbackCount = int.parse(mapData['TotalFeedbackCount']!=null? mapData['TotalFeedbackCount'].toString(): "0") ;
    this.hasProcessed = mapData['hasProcessed'] ?? 0;

  }

  MainTableFeedback.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    this.ID_Core_Feeded = mapData['ID_Core_Feeded'] ?? '';
    this.TotalFeedbackCount = int.parse(mapData['TotalFeedbackCount']!=null? mapData['TotalFeedbackCount'].toString(): "0") ;
    this.hasProcessed = mapData['hasProcessed'] ?? 0;

  }

  MainTableFeedback.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    this.ID_Core_Feeded = mapData['ID_Core_Feeded'] ?? '';
    this.TotalFeedbackCount = int.parse(mapData['TotalFeedbackCount']!=null? mapData['TotalFeedbackCount'].toString(): "0") ;
    this.hasProcessed = mapData['hasProcessed'] ?? 0;

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
