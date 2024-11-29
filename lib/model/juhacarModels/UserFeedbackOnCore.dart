import 'dart:io';
import 'dart:typed_data';


class UserFeedbackOnCore {

  UserFeedbackOnCore(
      [
        this.id,
        this.Index,
        this.FeedbackText,
        this.DateFeedback,
        this.ID_Core_Feeded,

      ]);

  String? id;
  int? Index;
  String? FeedbackText;
  DateTime? DateFeedback;
  String? ID_Core_Feeded;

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
    return 'UserFeedbackOnCore';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  FeedbackTextFN () {
    return  'FeedbackText' ;
  }
  static String  DateFeedbackFN () {
    return  'DateFeedback' ;
  }
  static String  ID_Core_FeededFN () {
    return  'ID_Core_Feeded' ;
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


      case 'FeedbackText':
        {
          this.FeedbackText = dynVal;
          break;
        }


      case 'DateFeedback':
        {
          this.DateFeedback = dynVal;
          break;
        }


      case 'ID_Core_Feeded':
        {
          this.ID_Core_Feeded = dynVal;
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


      case 'FeedbackText':
        {
          return this.FeedbackText;
        }


      case 'DateFeedback':
        {
          return this.DateFeedback;
        }


      case 'ID_Core_Feeded':
        {
          return this.ID_Core_Feeded;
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


            case 'FeedbackText':
              {
                return '';
              }


            case 'DateFeedback':
              {
                return '';
              }


            case 'ID_Core_Feeded':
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


            case 'FeedbackText':
              {
                return '';
              }


            case 'DateFeedback':
              {
                return '';
              }


            case 'ID_Core_Feeded':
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


            case 'FeedbackText':
              {
                return '';
              }


            case 'DateFeedback':
              {
                return '';
              }


            case 'ID_Core_Feeded':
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
      'FeedbackText',
      'DateFeedback',
      'ID_Core_Feeded',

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
      'FeedbackText': '',
      'DateFeedback': DateTime.now().toIso8601String(),
      'ID_Core_Feeded': '',

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(UserFeedbackOnCore instance) {

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.FeedbackText ?? '',
      instance.DateFeedback != null ? instance.DateFeedback!.toIso8601String() : '',
      instance.ID_Core_Feeded ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(UserFeedbackOnCore   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'FeedbackText':  instance.FeedbackText ?? '',
      'DateFeedback': instance.DateFeedback != null ? instance.DateFeedback!.toIso8601String() : '',
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(UserFeedbackOnCore   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'FeedbackText':  instance.FeedbackText ?? '',
      'DateFeedback': instance.DateFeedback != null ? instance.DateFeedback!.toIso8601String() : '',
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(UserFeedbackOnCore   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'FeedbackText':  instance.FeedbackText ?? '',
      'DateFeedback': instance.DateFeedback != null ? instance.DateFeedback!.toIso8601String() : '',
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(UserFeedbackOnCore   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'FeedbackText':  instance.FeedbackText ?? '',
      'DateFeedback': instance.DateFeedback != null ? instance.DateFeedback!.toIso8601String() : '',
      'ID_Core_Feeded':  instance.ID_Core_Feeded ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  UserFeedbackOnCore.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.FeedbackText = mapData['FeedbackText'] ?? '';
    this.DateFeedback = mapData['DateFeedback'] == null ? null : DateTime.parse(mapData['DateFeedback']);
    this.ID_Core_Feeded = mapData['ID_Core_Feeded'] ?? '';

  }

  UserFeedbackOnCore.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.FeedbackText = mapData['FeedbackText'] ?? '';
    this.DateFeedback = mapData['DateFeedback'] == null ? null : DateTime.parse(mapData['DateFeedback']);
    this.ID_Core_Feeded = mapData['ID_Core_Feeded'] ?? '';

  }

  UserFeedbackOnCore.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.FeedbackText = mapData['FeedbackText'] ?? '';
    this.DateFeedback = mapData['DateFeedback'] == null ? null : DateTime.parse(mapData['DateFeedback']);
    this.ID_Core_Feeded = mapData['ID_Core_Feeded'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
 