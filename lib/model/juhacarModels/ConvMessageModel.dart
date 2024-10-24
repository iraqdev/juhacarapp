import 'dart:io';
import 'dart:typed_data';

import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';


class ConvMessageModel implements BaseModel {

  @override
  String nameCollection() => 'ConvMessageModel'; // Table name

  @override
  List<String> headerToLight() => [
    'id',
    'messageIndex',
    'CoreId',
    'Id_Conversation',
    'msg_timestampe',
    'SenderID',
    'ReceiverID',
    'msg_Content',
    'type_msg',
    'Status_Msg',
    'TimeRead',
    'TimeDelivered',
    'ReactOnMsg',
    'ReplayOnMsg',
    'Status_Del',
    'BookMarkPostiom',

  ]; // Fields

  @override
  Map<String, dynamic>  toLightJsonID ()  => _itemtoLightJsonID(this);
  Map<String, dynamic>  _itemtoLightJsonID(ConvMessageModel   instance) {

    return  <String, dynamic>{

      'id' :  instance.id ?? '',
      'messageIndex':  instance.Index ?? 0,
      'CoreId':  instance.CoreId ?? '',
      'Id_Conversation':  instance.Id_Conversation ?? '',
      'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      'SenderID':  instance.SenderID ?? '',
      'ReceiverID':  instance.ReceiverID ?? '',
      'msg_Content':  instance.msg_Content ?? '',
      'type_msg':  instance.type_msg ?? '',
      'Status_Msg':  instance.Status_Msg ?? 0,
      'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      'ReactOnMsg':  instance.ReactOnMsg ?? '',
      'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
      'Status_Del':  instance.Status_Del ?? 0,
      'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,

      //without id
    };
  }

  @override
  Map<String, dynamic>  toLightJson ()  => _itemtoLightJson(this);
  Map<String, dynamic>  _itemtoLightJson(ConvMessageModel   instance) {

    return  <String, dynamic>{

      'messageIndex':  instance.Index ?? 0,
      'CoreId':  instance.CoreId ?? '',
      'Id_Conversation':  instance.Id_Conversation ?? '',
      'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      'SenderID':  instance.SenderID ?? '',
      'ReceiverID':  instance.ReceiverID ?? '',
      'msg_Content':  instance.msg_Content ?? '',
      'type_msg':  instance.type_msg ?? '',
      'Status_Msg':  instance.Status_Msg ?? 0,
      'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      'ReactOnMsg':  instance.ReactOnMsg ?? '',
      'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
      'Status_Del':  instance.Status_Del ?? 0,
      'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,

      //without id
    };
  }

  @override
  ConvMessageModel fromMapLight(Map<String, dynamic> map) {
    return ConvMessageModel.fromMapLight(map); // Implement conversion from map
  }

  @override
  ConvMessageModel fromMapIDLight(String id, Map<String, dynamic> map) {
    this.id = id;
    return ConvMessageModel.fromMapIDLight(id, map); // Implement conversion from map
  }

  // @override
  // Map<String, dynamic> toLightJson() {
  //   return {
  //     'id': id,
  //     'message': 'Updated message',
  //     'timestamp': DateTime.now().toString(),
  //   };
  // }
  ConvMessageModel(
      [
        this.id,
        this.Index,
        this.CoreId,
        this.Id_Conversation,
        this.msg_timestampe,
        this.SenderID,
        this.ReceiverID,
        this.msg_Content,
        this.type_msg,
        this.Status_Msg,
        this.TimeRead,
        this.TimeDelivered,
        this.ReactOnMsg,
        this.ReplayOnMsg,
        this.Status_Del,
        this.BookMarkPostiom,

      ]);

  String? id;
  int? Index;
  String? CoreId;
  String? Id_Conversation;
  DateTime? msg_timestampe;
  String? SenderID;
  String? ReceiverID;
  String? msg_Content;
  String? type_msg;
  int? Status_Msg;
  DateTime? TimeRead;
  DateTime? TimeDelivered;
  String? ReactOnMsg;
  String? ReplayOnMsg;
  int? Status_Del;
  int? BookMarkPostiom;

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
    return 'ConvMessageModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  CoreIdFN () {
    return  'CoreId' ;
  }
  static String  Id_ConversationFN () {
    return  'Id_Conversation' ;
  }
  static String  msg_timestampeFN () {
    return  'msg_timestampe' ;
  }
  static String  SenderIDFN () {
    return  'SenderID' ;
  }
  static String  ReceiverIDFN () {
    return  'ReceiverID' ;
  }
  static String  msg_ContentFN () {
    return  'msg_Content' ;
  }
  static String  type_msgFN () {
    return  'type_msg' ;
  }
  static String  Status_MsgFN () {
    return  'Status_Msg' ;
  }
  static String  TimeReadFN () {
    return  'TimeRead' ;
  }
  static String  TimeDeliveredFN () {
    return  'TimeDelivered' ;
  }
  static String  ReactOnMsgFN () {
    return  'ReactOnMsg' ;
  }
  static String  ReplayOnMsgFN () {
    return  'ReplayOnMsg' ;
  }
  static String  Status_DelFN () {
    return  'Status_Del' ;
  }
  static String  BookMarkPostiomFN () {
    return  'BookMarkPostiom' ;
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


      case 'CoreId':
        {
          this.CoreId = dynVal;
          break;
        }


      case 'Id_Conversation':
        {
          this.Id_Conversation = dynVal;
          break;
        }


      case 'msg_timestampe':
        {
          this.msg_timestampe = dynVal;
          break;
        }


      case 'SenderID':
        {
          this.SenderID = dynVal;
          break;
        }


      case 'ReceiverID':
        {
          this.ReceiverID = dynVal;
          break;
        }


      case 'msg_Content':
        {
          this.msg_Content = dynVal;
          break;
        }


      case 'type_msg':
        {
          this.type_msg = dynVal;
          break;
        }


      case 'Status_Msg':
        {
          this.Status_Msg = dynVal;
          break;
        }


      case 'TimeRead':
        {
          this.TimeRead = dynVal;
          break;
        }


      case 'TimeDelivered':
        {
          this.TimeDelivered = dynVal;
          break;
        }


      case 'ReactOnMsg':
        {
          this.ReactOnMsg = dynVal;
          break;
        }


      case 'ReplayOnMsg':
        {
          this.ReplayOnMsg = dynVal;
          break;
        }


      case 'Status_Del':
        {
          this.Status_Del = dynVal;
          break;
        }


      case 'BookMarkPostiom':
        {
          this.BookMarkPostiom = dynVal;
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


      case 'CoreId':
        {
          return this.CoreId;
        }


      case 'Id_Conversation':
        {
          return this.Id_Conversation;
        }


      case 'msg_timestampe':
        {
          return this.msg_timestampe;
        }


      case 'SenderID':
        {
          return this.SenderID;
        }


      case 'ReceiverID':
        {
          return this.ReceiverID;
        }


      case 'msg_Content':
        {
          return this.msg_Content;
        }


      case 'type_msg':
        {
          return this.type_msg;
        }


      case 'Status_Msg':
        {
          return this.Status_Msg;
        }


      case 'TimeRead':
        {
          return this.TimeRead;
        }


      case 'TimeDelivered':
        {
          return this.TimeDelivered;
        }


      case 'ReactOnMsg':
        {
          return this.ReactOnMsg;
        }


      case 'ReplayOnMsg':
        {
          return this.ReplayOnMsg;
        }


      case 'Status_Del':
        {
          return this.Status_Del;
        }


      case 'BookMarkPostiom':
        {
          return this.BookMarkPostiom;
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


            case 'CoreId':
              {
                return '';
              }


            case 'Id_Conversation':
              {
                return '';
              }


            case 'msg_timestampe':
              {
                return '';
              }


            case 'SenderID':
              {
                return '';
              }


            case 'ReceiverID':
              {
                return '';
              }


            case 'msg_Content':
              {
                return '';
              }


            case 'type_msg':
              {
                return '';
              }


            case 'Status_Msg':
              {
                return '';
              }


            case 'TimeRead':
              {
                return '';
              }


            case 'TimeDelivered':
              {
                return '';
              }


            case 'ReactOnMsg':
              {
                return '';
              }


            case 'ReplayOnMsg':
              {
                return '';
              }


            case 'Status_Del':
              {
                return '';
              }


            case 'BookMarkPostiom':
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


            case 'CoreId':
              {
                return '';
              }


            case 'Id_Conversation':
              {
                return '';
              }


            case 'msg_timestampe':
              {
                return '';
              }


            case 'SenderID':
              {
                return '';
              }


            case 'ReceiverID':
              {
                return '';
              }


            case 'msg_Content':
              {
                return '';
              }


            case 'type_msg':
              {
                return '';
              }


            case 'Status_Msg':
              {
                return '';
              }


            case 'TimeRead':
              {
                return '';
              }


            case 'TimeDelivered':
              {
                return '';
              }


            case 'ReactOnMsg':
              {
                return '';
              }


            case 'ReplayOnMsg':
              {
                return '';
              }


            case 'Status_Del':
              {
                return '';
              }


            case 'BookMarkPostiom':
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


            case 'CoreId':
              {
                return '';
              }


            case 'Id_Conversation':
              {
                return '';
              }


            case 'msg_timestampe':
              {
                return '';
              }


            case 'SenderID':
              {
                return '';
              }


            case 'ReceiverID':
              {
                return '';
              }


            case 'msg_Content':
              {
                return '';
              }


            case 'type_msg':
              {
                return '';
              }


            case 'Status_Msg':
              {
                return '';
              }


            case 'TimeRead':
              {
                return '';
              }


            case 'TimeDelivered':
              {
                return '';
              }


            case 'ReactOnMsg':
              {
                return '';
              }


            case 'ReplayOnMsg':
              {
                return '';
              }


            case 'Status_Del':
              {
                return '';
              }


            case 'BookMarkPostiom':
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
      'CoreId',
      'Id_Conversation',
      'msg_timestampe',
      'SenderID',
      'ReceiverID',
      'msg_Content',
      'type_msg',
      'Status_Msg',
      'TimeRead',
      'TimeDelivered',
      'ReactOnMsg',
      'ReplayOnMsg',
      'Status_Del',
      'BookMarkPostiom',

    ];
  }

  static List<String> staticHeaderToLight() {
    return [
      'id',
      'messageIndex',
      'CoreId',
      'Id_Conversation',
      'msg_timestampe',
      'SenderID',
      'ReceiverID',
      'msg_Content',
      'type_msg',
      'Status_Msg',
      'TimeRead',
      'TimeDelivered',
      'ReactOnMsg',
      'ReplayOnMsg',
      'Status_Del',
      'BookMarkPostiom',

    ];
  }
  static Map<String, dynamic> staticToLightJsonID() {
    return <String, dynamic>{
      'id': '',
      'messageIndex': 0,
      'CoreId': '',
      'Id_Conversation': '',
      'msg_timestampe': DateTime.now().toIso8601String(),
      'SenderID': '',
      'ReceiverID': '',
      'msg_Content': '',
      'type_msg': '',
      'Status_Msg': 0,
      'TimeRead': DateTime.now().toIso8601String(),
      'TimeDelivered': DateTime.now().toIso8601String(),
      'ReactOnMsg': '',
      'ReplayOnMsg': '',
      'Status_Del': 0,
      'BookMarkPostiom': 0,

    };
  }
  static List<String> ListWhoFromLocal() {
    return [


    ];
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'CoreId': '',
      'Id_Conversation': '',
      'msg_timestampe': DateTime.now().toIso8601String(),
      'SenderID': '',
      'ReceiverID': '',
      'msg_Content': '',
      'type_msg': '',
      'Status_Msg': 0,
      'TimeRead': DateTime.now().toIso8601String(),
      'TimeDelivered': DateTime.now().toIso8601String(),
      'ReactOnMsg': '',
      'ReplayOnMsg': '',
      'Status_Del': 0,
      'BookMarkPostiom': 0,

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(ConvMessageModel instance) {

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.CoreId ?? '',
      instance.Id_Conversation ?? '',
      instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      instance.SenderID ?? '',
      instance.ReceiverID ?? '',
      instance.msg_Content ?? '',
      instance.type_msg ?? '',
      instance.Status_Msg ?? 0,
      instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      instance.ReactOnMsg ?? '',
      instance.ReplayOnMsg ?? '',
      instance.Status_Del ?? 0,
      instance.BookMarkPostiom ?? 0,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(ConvMessageModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'CoreId':  instance.CoreId ?? '',
      'Id_Conversation':  instance.Id_Conversation ?? '',
      'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      'SenderID':  instance.SenderID ?? '',
      'ReceiverID':  instance.ReceiverID ?? '',
      'msg_Content':  instance.msg_Content ?? '',
      'type_msg':  instance.type_msg ?? '',
      'Status_Msg':  instance.Status_Msg ?? 0,
      'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      'ReactOnMsg':  instance.ReactOnMsg ?? '',
      'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
      'Status_Del':  instance.Status_Del ?? 0,
      'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,

      //without id
    };
  }
  Map<String, dynamic>  toLightJsonId ()  => _itemtoLightJsonId(this);
  Map<String, dynamic>  _itemtoLightJsonId(ConvMessageModel   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'messageIndex':  instance.Index ?? 0,
      'CoreId':  instance.CoreId ?? '',
      'Id_Conversation':  instance.Id_Conversation ?? '',
      'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      'SenderID':  instance.SenderID ?? '',
      'ReceiverID':  instance.ReceiverID ?? '',
      'msg_Content':  instance.msg_Content ?? '',
      'type_msg':  instance.type_msg ?? '',
      'Status_Msg':  instance.Status_Msg ?? 0,
      'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      'ReactOnMsg':  instance.ReactOnMsg ?? '',
      'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
      'Status_Del':  instance.Status_Del ?? 0,
      'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,

      //without id
    };
  }

  // Map<String, dynamic>  toLightJson ()  => _itemtoLightJson(this);
  // Map<String, dynamic>  _itemtoLightJson(ConvMessageModel   instance) {
  //
  //   return  <String, dynamic>{
  //
  //     'messageIndex':  instance.Index ?? 0,
  //     'CoreId':  instance.CoreId ?? '',
  //     'Id_Conversation':  instance.Id_Conversation ?? '',
  //     'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
  //     'SenderID':  instance.SenderID ?? '',
  //     'ReceiverID':  instance.ReceiverID ?? '',
  //     'msg_Content':  instance.msg_Content ?? '',
  //     'type_msg':  instance.type_msg ?? '',
  //     'Status_Msg':  instance.Status_Msg ?? 0,
  //     'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
  //     'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
  //     'ReactOnMsg':  instance.ReactOnMsg ?? '',
  //     'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
  //     'Status_Del':  instance.Status_Del ?? 0,
  //     'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,
  //
  //     //without id
  //   };
  // }


  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(ConvMessageModel   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'CoreId':  instance.CoreId ?? '',
      'Id_Conversation':  instance.Id_Conversation ?? '',
      'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      'SenderID':  instance.SenderID ?? '',
      'ReceiverID':  instance.ReceiverID ?? '',
      'msg_Content':  instance.msg_Content ?? '',
      'type_msg':  instance.type_msg ?? '',
      'Status_Msg':  instance.Status_Msg ?? 0,
      'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      'ReactOnMsg':  instance.ReactOnMsg ?? '',
      'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
      'Status_Del':  instance.Status_Del ?? 0,
      'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(ConvMessageModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'CoreId':  instance.CoreId ?? '',
      'Id_Conversation':  instance.Id_Conversation ?? '',
      'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      'SenderID':  instance.SenderID ?? '',
      'ReceiverID':  instance.ReceiverID ?? '',
      'msg_Content':  instance.msg_Content ?? '',
      'type_msg':  instance.type_msg ?? '',
      'Status_Msg':  instance.Status_Msg ?? 0,
      'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      'ReactOnMsg':  instance.ReactOnMsg ?? '',
      'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
      'Status_Del':  instance.Status_Del ?? 0,
      'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(ConvMessageModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'CoreId':  instance.CoreId ?? '',
      'Id_Conversation':  instance.Id_Conversation ?? '',
      'msg_timestampe': instance.msg_timestampe != null ? instance.msg_timestampe!.toIso8601String() : '',
      'SenderID':  instance.SenderID ?? '',
      'ReceiverID':  instance.ReceiverID ?? '',
      'msg_Content':  instance.msg_Content ?? '',
      'type_msg':  instance.type_msg ?? '',
      'Status_Msg':  instance.Status_Msg ?? 0,
      'TimeRead': instance.TimeRead != null ? instance.TimeRead!.toIso8601String() : '',
      'TimeDelivered': instance.TimeDelivered != null ? instance.TimeDelivered!.toIso8601String() : '',
      'ReactOnMsg':  instance.ReactOnMsg ?? '',
      'ReplayOnMsg':  instance.ReplayOnMsg ?? '',
      'Status_Del':  instance.Status_Del ?? 0,
      'BookMarkPostiom':  instance.BookMarkPostiom ?? 0,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  ConvMessageModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    //messageIndex
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Id_Conversation = mapData['Id_Conversation'] ?? '';
    this.msg_timestampe = mapData['msg_timestampe'] == null ? null : DateTime.parse(mapData['msg_timestampe']);
    this.SenderID = mapData['SenderID'] ?? '';
    this.ReceiverID = mapData['ReceiverID'] ?? '';
    this.msg_Content = mapData['msg_Content'] ?? '';
    this.type_msg = mapData['type_msg'] ?? '';
    this.Status_Msg = mapData['Status_Msg'] ?? 0;
    this.TimeRead = mapData['TimeRead'] == null ? null : DateTime.parse(mapData['TimeRead']);
    this.TimeDelivered = mapData['TimeDelivered'] == null ? null : DateTime.parse(mapData['TimeDelivered']);
    this.ReactOnMsg = mapData['ReactOnMsg'] ?? '';
    this.ReplayOnMsg = mapData['ReplayOnMsg'] ?? '';
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.BookMarkPostiom = mapData['BookMarkPostiom'] ?? 0;

  }

  ConvMessageModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Id_Conversation = mapData['Id_Conversation'] ?? '';
    this.msg_timestampe = mapData['msg_timestampe'] == null ? null : DateTime.parse(mapData['msg_timestampe']);
    this.SenderID = mapData['SenderID'] ?? '';
    this.ReceiverID = mapData['ReceiverID'] ?? '';
    this.msg_Content = mapData['msg_Content'] ?? '';
    this.type_msg = mapData['type_msg'] ?? '';
    this.Status_Msg = mapData['Status_Msg'] ?? 0;
    this.TimeRead = mapData['TimeRead'] == null ? null : DateTime.parse(mapData['TimeRead']);
    this.TimeDelivered = mapData['TimeDelivered'] == null ? null : DateTime.parse(mapData['TimeDelivered']);
    this.ReactOnMsg = mapData['ReactOnMsg'] ?? '';
    this.ReplayOnMsg = mapData['ReplayOnMsg'] ?? '';
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.BookMarkPostiom = mapData['BookMarkPostiom'] ?? 0;

  }

  ConvMessageModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Id_Conversation = mapData['Id_Conversation'] ?? '';
    this.msg_timestampe = mapData['msg_timestampe'] == null ? null : DateTime.parse(mapData['msg_timestampe']);
    this.SenderID = mapData['SenderID'] ?? '';
    this.ReceiverID = mapData['ReceiverID'] ?? '';
    this.msg_Content = mapData['msg_Content'] ?? '';
    this.type_msg = mapData['type_msg'] ?? '';
    this.Status_Msg = mapData['Status_Msg'] ?? 0;
    this.TimeRead = mapData['TimeRead'] == null ? null : DateTime.parse(mapData['TimeRead']);
    this.TimeDelivered = mapData['TimeDelivered'] == null ? null : DateTime.parse(mapData['TimeDelivered']);
    this.ReactOnMsg = mapData['ReactOnMsg'] ?? '';
    this.ReplayOnMsg = mapData['ReplayOnMsg'] ?? '';
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.BookMarkPostiom = mapData['BookMarkPostiom'] ?? 0;

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }

  ConvMessageModel.fromMapLight(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    //messageIndex
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Id_Conversation = mapData['Id_Conversation'] ?? '';
    this.msg_timestampe = mapData['msg_timestampe'] == null ? null : DateTime.parse(mapData['msg_timestampe']);
    this.SenderID = mapData['SenderID'] ?? '';
    this.ReceiverID = mapData['ReceiverID'] ?? '';
    this.msg_Content = mapData['msg_Content'] ?? '';
    this.type_msg = mapData['type_msg'] ?? '';
    this.Status_Msg = mapData['Status_Msg'] ?? 0;
    this.TimeRead = mapData['TimeRead'] == null ? null : DateTime.parse(mapData['TimeRead']);
    this.TimeDelivered = mapData['TimeDelivered'] == null ? null : DateTime.parse(mapData['TimeDelivered']);
    this.ReactOnMsg = mapData['ReactOnMsg'] ?? '';
    this.ReplayOnMsg = mapData['ReplayOnMsg'] ?? '';
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.BookMarkPostiom = mapData['BookMarkPostiom'] ?? 0;

  }

  ConvMessageModel.fromMapIDLight(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Id_Conversation = mapData['Id_Conversation'] ?? '';
    this.msg_timestampe = mapData['msg_timestampe'] == null ? null : DateTime.parse(mapData['msg_timestampe']);
    this.SenderID = mapData['SenderID'] ?? '';
    this.ReceiverID = mapData['ReceiverID'] ?? '';
    this.msg_Content = mapData['msg_Content'] ?? '';
    this.type_msg = mapData['type_msg'] ?? '';
    this.Status_Msg = mapData['Status_Msg'] ?? 0;
    this.TimeRead = mapData['TimeRead'] == null ? null : DateTime.parse(mapData['TimeRead']);
    this.TimeDelivered = mapData['TimeDelivered'] == null ? null : DateTime.parse(mapData['TimeDelivered']);
    this.ReactOnMsg = mapData['ReactOnMsg'] ?? '';
    this.ReplayOnMsg = mapData['ReplayOnMsg'] ?? '';
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.BookMarkPostiom = mapData['BookMarkPostiom'] ?? 0;

  }

}
