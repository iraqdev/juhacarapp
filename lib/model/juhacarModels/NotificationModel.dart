import 'dart:io';
import 'dart:typed_data';

import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';


class NotificationModel implements BaseModel {
// اسم المجموعة/الجدول في SQLite
  String nameCollection() => 'NotificationModel'; // اسم الجدول

  // الحقول التي سيتم التعامل معها
  List<String> headerToLight() => [
    'id',
    'receiver_id',
    'NotiIndex',
    'sender_id',
    'sender_name',
    'sender_image',
    'sender_type',
    'title',
    'target_url',
    'status',
    'created_at',
    'seen_at',
    'expire_at',
    'CoreOrAsk',
    'idObject',
    'mediaObject',
    'titleObject',
    'ActionType', // Added ActionType
    'typeMedia'
  ];

  Map<String, dynamic> toLightJsonID() => _itemtoLightJsonID(this);
  Map<String, dynamic> _itemtoLightJsonID(NotificationModel instance) {
    return <String, dynamic>{
      'id': instance.id ?? '',
      'receiver_id': instance.receiver_id ?? '',
      'NotiIndex': instance.Index ?? 0,
      'sender_id': instance.sender_id ?? '',
      'sender_name': instance.sender_name ?? '',
      'sender_image': instance.sender_image ?? '',
      'sender_type': instance.sender_type ?? '',
      'title': instance.title ?? '',
      'target_url': instance.target_url ?? '',
      'status': instance.status ?? '',
      'created_at': instance.created_at != null ? instance.created_at!.toIso8601String() : '',
      'seen_at': instance.seen_at != null ? instance.seen_at!.toIso8601String() : '',
      'expire_at': instance.expire_at != null ? instance.expire_at!.toIso8601String() : '',
      'CoreOrAsk': instance.CoreOrAsk ?? '',
      'idObject': instance.idObject ?? '',
      'mediaObject': instance.mediaObject ?? '',
      'titleObject': instance.titleObject ?? '',
      'ActionType': instance.ActionType ?? '', // Added ActionType
      'typeMedia':instance.typeMedia??''
    };
  }

  Map<String, dynamic> toLightJson() => _itemtoLightJson(this);
  Map<String, dynamic> _itemtoLightJson(NotificationModel instance) {
    return <String, dynamic>{
      'receiver_id': instance.receiver_id ?? '',
      'NotiIndex': instance.Index ?? 0,
      'sender_id': instance.sender_id ?? '',
      'sender_name': instance.sender_name ?? '',
      'sender_image': instance.sender_image ?? '',
      'sender_type': instance.sender_type ?? '',
      'title': instance.title ?? '',
      'target_url': instance.target_url ?? '',
      'status': instance.status ?? '',
      'created_at': instance.created_at != null ? instance.created_at!.toIso8601String() : '',
      'seen_at': instance.seen_at != null ? instance.seen_at!.toIso8601String() : '',
      'expire_at': instance.expire_at != null ? instance.expire_at!.toIso8601String() : '',
      'CoreOrAsk': instance.CoreOrAsk ?? '',
      'idObject': instance.idObject ?? '',
      'mediaObject': instance.mediaObject ?? '',
      'titleObject': instance.titleObject ?? '',
      'ActionType': instance.ActionType ?? '', // Added ActionType
      'typeMedia':instance.typeMedia??''
    };
  }

  // تحويل من خريطة إلى نموذج `NotificationModel`
  NotificationModel fromMapLight(Map<String, dynamic> map) {
    return NotificationModel.fromMapLight(map);
  }

  // تحويل من خريطة مع `id` إلى نموذج `NotificationModel`
  NotificationModel fromMapIDLight(String id, Map<String, dynamic> map) {
    this.id = id;
    return NotificationModel.fromMapIDLight(id, map);
  }
  NotificationModel(
      [
        this.id,
        this.receiver_id,
        this.Index,
        this.sender_id,
        this.sender_name,
        this.sender_image,
        this.sender_type,
        this.title,
        this.target_url,
        this.status,
        this.created_at,
        this.seen_at,
        this.expire_at,
        this.CoreOrAsk,
        this.idObject,
        this.mediaObject,
        this.titleObject,
        this.ActionType,
        this.typeMedia,

      ]);

  String? id;
  String? receiver_id;
  int? Index;
  String? sender_id;
  String? sender_name;
  String? sender_image;
  String? sender_type;
  String? title;
  String? target_url;
  String? status;
  DateTime? created_at;
  DateTime? seen_at;
  DateTime? expire_at;
  String? CoreOrAsk;
  String? idObject;
  String? mediaObject;
  String? titleObject;
  String? ActionType;
  String? typeMedia;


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
    return 'NotificationModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  receiver_idFN () {
    return  'receiver_id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  sender_idFN () {
    return  'sender_id' ;
  }
  static String  sender_nameFN () {
    return  'sender_name' ;
  }
  static String  sender_imageFN () {
    return  'sender_image' ;
  }
  static String  sender_typeFN () {
    return  'sender_type' ;
  }
  static String  titleFN () {
    return  'title' ;
  }
  static String  target_urlFN () {
    return  'target_url' ;
  }
  static String  statusFN () {
    return  'status' ;
  }
  static String  created_atFN () {
    return  'created_at' ;
  }
  static String  seen_atFN () {
    return  'seen_at' ;
  }
  static String  expire_atFN () {
    return  'expire_at' ;
  }
  static String  CoreOrAskFN () {
    return  'CoreOrAsk' ;
  }
  static String  idObjectFN () {
    return  'idObject' ;
  }
  static String  mediaObjectFN () {
    return  'mediaObject' ;
  }
  static String  titleObjectFN () {
    return  'titleObject' ;
  }
  static String  ActionTypeFN () {
    return  'ActionType' ;
  }
  static String  typeMediaFN () {
    return  'typeMedia' ;
  }






  void setDynVal(String field, dynamic dynVal) {
    switch (field) {


      case 'id':
        {
          this.id = dynVal;
          break;
        }
      case 'receiver_id':
        {
          this.receiver_id = dynVal;
          break;
        }


      case 'Index':
        {
          this.Index = dynVal;
          break;
        }


      case 'sender_id':
        {
          this.sender_id = dynVal;
          break;
        }


      case 'sender_name':
        {
          this.sender_name = dynVal;
          break;
        }


      case 'sender_image':
        {
          this.sender_image = dynVal;
          break;
        }


      case 'sender_type':
        {
          this.sender_type = dynVal;
          break;
        }


      case 'title':
        {
          this.title = dynVal;
          break;
        }


      case 'target_url':
        {
          this.target_url = dynVal;
          break;
        }


      case 'status':
        {
          this.status = dynVal;
          break;
        }


      case 'created_at':
        {
          this.created_at = dynVal;
          break;
        }


      case 'seen_at':
        {
          this.seen_at = dynVal;
          break;
        }


      case 'expire_at':
        {
          this.expire_at = dynVal;
          break;
        }


      case 'CoreOrAsk':
        {
          this.CoreOrAsk = dynVal;
          break;
        }


      case 'idObject':
        {
          this.idObject = dynVal;
          break;
        }


      case 'mediaObject':
        {
          this.mediaObject = dynVal;
          break;
        }


      case 'titleObject':
        {
          this.titleObject = dynVal;
          break;
        }


      case 'ActionType':
        {
          this.ActionType = dynVal;
          break;
        }


      case 'typeMedia':
        {
          this.typeMedia = dynVal;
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
      case 'receiver_id':
        {
          return this.receiver_id;
        }


      case 'Index':
        {
          return this.Index;
        }


      case 'sender_id':
        {
          return this.sender_id;
        }


      case 'sender_name':
        {
          return this.sender_name;
        }


      case 'sender_image':
        {
          return this.sender_image;
        }


      case 'sender_type':
        {
          return this.sender_type;
        }


      case 'title':
        {
          return this.title;
        }


      case 'target_url':
        {
          return this.target_url;
        }


      case 'status':
        {
          return this.status;
        }


      case 'created_at':
        {
          return this.created_at;
        }


      case 'seen_at':
        {
          return this.seen_at;
        }


      case 'expire_at':
        {
          return this.expire_at;
        }


      case 'CoreOrAsk':
        {
          return this.CoreOrAsk;
        }


      case 'idObject':
        {
          return this.idObject;
        }


      case 'mediaObject':
        {
          return this.mediaObject;
        }


      case 'titleObject':
        {
          return this.titleObject;
        }


      case 'ActionType':
        {
          return this.ActionType;
        }


      case 'typeMedia':
        {
          return this.typeMedia;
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
            case 'receiver_id':
              {
                return '';
              }


            case 'Index':
              {
                return '';
              }


            case 'sender_id':
              {
                return '';
              }


            case 'sender_name':
              {
                return '';
              }


            case 'sender_image':
              {
                return '';
              }


            case 'sender_type':
              {
                return '';
              }


            case 'title':
              {
                return '';
              }


            case 'target_url':
              {
                return '';
              }


            case 'status':
              {
                return '';
              }


            case 'created_at':
              {
                return '';
              }


            case 'seen_at':
              {
                return '';
              }


            case 'expire_at':
              {
                return '';
              }


            case 'CoreOrAsk':
              {
                return '';
              }


            case 'idObject':
              {
                return '';
              }


            case 'mediaObject':
              {
                return '';
              }


            case 'titleObject':
              {
                return '';
              }


            case 'ActionType':
              {
                return '';
              }


            case 'typeMedia':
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

            case 'receiver_id':
              {
                return '';
              }

            case 'Index':
              {
                return '';
              }


            case 'sender_id':
              {
                return '';
              }


            case 'sender_name':
              {
                return '';
              }


            case 'sender_image':
              {
                return '';
              }


            case 'sender_type':
              {
                return '';
              }


            case 'title':
              {
                return '';
              }


            case 'target_url':
              {
                return '';
              }


            case 'status':
              {
                return '';
              }


            case 'created_at':
              {
                return '';
              }


            case 'seen_at':
              {
                return '';
              }


            case 'expire_at':
              {
                return '';
              }


            case 'CoreOrAsk':
              {
                return '';
              }


            case 'idObject':
              {
                return '';
              }


            case 'mediaObject':
              {
                return '';
              }


            case 'titleObject':
              {
                return '';
              }


            case 'ActionType':
              {
                return '';
              }


            case 'typeMedia':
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

            case 'receiver_id':
              {
                return '';
              }

            case 'Index':
              {
                return '';
              }


            case 'sender_id':
              {
                return '';
              }


            case 'sender_name':
              {
                return '';
              }


            case 'sender_image':
              {
                return '';
              }


            case 'sender_type':
              {
                return '';
              }


            case 'title':
              {
                return '';
              }


            case 'target_url':
              {
                return '';
              }


            case 'status':
              {
                return '';
              }


            case 'created_at':
              {
                return '';
              }


            case 'seen_at':
              {
                return '';
              }


            case 'expire_at':
              {
                return '';
              }


            case 'CoreOrAsk':
              {
                return '';
              }


            case 'idObject':
              {
                return '';
              }


            case 'mediaObject':
              {
                return '';
              }


            case 'titleObject':
              {
                return '';
              }


            case 'ActionType':
              {
                return '';
              }


            case 'typeMedia':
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
      'receiver_id',
      'Index',
      'sender_id',
      'sender_name',
      'sender_image',
      'sender_type',
      'title',
      'target_url',
      'status',
      'created_at',
      'seen_at',
      'expire_at',
      'CoreOrAsk',
      'idObject',
      'mediaObject',
      'titleObject',
      'ActionType',
      'typeMedia',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'receiver_id': '',
      'Index': 0,
      'sender_id': '',
      'sender_name': '',
      'sender_image': '',
      'sender_type': '',
      'title': '',
      'target_url': '',
      'status': '',
      'created_at': DateTime.now().toIso8601String(),
      'seen_at': DateTime.now().toIso8601String(),
      'expire_at': DateTime.now().toIso8601String(),
      'CoreOrAsk': '',
      'idObject': '',
      'mediaObject': '',
      'titleObject': '',
      'ActionType': '',
      'typeMedia': '',

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(NotificationModel instance) {

    return [
      instance.id ?? '',
      instance.receiver_id ?? '',
      instance.Index ?? 0,
      instance.sender_id ?? '',
      instance.sender_name ?? '',
      instance.sender_image ?? '',
      instance.sender_type ?? '',
      instance.title ?? '',
      instance.target_url ?? '',
      instance.status ?? '',
      instance.created_at != null ? instance.created_at!.toIso8601String() : '',
      instance.seen_at != null ? instance.seen_at!.toIso8601String() : '',
      instance.expire_at != null ? instance.expire_at!.toIso8601String() : '',
      instance.CoreOrAsk ?? '',
      instance.idObject ?? '',
      instance.mediaObject ?? '',
      instance.titleObject ?? '',
      instance.ActionType ?? '',
      instance.typeMedia ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(NotificationModel   instance) {

    return  <String, dynamic>{

      'receiver_id':  instance.receiver_id ?? '',
      'Index':  instance.Index ?? 0,
      'sender_id':  instance.sender_id ?? '',
      'sender_name':  instance.sender_name ?? '',
      'sender_image':  instance.sender_image ?? '',
      'sender_type':  instance.sender_type ?? '',
      'title':  instance.title ?? '',
      'target_url':  instance.target_url ?? '',
      'status':  instance.status ?? '',
      'created_at': instance.created_at != null ? instance.created_at!.toIso8601String() : '',
      'seen_at': instance.seen_at != null ? instance.seen_at!.toIso8601String() : '',
      'expire_at': instance.expire_at != null ? instance.expire_at!.toIso8601String() : '',
      'CoreOrAsk':  instance.CoreOrAsk ?? '',
      'idObject':  instance.idObject ?? '',
      'mediaObject':  instance.mediaObject ?? '',
      'titleObject':  instance.titleObject ?? '',
      'ActionType':  instance.ActionType ?? '',
      'typeMedia':  instance.typeMedia ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(NotificationModel   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'receiver_id':  instance.receiver_id ?? '',
      // 'Index':  instance.Index ?? 0,
      'sender_id':  instance.sender_id ?? '',
      'sender_name':  instance.sender_name ?? '',
      'sender_image':  instance.sender_image ?? '',
      'sender_type':  instance.sender_type ?? '',
      'title':  instance.title ?? '',
      'target_url':  instance.target_url ?? '',
      // 'status':  instance.status ?? '',
      // 'created_at': instance.created_at != null ? instance.created_at!.toIso8601String() : '',
      // 'seen_at': instance.seen_at != null ? instance.seen_at!.toIso8601String() : '',
      // 'expire_at': instance.expire_at != null ? instance.expire_at!.toIso8601String() : '',
      'CoreOrAsk':  instance.CoreOrAsk ?? '',
      'idObject':  instance.idObject ?? '',
      'mediaObject':  instance.mediaObject ?? '',
      'titleObject':  instance.titleObject ?? '',
      'ActionType':  instance.ActionType ?? '',
      'typeMedia':  instance.typeMedia ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(NotificationModel   instance) {

    return  <String, dynamic>{

      'receiver_id':  instance.receiver_id ?? '',
      'Index':  instance.Index ?? 0,
      'sender_id':  instance.sender_id ?? '',
      'sender_name':  instance.sender_name ?? '',
      'sender_image':  instance.sender_image ?? '',
      'sender_type':  instance.sender_type ?? '',
      'title':  instance.title ?? '',
      'target_url':  instance.target_url ?? '',
      'status':  instance.status ?? '',
      'created_at': instance.created_at != null ? instance.created_at!.toIso8601String() : '',
      'seen_at': instance.seen_at != null ? instance.seen_at!.toIso8601String() : '',
      'expire_at': instance.expire_at != null ? instance.expire_at!.toIso8601String() : '',
      'CoreOrAsk':  instance.CoreOrAsk ?? '',
      'idObject':  instance.idObject ?? '',
      'mediaObject':  instance.mediaObject ?? '',
      'titleObject':  instance.titleObject ?? '',
      'ActionType':  instance.ActionType ?? '',
      'typeMedia':  instance.typeMedia ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(NotificationModel   instance) {

    return  <String, dynamic>{

      'receiver_id':  instance.receiver_id ?? '',
      'Index':  instance.Index ?? 0,
      'sender_id':  instance.sender_id ?? '',
      'sender_name':  instance.sender_name ?? '',
      'sender_image':  instance.sender_image ?? '',
      'sender_type':  instance.sender_type ?? '',
      'title':  instance.title ?? '',
      'target_url':  instance.target_url ?? '',
      'status':  instance.status ?? '',
      'created_at': instance.created_at != null ? instance.created_at!.toIso8601String() : '',
      'seen_at': instance.seen_at != null ? instance.seen_at!.toIso8601String() : '',
      'expire_at': instance.expire_at != null ? instance.expire_at!.toIso8601String() : '',
      'CoreOrAsk':  instance.CoreOrAsk ?? '',
      'idObject':  instance.idObject ?? '',
      'mediaObject':  instance.mediaObject ?? '',
      'titleObject':  instance.titleObject ?? '',
      'ActionType':  instance.ActionType ?? '',
      'typeMedia':  instance.typeMedia ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  NotificationModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.receiver_id = mapData['receiver_id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndexNotiIndex']!=null? mapData['NotiIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.sender_id = mapData['sender_id'] ?? '';
    this.sender_name = mapData['sender_name'] ?? '';
    this.sender_image = mapData['sender_image'] ?? '';
    this.sender_type = mapData['sender_type'] ?? '';
    this.title = mapData['title'] ?? '';
    this.target_url = mapData['target_url'] ?? '';
    this.status = mapData['status'] ?? '';
    this.created_at = mapData['created_at'] == null ? null : DateTime.parse(mapData['created_at']);
    this.seen_at = mapData['seen_at'] == null ? null : DateTime.parse(mapData['seen_at']);
    this.expire_at = mapData['expire_at'] == null ? null : DateTime.parse(mapData['expire_at']);
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.idObject = mapData['idObject'] ?? '';
    this.mediaObject = mapData['mediaObject'] ?? '';
    this.titleObject = mapData['titleObject'] ?? '';
    this.ActionType = mapData['ActionType'] ?? '';
    this.typeMedia = mapData['typeMedia'] ?? '';

  }

  NotificationModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.receiver_id = mapData['receiver_id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndexNotiIndex']!=null? mapData['NotiIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.sender_id = mapData['sender_id'] ?? '';
    this.sender_name = mapData['sender_name'] ?? '';
    this.sender_image = mapData['sender_image'] ?? '';
    this.sender_type = mapData['sender_type'] ?? '';
    this.title = mapData['title'] ?? '';
    this.target_url = mapData['target_url'] ?? '';
    this.status = mapData['status'] ?? '';
    this.created_at = mapData['created_at'] == null ? null : DateTime.parse(mapData['created_at']);
    this.seen_at = mapData['seen_at'] == null ? null : DateTime.parse(mapData['seen_at']);
    this.expire_at = mapData['expire_at'] == null ? null : DateTime.parse(mapData['expire_at']);
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.idObject = mapData['idObject'] ?? '';
    this.mediaObject = mapData['mediaObject'] ?? '';
    this.titleObject = mapData['titleObject'] ?? '';
    this.ActionType = mapData['ActionType'] ?? '';
    this.typeMedia = mapData['typeMedia'] ?? '';

  }

  NotificationModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.receiver_id = mapData['receiver_id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndexNotiIndex']!=null? mapData['NotiIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.sender_id = mapData['sender_id'] ?? '';
    this.sender_name = mapData['sender_name'] ?? '';
    this.sender_image = mapData['sender_image'] ?? '';
    this.sender_type = mapData['sender_type'] ?? '';
    this.title = mapData['title'] ?? '';
    this.target_url = mapData['target_url'] ?? '';
    this.status = mapData['status'] ?? '';
    this.created_at = mapData['created_at'] == null ? null : DateTime.parse(mapData['created_at']);
    this.seen_at = mapData['seen_at'] == null ? null : DateTime.parse(mapData['seen_at']);
    this.expire_at = mapData['expire_at'] == null ? null : DateTime.parse(mapData['expire_at']);
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.idObject = mapData['idObject'] ?? '';
    this.mediaObject = mapData['mediaObject'] ?? '';
    this.titleObject = mapData['titleObject'] ?? '';
    this.ActionType = mapData['ActionType'] ?? '';
    this.typeMedia = mapData['typeMedia'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }

  NotificationModel.fromMapLight(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.receiver_id = mapData['receiver_id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndexNotiIndex']!=null? mapData['NotiIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.sender_id = mapData['sender_id'] ?? '';
    this.sender_name = mapData['sender_name'] ?? '';
    this.sender_image = mapData['sender_image'] ?? '';
    this.sender_type = mapData['sender_type'] ?? '';
    this.title = mapData['title'] ?? '';
    this.target_url = mapData['target_url'] ?? '';
    this.status = mapData['status'] ?? '';
    this.created_at = mapData['created_at'] == null ? null : DateTime.parse(mapData['created_at']);
    this.seen_at = mapData['seen_at'] == null ? null : DateTime.parse(mapData['seen_at']);
    this.expire_at = mapData['expire_at'] == null ? null : DateTime.parse(mapData['expire_at']);
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.idObject = mapData['idObject'] ?? '';
    this.mediaObject = mapData['mediaObject'] ?? '';
    this.titleObject = mapData['titleObject'] ?? '';
    this.ActionType = mapData['ActionType'] ?? '';
    this.typeMedia = mapData['typeMedia'] ?? '';

  }

  NotificationModel.fromMapIDLight(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.receiver_id = mapData['receiver_id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndexNotiIndex']!=null? mapData['NotiIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.sender_id = mapData['sender_id'] ?? '';
    this.sender_name = mapData['sender_name'] ?? '';
    this.sender_image = mapData['sender_image'] ?? '';
    this.sender_type = mapData['sender_type'] ?? '';
    this.title = mapData['title'] ?? '';
    this.target_url = mapData['target_url'] ?? '';
    this.status = mapData['status'] ?? '';
    this.created_at = mapData['created_at'] == null ? null : DateTime.parse(mapData['created_at']);
    this.seen_at = mapData['seen_at'] == null ? null : DateTime.parse(mapData['seen_at']);
    this.expire_at = mapData['expire_at'] == null ? null : DateTime.parse(mapData['expire_at']);
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.idObject = mapData['idObject'] ?? '';
    this.mediaObject = mapData['mediaObject'] ?? '';
    this.titleObject = mapData['titleObject'] ?? '';
    this.ActionType = mapData['ActionType'] ?? '';
    this.typeMedia = mapData['typeMedia'] ?? '';

  }

}
