import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:juhacar/buildSqlLiteBuilder/JuhaDataBase.dart';
import 'package:juhacar/model/userapp.dart';


class ConversationsModel implements BaseModel {
  @override
  String nameCollection() => 'ConversationsModel';

  @override
  List<String> headerToLight() => [
    'id',
    'messageIndex',
    'pinned',
    'FromCoreOrAsk',
    'CoreId',
    'OwnerCoreUserId',
    'ConversationName',
    'IntrestedInCoreUserId',
    'TypeConversation',
    'DateCreated',
    'Last_msg_id',
    'Last_msg_text',
    'Last_type_msg',
    'Last_timestampe',
    'Status_Del',
    'Last_Status_Msg',
    'WhoInConverstion',
    'MergedId',
  ];

  @override
  Map<String, dynamic> toLightJson() {
    return {
      'messageIndex': Index ?? 0,
      'pinned':    pinned == true ? 1 : 0, // Convert bool to int
      'FromCoreOrAsk': FromCoreOrAsk ?? '',
      'CoreId': CoreId ?? '',
      'OwnerCoreUserId': OwnerCoreUserId ?? '',
      'ConversationName': ConversationName ?? '',
      'IntrestedInCoreUserId': IntrestedInCoreUserId ?? '',
      'WhoInConverstion': jsonEncode(WhoInConverstion?.map((user) => user.toJson()).toList() ?? []), // Serialize List<UserApp> to JSON String
      'TypeConversation': TypeConversation ?? '',
      'DateCreated': DateCreated != null ? DateCreated!.toIso8601String() : '',
      'Last_msg_id': Last_msg_id ?? '',
      'Last_msg_text': Last_msg_text ?? '',
      'Last_type_msg': Last_type_msg ?? '',
      'Last_timestampe': Last_timestampe != null ? Last_timestampe!.toIso8601String() : '',
      'Status_Del': Status_Del ?? 0,
      'Last_Status_Msg': Last_Status_Msg ?? 0,
      'MergedId': MergedId ?? '',
    };
  }

  @override
  Map<String, dynamic> toLightJsonID() {
    return {
      'id': id ?? '',
      'messageIndex': Index ?? 0,
      'pinned':    pinned == true ? 1 : 0,
      'FromCoreOrAsk': FromCoreOrAsk ?? '',
      'CoreId': CoreId ?? '',
      'OwnerCoreUserId': OwnerCoreUserId ?? '',
      'ConversationName': ConversationName ?? '',
      'IntrestedInCoreUserId': IntrestedInCoreUserId ?? '',
      'WhoInConverstion': jsonEncode(WhoInConverstion?.map((user) => user.toJson()).toList() ?? []), // Serialize List<UserApp> to JSON String
      'TypeConversation': TypeConversation ?? '',
      'DateCreated': DateCreated != null ? DateCreated!.toIso8601String() : '',
      'Last_msg_id': Last_msg_id ?? '',
      'Last_msg_text': Last_msg_text ?? '',
      'Last_type_msg': Last_type_msg ?? '',
      'Last_timestampe': Last_timestampe != null ? Last_timestampe!.toIso8601String() : '',
      'Status_Del': Status_Del ?? 0,
      'Last_Status_Msg': Last_Status_Msg ?? 0,
      'MergedId': MergedId ?? '',
    };
  }

  @override
  ConversationsModel fromMapLight(Map<String, dynamic> map) {
    return ConversationsModel.fromMapLight(map);
  }

  @override
  ConversationsModel fromMapIDLight(String id, Map<String, dynamic> map) {
    return ConversationsModel.fromMapIDLight(id, map);
  }


  ConversationsModel(
      [
        this.id,
        this.Index,
        this.pinned,
        this.FromCoreOrAsk,
        this.CoreId,
        this.OwnerCoreUserId,
        this.ConversationName,
        this.IntrestedInCoreUserId,
        this.TypeConversation,
        this.DateCreated,
        this.Last_msg_id,
        this.Last_msg_text,
        this.Last_type_msg,
        this.Last_timestampe,
        this.Status_Del,
        this.Last_Status_Msg,
        this.WhoInConverstion,
        this.MergedId,

      ]);

  String? id;
  int? Index;
  bool? pinned;
  String? FromCoreOrAsk;
  String? CoreId;

  String? OwnerCoreUserId;
  String? ConversationName;
  String? IntrestedInCoreUserId;
  String? TypeConversation;
  DateTime? DateCreated;
  String? Last_msg_id;
  String? Last_msg_text;
  String? Last_type_msg;
  DateTime? Last_timestampe;
  int? Status_Del;
  int? Last_Status_Msg;
  List<UserApp>? WhoInConverstion;
  String? MergedId;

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
    return 'ConversationsModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  FromCoreOrAskFN () {
    return  'FromCoreOrAsk' ;
  }
  static String  pinnedFN () {
    return  'pinned' ;
  }
  static String  CoreIdFN () {
    return  'CoreId' ;
  }
  static String  OwnerCoreUserIdFN () {
    return  'OwnerCoreUserId' ;
  }
  static String  ConversationNameFN () {
    return  'ConversationName' ;
  }
  static String  IntrestedInCoreUserIdFN () {
    return  'IntrestedInCoreUserId' ;
  }
  static String  TypeConversationFN () {
    return  'TypeConversation' ;
  }
  static String  DateCreatedFN () {
    return  'DateCreated' ;
  }
  static String  Last_msg_idFN () {
    return  'Last_msg_id' ;
  }
  static String  Last_msg_textFN () {
    return  'Last_msg_text' ;
  }
  static String  Last_type_msgFN () {
    return  'Last_type_msg' ;
  }
  static String  Last_timestampeFN () {
    return  'Last_timestampe' ;
  }
  static String  Status_DelFN () {
    return  'Status_Del' ;
  }
  static String  Last_Status_MsgFN () {
    return  'Last_Status_Msg' ;
  }
  static String  WhoInConverstionFN () {
    return  'WhoInConverstion' ;
  }
  static String  MergedIdFN () {
    return  'MergedId' ;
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


      case 'FromCoreOrAsk':
        {
          this.FromCoreOrAsk = dynVal;
          break;
        }
      case 'pinned':
        {
          this.pinned = dynVal;
          break;
        }

      case 'CoreId':
        {
          this.CoreId = dynVal;
          break;
        }


      case 'OwnerCoreUserId':
        {
          this.OwnerCoreUserId = dynVal;
          break;
        }


      case 'ConversationName':
        {
          this.ConversationName = dynVal;
          break;
        }


      case 'IntrestedInCoreUserId':
        {
          this.IntrestedInCoreUserId = dynVal;
          break;
        }


      case 'TypeConversation':
        {
          this.TypeConversation = dynVal;
          break;
        }


      case 'DateCreated':
        {
          this.DateCreated = dynVal;
          break;
        }


      case 'Last_msg_id':
        {
          this.Last_msg_id = dynVal;
          break;
        }


      case 'Last_msg_text':
        {
          this.Last_msg_text = dynVal;
          break;
        }


      case 'Last_type_msg':
        {
          this.Last_type_msg = dynVal;
          break;
        }


      case 'Last_timestampe':
        {
          this.Last_timestampe = dynVal;
          break;
        }


      case 'Status_Del':
        {
          this.Status_Del = dynVal;
          break;
        }


      case 'Last_Status_Msg':
        {
          this.Last_Status_Msg = dynVal;
          break;
        }


      case 'WhoInConverstion':
        {
          this.WhoInConverstion = dynVal;
          break;
        }


      case 'MergedId':
        {
          this.MergedId = dynVal;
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


      case 'FromCoreOrAsk':
        {
          return this.FromCoreOrAsk;
        }
      case 'pinned':
        {
          return this.pinned;
        }

      case 'CoreId':
        {
          return this.CoreId;
        }


      case 'OwnerCoreUserId':
        {
          return this.OwnerCoreUserId;
        }


      case 'ConversationName':
        {
          return this.ConversationName;
        }


      case 'IntrestedInCoreUserId':
        {
          return this.IntrestedInCoreUserId;
        }


      case 'TypeConversation':
        {
          return this.TypeConversation;
        }


      case 'DateCreated':
        {
          return this.DateCreated;
        }


      case 'Last_msg_id':
        {
          return this.Last_msg_id;
        }


      case 'Last_msg_text':
        {
          return this.Last_msg_text;
        }


      case 'Last_type_msg':
        {
          return this.Last_type_msg;
        }


      case 'Last_timestampe':
        {
          return this.Last_timestampe;
        }


      case 'Status_Del':
        {
          return this.Status_Del;
        }


      case 'Last_Status_Msg':
        {
          return this.Last_Status_Msg;
        }


      case 'WhoInConverstion':
        {
          return this.WhoInConverstion;
        }


      case 'MergedId':
        {
          return this.MergedId;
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

            case 'pinned':
              {
                return '';
              }
            case 'FromCoreOrAsk':
              {
                return '';
              }


            case 'CoreId':
              {
                return '';
              }


            case 'OwnerCoreUserId':
              {
                return '';
              }


            case 'ConversationName':
              {
                return '';
              }


            case 'IntrestedInCoreUserId':
              {
                return '';
              }


            case 'TypeConversation':
              {
                return '';
              }


            case 'DateCreated':
              {
                return '';
              }


            case 'Last_msg_id':
              {
                return '';
              }


            case 'Last_msg_text':
              {
                return '';
              }


            case 'Last_type_msg':
              {
                return '';
              }


            case 'Last_timestampe':
              {
                return '';
              }


            case 'Status_Del':
              {
                return '';
              }


            case 'Last_Status_Msg':
              {
                return '';
              }


            case 'WhoInConverstion':
              {
                return '';
              }


            case 'MergedId':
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
            case 'pinned':
              {
                return '';
              }

            case 'FromCoreOrAsk':
              {
                return '';
              }


            case 'CoreId':
              {
                return '';
              }


            case 'OwnerCoreUserId':
              {
                return '';
              }


            case 'ConversationName':
              {
                return '';
              }


            case 'IntrestedInCoreUserId':
              {
                return '';
              }


            case 'TypeConversation':
              {
                return '';
              }


            case 'DateCreated':
              {
                return '';
              }


            case 'Last_msg_id':
              {
                return '';
              }


            case 'Last_msg_text':
              {
                return '';
              }


            case 'Last_type_msg':
              {
                return '';
              }


            case 'Last_timestampe':
              {
                return '';
              }


            case 'Status_Del':
              {
                return '';
              }


            case 'Last_Status_Msg':
              {
                return '';
              }


            case 'WhoInConverstion':
              {
                return '';
              }


            case 'MergedId':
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
            case 'pinned':
              {
                return '';
              }

            case 'FromCoreOrAsk':
              {
                return '';
              }


            case 'CoreId':
              {
                return '';
              }


            case 'OwnerCoreUserId':
              {
                return '';
              }


            case 'ConversationName':
              {
                return '';
              }


            case 'IntrestedInCoreUserId':
              {
                return '';
              }


            case 'TypeConversation':
              {
                return '';
              }


            case 'DateCreated':
              {
                return '';
              }


            case 'Last_msg_id':
              {
                return '';
              }


            case 'Last_msg_text':
              {
                return '';
              }


            case 'Last_type_msg':
              {
                return '';
              }


            case 'Last_timestampe':
              {
                return '';
              }


            case 'Status_Del':
              {
                return '';
              }


            case 'Last_Status_Msg':
              {
                return '';
              }


            case 'WhoInConverstion':
              {
                return '';
              }


            case 'MergedId':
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
      'pinned',
      'FromCoreOrAsk',
      'CoreId',
      'OwnerCoreUserId',
      'ConversationName',
      'IntrestedInCoreUserId',
      'TypeConversation',
      'DateCreated',
      'Last_msg_id',
      'Last_msg_text',
      'Last_type_msg',
      'Last_timestampe',
      'Status_Del',
      'Last_Status_Msg',
      'WhoInConverstion',
      'MergedId',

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
      'pinned':false,
      'FromCoreOrAsk': '',
      'CoreId': '',
      'OwnerCoreUserId': '',
      'ConversationName': '',
      'IntrestedInCoreUserId': '',
      'TypeConversation': '',
      'DateCreated': DateTime.now().toIso8601String(),
      'Last_msg_id': '',
      'Last_msg_text': '',
      'Last_type_msg': '',
      'Last_timestampe': DateTime.now().toIso8601String(),
      'Status_Del': 0,
      'Last_Status_Msg': 0,
      'WhoInConverstion':[],
      'MergedId': '',

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(ConversationsModel instance) {
    List<dynamic> ldWhoInConverstion=[];
    try{
      instance.WhoInConverstion!.forEach((elementWhoInConverstion) {
        ldWhoInConverstion.add(elementWhoInConverstion.toJsonIDAI());
      });
    }catch(exp){
      ldWhoInConverstion=[];
    }



    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.pinned ?? false,
      instance.FromCoreOrAsk ?? '',
      instance.CoreId ?? '',
      instance.OwnerCoreUserId ?? '',
      instance.ConversationName ?? '',
      instance.IntrestedInCoreUserId ?? '',
      instance.TypeConversation ?? '',
      instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      instance.Last_msg_id ?? '',
      instance.Last_msg_text ?? '',
      instance.Last_type_msg ?? '',
      instance.Last_timestampe != null ? instance.Last_timestampe!.toIso8601String() : '',
      instance.Status_Del ?? 0,
      instance.Last_Status_Msg ?? 0,
      ldWhoInConverstion,
      instance.MergedId ?? '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(ConversationsModel   instance) {
    List<dynamic> ldWhoInConverstion=[];
    try{
      instance.WhoInConverstion!.forEach((elementWhoInConverstion) {
        ldWhoInConverstion.add(elementWhoInConverstion.toJsonIDAI());
      });
    }catch(exp){
      ldWhoInConverstion=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'pinned' : instance.pinned??false,
      'FromCoreOrAsk':  instance.FromCoreOrAsk ?? '',
      'CoreId':  instance.CoreId ?? '',
      'OwnerCoreUserId':  instance.OwnerCoreUserId ?? '',
      'ConversationName':  instance.ConversationName ?? '',
      'IntrestedInCoreUserId':  instance.IntrestedInCoreUserId ?? '',
      'TypeConversation':  instance.TypeConversation ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'Last_msg_id':  instance.Last_msg_id ?? '',
      'Last_msg_text':  instance.Last_msg_text ?? '',
      'Last_type_msg':  instance.Last_type_msg ?? '',
      'Last_timestampe': instance.Last_timestampe != null ? instance.Last_timestampe!.toIso8601String() : '',
      'Status_Del':  instance.Status_Del ?? 0,
      'Last_Status_Msg':  instance.Last_Status_Msg ?? 0,
      'WhoInConverstion': ldWhoInConverstion,
      'MergedId':  instance.MergedId ?? '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(ConversationsModel   instance) {
    List<dynamic> ldWhoInConverstion=[];
    try{
      instance.WhoInConverstion!.forEach((elementWhoInConverstion) {
        ldWhoInConverstion.add(elementWhoInConverstion.toJsonIDAI());
      });
    }catch(exp){
      ldWhoInConverstion=[];
    }



    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'pinned' : instance.pinned??false,
      'FromCoreOrAsk':  instance.FromCoreOrAsk ?? '',
      'CoreId':  instance.CoreId ?? '',
      'OwnerCoreUserId':  instance.OwnerCoreUserId ?? '',
      'ConversationName':  instance.ConversationName ?? '',
      'IntrestedInCoreUserId':  instance.IntrestedInCoreUserId ?? '',
      'TypeConversation':  instance.TypeConversation ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'Last_msg_id':  instance.Last_msg_id ?? '',
      'Last_msg_text':  instance.Last_msg_text ?? '',
      'Last_type_msg':  instance.Last_type_msg ?? '',
      'Last_timestampe': instance.Last_timestampe != null ? instance.Last_timestampe!.toIso8601String() : '',
      'Status_Del':  instance.Status_Del ?? 0,
      'Last_Status_Msg':  instance.Last_Status_Msg ?? 0,
      'WhoInConverstion': ldWhoInConverstion,
      'MergedId':  instance.MergedId ?? '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(ConversationsModel   instance) {
    List<dynamic> ldWhoInConverstion=[];
    try{
      instance.WhoInConverstion!.forEach((elementWhoInConverstion) {
        ldWhoInConverstion.add(elementWhoInConverstion.toJsonIDAI());
      });
    }catch(exp){
      ldWhoInConverstion=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'pinned' : instance.pinned??false,
      'FromCoreOrAsk':  instance.FromCoreOrAsk ?? '',
      'CoreId':  instance.CoreId ?? '',
      'OwnerCoreUserId':  instance.OwnerCoreUserId ?? '',
      'ConversationName':  instance.ConversationName ?? '',
      'IntrestedInCoreUserId':  instance.IntrestedInCoreUserId ?? '',
      'TypeConversation':  instance.TypeConversation ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'Last_msg_id':  instance.Last_msg_id ?? '',
      'Last_msg_text':  instance.Last_msg_text ?? '',
      'Last_type_msg':  instance.Last_type_msg ?? '',
      'Last_timestampe': instance.Last_timestampe != null ? instance.Last_timestampe!.toIso8601String() : '',
      'Status_Del':  instance.Status_Del ?? 0,
      'Last_Status_Msg':  instance.Last_Status_Msg ?? 0,
      'WhoInConverstion': ldWhoInConverstion,
      'MergedId':  instance.MergedId ?? '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(ConversationsModel   instance) {
    List<dynamic> ldWhoInConverstion=[];
    try{
      instance.WhoInConverstion!.forEach((elementWhoInConverstion) {
        ldWhoInConverstion.add(elementWhoInConverstion.toJsonIDAI());
      });
    }catch(exp){
      ldWhoInConverstion=[];
    }



    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'pinned' : instance.pinned??false,
      'FromCoreOrAsk':  instance.FromCoreOrAsk ?? '',
      'CoreId':  instance.CoreId ?? '',
      'OwnerCoreUserId':  instance.OwnerCoreUserId ?? '',
      'ConversationName':  instance.ConversationName ?? '',
      'IntrestedInCoreUserId':  instance.IntrestedInCoreUserId ?? '',
      'TypeConversation':  instance.TypeConversation ?? '',
      'DateCreated': instance.DateCreated != null ? instance.DateCreated!.toIso8601String() : '',
      'Last_msg_id':  instance.Last_msg_id ?? '',
      'Last_msg_text':  instance.Last_msg_text ?? '',
      'Last_type_msg':  instance.Last_type_msg ?? '',
      'Last_timestampe': instance.Last_timestampe != null ? instance.Last_timestampe!.toIso8601String() : '',
      'Status_Del':  instance.Status_Del ?? 0,
      'Last_Status_Msg':  instance.Last_Status_Msg ?? 0,
      'WhoInConverstion': ldWhoInConverstion,
      'MergedId':  instance.MergedId ?? '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  ConversationsModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;

    // Update the pinned field parsing
    this.pinned = mapData['pinned'] is bool ? mapData['pinned'] : (mapData['pinned'] == 1);


    this.FromCoreOrAsk = mapData['FromCoreOrAsk'] ?? '';
    this.CoreId = mapData['CoreId'] ?? '';
    this.OwnerCoreUserId = mapData['OwnerCoreUserId'] ?? '';
    this.ConversationName = mapData['ConversationName'] ?? '';
    this.IntrestedInCoreUserId = mapData['IntrestedInCoreUserId'] ?? '';
    this.TypeConversation = mapData['TypeConversation'] ?? '';
    this.DateCreated =(mapData['DateCreated'] == null || mapData['DateCreated'] == '' )   ? null : DateTime.parse(mapData['DateCreated']);
    this.Last_msg_id = mapData['Last_msg_id'] ?? '';
    this.Last_msg_text = mapData['Last_msg_text'] ?? '';
    this.Last_type_msg = mapData['Last_type_msg'] ?? '';
    this.Last_timestampe = (mapData['Last_timestampe'] == null || mapData['Last_timestampe'] == '' )? null : DateTime.parse(mapData['Last_timestampe']);
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.Last_Status_Msg = mapData['Last_Status_Msg'] ?? 0;
    try{
      this.WhoInConverstion =[];
      if(mapData['WhoInConverstion']!=null){

        if(mapData['WhoInConverstion'].runtimeType == List<dynamic>)
        {
          //print('not else WhoInConverstion');
          List<dynamic> ld = mapData['WhoInConverstion'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<UserApp>? WhoInConverstiontmp=[];
          lmd.forEach((element) {
            UserApp userapptmp = new UserApp.fromMap(element);
            WhoInConverstiontmp.add(userapptmp);
          });
          this.WhoInConverstion =WhoInConverstiontmp.toList();
        }else{
          print('else WhoInConverstion');
          this.WhoInConverstion =mapData['WhoInConverstion'];
        }

      }else{
        this.WhoInConverstion =[];
      }
    }catch(exp){
      this.WhoInConverstion =[];
    }

    this.MergedId = mapData['MergedId'] ?? '';

  }

  ConversationsModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    // Update the pinned field parsing
    this.pinned = mapData['pinned'] is bool ? mapData['pinned'] : (mapData['pinned'] == 1);

    this.FromCoreOrAsk = mapData['FromCoreOrAsk'] ?? '';
    this.CoreId = mapData['CoreId'] ?? '';
    this.OwnerCoreUserId = mapData['OwnerCoreUserId'] ?? '';
    this.ConversationName = mapData['ConversationName'] ?? '';
    this.IntrestedInCoreUserId = mapData['IntrestedInCoreUserId'] ?? '';
    this.TypeConversation = mapData['TypeConversation'] ?? '';
    this.DateCreated =(mapData['DateCreated'] == null || mapData['DateCreated'] == '' )   ? null : DateTime.parse(mapData['DateCreated']);
    this.Last_msg_id = mapData['Last_msg_id'] ?? '';
    this.Last_msg_text = mapData['Last_msg_text'] ?? '';
    this.Last_type_msg = mapData['Last_type_msg'] ?? '';
    this.Last_timestampe = (mapData['Last_timestampe'] == null || mapData['Last_timestampe'] == '' )? null : DateTime.parse(mapData['Last_timestampe']);
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.Last_Status_Msg = mapData['Last_Status_Msg'] ?? 0;
    try{
      this.WhoInConverstion =[];
      if(mapData['WhoInConverstion']!=null){

        if(mapData['WhoInConverstion'].runtimeType == List<dynamic>)
        {
          //print('not else WhoInConverstion');
          List<dynamic> ld = mapData['WhoInConverstion'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<UserApp>? WhoInConverstiontmp=[];
          lmd.forEach((element) {
            UserApp userapptmp = new UserApp.fromMap(element);
            WhoInConverstiontmp.add(userapptmp);
          });
          this.WhoInConverstion =WhoInConverstiontmp.toList();
        }else{
          print('else WhoInConverstion');
          this.WhoInConverstion =mapData['WhoInConverstion'];
        }

      }else{
        this.WhoInConverstion =[];
      }
    }catch(exp){
      this.WhoInConverstion =[];
    }

    this.MergedId = mapData['MergedId'] ?? '';

  }

  ConversationsModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    this.pinned=mapData['pinned'] ?? false;
    this.FromCoreOrAsk = mapData['FromCoreOrAsk'] ?? '';
    this.CoreId = mapData['CoreId'] ?? '';
    this.OwnerCoreUserId = mapData['OwnerCoreUserId'] ?? '';
    this.ConversationName = mapData['ConversationName'] ?? '';
    this.IntrestedInCoreUserId = mapData['IntrestedInCoreUserId'] ?? '';
    this.TypeConversation = mapData['TypeConversation'] ?? '';
    this.DateCreated =(mapData['DateCreated'] == null || mapData['DateCreated'] == '' )   ? null : DateTime.parse(mapData['DateCreated']);
    this.Last_msg_id = mapData['Last_msg_id'] ?? '';
    this.Last_msg_text = mapData['Last_msg_text'] ?? '';
    this.Last_type_msg = mapData['Last_type_msg'] ?? '';
    this.Last_timestampe = (mapData['Last_timestampe'] == null || mapData['Last_timestampe'] == '' )? null : DateTime.parse(mapData['Last_timestampe']);
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.Last_Status_Msg = mapData['Last_Status_Msg'] ?? 0;
    try{
      this.WhoInConverstion =[];
      if(mapData['WhoInConverstion']!=null){

        if(mapData['WhoInConverstion'].runtimeType == List<dynamic>)
        {
          //print('not else WhoInConverstion');
          List<dynamic> ld = mapData['WhoInConverstion'];

          List<Map<String,dynamic>>? lmd=[];
          ld.forEach((element) {
            if(element !=null ){
              lmd.add(element);
            }
          });
          List<UserApp>? WhoInConverstiontmp=[];
          lmd.forEach((element) {
            UserApp userapptmp = new UserApp.fromMap(element);
            WhoInConverstiontmp.add(userapptmp);
          });
          this.WhoInConverstion =WhoInConverstiontmp.toList();
        }else{
          print('else WhoInConverstion');
          this.WhoInConverstion =mapData['WhoInConverstion'];
        }

      }else{
        this.WhoInConverstion =[];
      }
    }catch(exp){
      this.WhoInConverstion =[];
    }

    this.MergedId = mapData['MergedId'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }


  ConversationsModel.fromMapLight(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;

    // Update the pinned field parsing
    this.pinned = mapData['pinned'] is bool ? mapData['pinned'] : (mapData['pinned'] == 1);


    this.FromCoreOrAsk = mapData['FromCoreOrAsk'] ?? '';
    this.CoreId = mapData['CoreId'] ?? '';
    this.OwnerCoreUserId = mapData['OwnerCoreUserId'] ?? '';
    this.ConversationName = mapData['ConversationName'] ?? '';
    this.IntrestedInCoreUserId = mapData['IntrestedInCoreUserId'] ?? '';
    this.TypeConversation = mapData['TypeConversation'] ?? '';
    this.DateCreated =(mapData['DateCreated'] == null || mapData['DateCreated'] == '' )   ? null : DateTime.parse(mapData['DateCreated']);
    this.Last_msg_id = mapData['Last_msg_id'] ?? '';
    this.Last_msg_text = mapData['Last_msg_text'] ?? '';
    this.Last_type_msg = mapData['Last_type_msg'] ?? '';
    this.Last_timestampe = (mapData['Last_timestampe'] == null || mapData['Last_timestampe'] == '' )? null : DateTime.parse(mapData['Last_timestampe']);
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.Last_Status_Msg = mapData['Last_Status_Msg'] ?? 0;
    // Deserialize the WhoInConverstion JSON string back into a List<UserApp>
    if (mapData['WhoInConverstion'] != null && mapData['WhoInConverstion'].isNotEmpty) {
      List<dynamic> jsonList = jsonDecode(mapData['WhoInConverstion']);
      this.WhoInConverstion = jsonList.map((jsonItem) => UserApp.fromMap(jsonItem)).toList();
    } else {
      this.WhoInConverstion = [];
    }
    // try{
    //   this.WhoInConverstion =[];
    //   if(mapData['WhoInConverstion']!=null){
    //
    //     if(mapData['WhoInConverstion'].runtimeType == List<dynamic>)
    //     {
    //       //print('not else WhoInConverstion');
    //       List<dynamic> ld = mapData['WhoInConverstion'];
    //
    //       List<Map<String,dynamic>>? lmd=[];
    //       ld.forEach((element) {
    //         if(element !=null ){
    //           lmd.add(element);
    //         }
    //       });
    //       List<UserApp>? WhoInConverstiontmp=[];
    //       lmd.forEach((element) {
    //         UserApp userapptmp = new UserApp.fromMap(element);
    //         WhoInConverstiontmp.add(userapptmp);
    //       });
    //       this.WhoInConverstion =WhoInConverstiontmp.toList();
    //     }else{
    //       print('else WhoInConverstion');
    //       this.WhoInConverstion =mapData['WhoInConverstion'];
    //     }
    //
    //   }else{
    //     this.WhoInConverstion =[];
    //   }
    // }catch(exp){
    //   this.WhoInConverstion =[];
    // }

    this.MergedId = mapData['MergedId'] ?? '';

  }

  ConversationsModel.fromMapIDLight(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    int ind1 = int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;
    int ind2 = int.parse(mapData['messageIndex']!=null? mapData['messageIndex'].toString(): "0") ;
    this.Index = ind1>ind2?ind1:ind2;
    // Update the pinned field parsing
    this.pinned = mapData['pinned'] is bool ? mapData['pinned'] : (mapData['pinned'] == 1);

    this.FromCoreOrAsk = mapData['FromCoreOrAsk'] ?? '';
    this.CoreId = mapData['CoreId'] ?? '';
    this.OwnerCoreUserId = mapData['OwnerCoreUserId'] ?? '';
    this.ConversationName = mapData['ConversationName'] ?? '';
    this.IntrestedInCoreUserId = mapData['IntrestedInCoreUserId'] ?? '';
    this.TypeConversation = mapData['TypeConversation'] ?? '';
    this.DateCreated =(mapData['DateCreated'] == null || mapData['DateCreated'] == '' )   ? null : DateTime.parse(mapData['DateCreated']);
    this.Last_msg_id = mapData['Last_msg_id'] ?? '';
    this.Last_msg_text = mapData['Last_msg_text'] ?? '';
    this.Last_type_msg = mapData['Last_type_msg'] ?? '';
    this.Last_timestampe = (mapData['Last_timestampe'] == null || mapData['Last_timestampe'] == '' )? null : DateTime.parse(mapData['Last_timestampe']);
    this.Status_Del = mapData['Status_Del'] ?? 0;
    this.Last_Status_Msg = mapData['Last_Status_Msg'] ?? 0;
    // Deserialize the WhoInConverstion JSON string back into a List<UserApp>
    if (mapData['WhoInConverstion'] != null && mapData['WhoInConverstion'].isNotEmpty) {
      List<dynamic> jsonList = jsonDecode(mapData['WhoInConverstion']);
      this.WhoInConverstion = jsonList.map((jsonItem) => UserApp.fromMap(jsonItem)).toList();
    } else {
      this.WhoInConverstion = [];
    }
    // try{
    //   this.WhoInConverstion =[];
    //   if(mapData['WhoInConverstion']!=null){
    //
    //     if(mapData['WhoInConverstion'].runtimeType == List<dynamic>)
    //     {
    //       //print('not else WhoInConverstion');
    //       List<dynamic> ld = mapData['WhoInConverstion'];
    //
    //       List<Map<String,dynamic>>? lmd=[];
    //       ld.forEach((element) {
    //         if(element !=null ){
    //           lmd.add(element);
    //         }
    //       });
    //       List<UserApp>? WhoInConverstiontmp=[];
    //       lmd.forEach((element) {
    //         UserApp userapptmp = new UserApp.fromMap(element);
    //         WhoInConverstiontmp.add(userapptmp);
    //       });
    //       this.WhoInConverstion =WhoInConverstiontmp.toList();
    //     }else{
    //       print('else WhoInConverstion');
    //       this.WhoInConverstion =mapData['WhoInConverstion'];
    //     }
    //
    //   }else{
    //     this.WhoInConverstion =[];
    //   }
    // }catch(exp){
    //   this.WhoInConverstion =[];
    // }

    this.MergedId = mapData['MergedId'] ?? '';

  }

}
 