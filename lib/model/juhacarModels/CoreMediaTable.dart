import 'dart:io';
import 'dart:typed_data';

import 'MetaDataModel.dart';

class CoreMediaTable {

  CoreMediaTable(
      [
        this.id,
        this.Index,
        this.UserId,
        this.UserName,
        this.UserImg,
        this.StoreId,
        this.StoreName,
        this.StroeLogoImg,
        this.CoreId,
        this.Title,
        this.Description,
        this.MediaPath,
        this.Repeat,
        this.MediaType,
        this.aspectRatio,
        this.ViewerType,
        this.durationMedia,
        this.widthMedia,
        this.heightMedia,
        this.DateUpload,
        this.DateReleas,
        this.DateExpired,
        this.Status_Show,
        this.Number_Views,
        this.Number_Like,
        this.sizeMedia,
        this.isCopy,

      ]);

  String? id;
  int? Index;
  String? UserId;
  String? UserName;
  MetaDataModel? UserImg;
  String? StoreId;
  String? StoreName;
  MetaDataModel? StroeLogoImg;
  String? CoreId;
  String? Title;
  String? Description;
  MetaDataModel? MediaPath;
  int? Repeat;
  String? MediaType;
  double? aspectRatio;
  String? ViewerType;
  int? durationMedia;
  int? widthMedia;
  int? heightMedia;
  DateTime? DateUpload;
  DateTime? DateReleas;
  DateTime? DateExpired;
  String? Status_Show;
  int? Number_Views;
  int? Number_Like;
  double? sizeMedia;
  int? isCopy;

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
    return 'CoreMediaTable';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  UserIdFN () {
    return  'UserId' ;
  }
  static String  UserNameFN () {
    return  'UserName' ;
  }
  static String  UserImgFN () {
    return  'UserImg' ;
  }
  static String  StoreIdFN () {
    return  'StoreId' ;
  }
  static String  StoreNameFN () {
    return  'StoreName' ;
  }
  static String  StroeLogoImgFN () {
    return  'StroeLogoImg' ;
  }
  static String  CoreIdFN () {
    return  'CoreId' ;
  }
  static String  TitleFN () {
    return  'Title' ;
  }
  static String  DescriptionFN () {
    return  'Description' ;
  }
  static String  MediaPathFN () {
    return  'MediaPath' ;
  }
  static String  RepeatFN () {
    return  'Repeat' ;
  }
  static String  MediaTypeFN () {
    return  'MediaType' ;
  }
  static String  aspectRatioFN () {
    return  'aspectRatio' ;
  }
  static String  ViewerTypeFN () {
    return  'ViewerType' ;
  }
  static String  durationMediaFN () {
    return  'durationMedia' ;
  }
  static String  widthMediaFN () {
    return  'widthMedia' ;
  }
  static String  heightMediaFN () {
    return  'heightMedia' ;
  }
  static String  DateUploadFN () {
    return  'DateUpload' ;
  }
  static String  DateReleasFN () {
    return  'DateReleas' ;
  }
  static String  DateExpiredFN () {
    return  'DateExpired' ;
  }
  static String  Status_ShowFN () {
    return  'Status_Show' ;
  }
  static String  Number_ViewsFN () {
    return  'Number_Views' ;
  }
  static String  Number_LikeFN () {
    return  'Number_Like' ;
  }
  static String  sizeMediaFN () {
    return  'sizeMedia' ;
  }
  static String  isCopyFN () {
    return  'isCopy' ;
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


      case 'UserId':
        {
          this.UserId = dynVal;
          break;
        }


      case 'UserName':
        {
          this.UserName = dynVal;
          break;
        }


      case 'UserImg':
        {
          this.UserImg = dynVal;
          break;
        }


      case 'StoreId':
        {
          this.StoreId = dynVal;
          break;
        }


      case 'StoreName':
        {
          this.StoreName = dynVal;
          break;
        }


      case 'StroeLogoImg':
        {
          this.StroeLogoImg = dynVal;
          break;
        }


      case 'CoreId':
        {
          this.CoreId = dynVal;
          break;
        }


      case 'Title':
        {
          this.Title = dynVal;
          break;
        }


      case 'Description':
        {
          this.Description = dynVal;
          break;
        }


      case 'MediaPath':
        {
          this.MediaPath = dynVal;
          break;
        }


      case 'Repeat':
        {
          this.Repeat = dynVal;
          break;
        }


      case 'MediaType':
        {
          this.MediaType = dynVal;
          break;
        }


      case 'aspectRatio':
        {
          this.aspectRatio = dynVal;
          break;
        }


      case 'ViewerType':
        {
          this.ViewerType = dynVal;
          break;
        }


      case 'durationMedia':
        {
          this.durationMedia = dynVal;
          break;
        }


      case 'widthMedia':
        {
          this.widthMedia = dynVal;
          break;
        }


      case 'heightMedia':
        {
          this.heightMedia = dynVal;
          break;
        }


      case 'DateUpload':
        {
          this.DateUpload = dynVal;
          break;
        }


      case 'DateReleas':
        {
          this.DateReleas = dynVal;
          break;
        }


      case 'DateExpired':
        {
          this.DateExpired = dynVal;
          break;
        }


      case 'Status_Show':
        {
          this.Status_Show = dynVal;
          break;
        }


      case 'Number_Views':
        {
          this.Number_Views = dynVal;
          break;
        }


      case 'Number_Like':
        {
          this.Number_Like = dynVal;
          break;
        }


      case 'sizeMedia':
        {
          this.sizeMedia = dynVal;
          break;
        }


      case 'isCopy':
        {
          this.isCopy = dynVal;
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


      case 'UserId':
        {
          return this.UserId;
        }


      case 'UserName':
        {
          return this.UserName;
        }


      case 'UserImg':
        {
          return this.UserImg;
        }


      case 'StoreId':
        {
          return this.StoreId;
        }


      case 'StoreName':
        {
          return this.StoreName;
        }


      case 'StroeLogoImg':
        {
          return this.StroeLogoImg;
        }


      case 'CoreId':
        {
          return this.CoreId;
        }


      case 'Title':
        {
          return this.Title;
        }


      case 'Description':
        {
          return this.Description;
        }


      case 'MediaPath':
        {
          return this.MediaPath;
        }


      case 'Repeat':
        {
          return this.Repeat;
        }


      case 'MediaType':
        {
          return this.MediaType;
        }


      case 'aspectRatio':
        {
          return this.aspectRatio;
        }


      case 'ViewerType':
        {
          return this.ViewerType;
        }


      case 'durationMedia':
        {
          return this.durationMedia;
        }


      case 'widthMedia':
        {
          return this.widthMedia;
        }


      case 'heightMedia':
        {
          return this.heightMedia;
        }


      case 'DateUpload':
        {
          return this.DateUpload;
        }


      case 'DateReleas':
        {
          return this.DateReleas;
        }


      case 'DateExpired':
        {
          return this.DateExpired;
        }


      case 'Status_Show':
        {
          return this.Status_Show;
        }


      case 'Number_Views':
        {
          return this.Number_Views;
        }


      case 'Number_Like':
        {
          return this.Number_Like;
        }


      case 'sizeMedia':
        {
          return this.sizeMedia;
        }


      case 'isCopy':
        {
          return this.isCopy;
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
                return '#';
              }


            case 'UserId':
              {
                return 'User Info';
              }


            case 'UserName':
              {
                return 'User Info';
              }


            case 'UserImg':
              {
                return 'UserImg';
              }


            case 'StoreId':
              {
                return 'Store';
              }


            case 'StoreName':
              {
                return 'Store';
              }


            case 'StroeLogoImg':
              {
                return 'Store logo';
              }


            case 'CoreId':
              {
                return 'CoreId';
              }


            case 'Title':
              {
                return 'Title';
              }


            case 'Description':
              {
                return 'Description';
              }


            case 'MediaPath':
              {
                return '';
              }


            case 'Repeat':
              {
                return '';
              }


            case 'MediaType':
              {
                return '';
              }


            case 'aspectRatio':
              {
                return 'aspectRatio';
              }


            case 'ViewerType':
              {
                return '';
              }


            case 'durationMedia':
              {
                return '';
              }


            case 'widthMedia':
              {
                return '';
              }


            case 'heightMedia':
              {
                return '';
              }


            case 'DateUpload':
              {
                return '';
              }


            case 'DateReleas':
              {
                return '';
              }


            case 'DateExpired':
              {
                return '';
              }


            case 'Status_Show':
              {
                return '';
              }


            case 'Number_Views':
              {
                return '';
              }


            case 'Number_Like':
              {
                return '';
              }


            case 'sizeMedia':
              {
                return '';
              }


            case 'isCopy':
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
                return '#';
              }


            case 'UserId':
              {
                return 'User Info';
              }


            case 'UserName':
              {
                return 'User Info';
              }


            case 'UserImg':
              {
                return 'UserImg';
              }


            case 'StoreId':
              {
                return 'Store';
              }


            case 'StoreName':
              {
                return 'Store';
              }


            case 'StroeLogoImg':
              {
                return 'Store logo';
              }


            case 'CoreId':
              {
                return 'CoreId';
              }


            case 'Title':
              {
                return 'Title';
              }


            case 'Description':
              {
                return 'Description';
              }


            case 'MediaPath':
              {
                return '';
              }


            case 'Repeat':
              {
                return '';
              }


            case 'MediaType':
              {
                return '';
              }


            case 'aspectRatio':
              {
                return 'aspectRatio';
              }


            case 'ViewerType':
              {
                return '';
              }


            case 'durationMedia':
              {
                return '';
              }


            case 'widthMedia':
              {
                return '';
              }


            case 'heightMedia':
              {
                return '';
              }


            case 'DateUpload':
              {
                return '';
              }


            case 'DateReleas':
              {
                return '';
              }


            case 'DateExpired':
              {
                return '';
              }


            case 'Status_Show':
              {
                return '';
              }


            case 'Number_Views':
              {
                return '';
              }


            case 'Number_Like':
              {
                return '';
              }


            case 'sizeMedia':
              {
                return '';
              }


            case 'isCopy':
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
                return '#';
              }


            case 'UserId':
              {
                return 'User Info';
              }


            case 'UserName':
              {
                return 'User Info';
              }


            case 'UserImg':
              {
                return 'UserImg';
              }


            case 'StoreId':
              {
                return 'Store';
              }


            case 'StoreName':
              {
                return 'Store';
              }


            case 'StroeLogoImg':
              {
                return 'Store logo';
              }


            case 'CoreId':
              {
                return 'CoreId';
              }


            case 'Title':
              {
                return 'Title';
              }


            case 'Description':
              {
                return 'Description';
              }


            case 'MediaPath':
              {
                return '';
              }


            case 'Repeat':
              {
                return '';
              }


            case 'MediaType':
              {
                return '';
              }


            case 'aspectRatio':
              {
                return 'aspectRatio';
              }


            case 'ViewerType':
              {
                return '';
              }


            case 'durationMedia':
              {
                return '';
              }


            case 'widthMedia':
              {
                return '';
              }


            case 'heightMedia':
              {
                return '';
              }


            case 'DateUpload':
              {
                return '';
              }


            case 'DateReleas':
              {
                return '';
              }


            case 'DateExpired':
              {
                return '';
              }


            case 'Status_Show':
              {
                return '';
              }


            case 'Number_Views':
              {
                return '';
              }


            case 'Number_Like':
              {
                return '';
              }


            case 'sizeMedia':
              {
                return '';
              }


            case 'isCopy':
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
      'UserId',
      'UserName',
      'UserImg',
      'StoreId',
      'StoreName',
      'StroeLogoImg',
      'CoreId',
      'Title',
      'Description',
      'MediaPath',
      'Repeat',
      'MediaType',
      'aspectRatio',
      'ViewerType',
      'durationMedia',
      'widthMedia',
      'heightMedia',
      'DateUpload',
      'DateReleas',
      'DateExpired',
      'Status_Show',
      'Number_Views',
      'Number_Like',
      'sizeMedia',
      'isCopy',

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
      'UserId': '',
      'UserName': '',
      'UserImg':null,
      'StoreId': '',
      'StoreName': '',
      'StroeLogoImg':null,
      'CoreId': '',
      'Title': '',
      'Description': '',
      'MediaPath':null,
      'Repeat': 0,
      'MediaType': '',
      'aspectRatio':0.0,
      'ViewerType': '',
      'durationMedia': 0,
      'widthMedia': 0,
      'heightMedia': 0,
      'DateUpload': DateTime.now().toIso8601String(),
      'DateReleas': DateTime.now().toIso8601String(),
      'DateExpired': DateTime.now().toIso8601String(),
      'Status_Show': '',
      'Number_Views': 0,
      'Number_Like': 0,
      'sizeMedia':0.0,
      'isCopy': 0,

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(CoreMediaTable instance) {

    Map<String,dynamic>? UserImgtmp= null;
    try{
      UserImgtmp = instance.UserImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? MediaPathtmp= null;
    try{
      MediaPathtmp = instance.MediaPath!.toJsonID();
    }catch(exp){

    }

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.UserId ?? '',
      instance.UserName ?? '',
      UserImgtmp,
      instance.StoreId ?? '',
      instance.StoreName ?? '',
      StroeLogoImgtmp,
      instance.CoreId ?? '',
      instance.Title ?? '',
      instance.Description ?? '',
      MediaPathtmp,
      instance.Repeat ?? 0,
      instance.MediaType ?? '',
      instance.aspectRatio ?? 0.0,
      instance.ViewerType ?? '',
      instance.durationMedia ?? 0,
      instance.widthMedia ?? 0,
      instance.heightMedia ?? 0,
      instance.DateUpload != null ? instance.DateUpload!.toIso8601String() : '',
      instance.DateReleas != null ? instance.DateReleas!.toIso8601String() : '',
      instance.DateExpired != null ? instance.DateExpired!.toIso8601String() : '',
      instance.Status_Show ?? '',
      instance.Number_Views ?? 0,
      instance.Number_Like ?? 0,
      instance.sizeMedia ?? 0.0,
      instance.isCopy ?? 0,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(CoreMediaTable   instance) {

    Map<String,dynamic>? UserImgtmp= null;
    try{
      UserImgtmp = instance.UserImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? MediaPathtmp= null;
    try{
      MediaPathtmp = instance.MediaPath!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'UserName':  instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId':  instance.StoreId ?? '',
      'StoreName':  instance.StoreName ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'Title':  instance.Title ?? '',
      'Description':  instance.Description ?? '',
      'MediaPath': MediaPathtmp,
      'Repeat':  instance.Repeat ?? 0,
      'MediaType':  instance.MediaType ?? '',
      'aspectRatio':  instance.aspectRatio ?? 0.0,
      'ViewerType':  instance.ViewerType ?? '',
      'durationMedia':  instance.durationMedia ?? 0,
      'widthMedia':  instance.widthMedia ?? 0,
      'heightMedia':  instance.heightMedia ?? 0,
      'DateUpload': instance.DateUpload != null ? instance.DateUpload!.toIso8601String() : '',
      'DateReleas': instance.DateReleas != null ? instance.DateReleas!.toIso8601String() : '',
      'DateExpired': instance.DateExpired != null ? instance.DateExpired!.toIso8601String() : '',
      'Status_Show':  instance.Status_Show ?? '',
      'Number_Views':  instance.Number_Views ?? 0,
      'Number_Like':  instance.Number_Like ?? 0,
      'sizeMedia':  instance.sizeMedia ?? 0.0,
      'isCopy':  instance.isCopy ?? 0,

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(CoreMediaTable   instance) {

    Map<String,dynamic>? UserImgtmp= null;
    try{
      UserImgtmp = instance.UserImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? MediaPathtmp= null;
    try{
      MediaPathtmp = instance.MediaPath!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'UserName':  instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId':  instance.StoreId ?? '',
      'StoreName':  instance.StoreName ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'Title':  instance.Title ?? '',
      'Description':  instance.Description ?? '',
      'MediaPath': MediaPathtmp,
      'Repeat':  instance.Repeat ?? 0,
      'MediaType':  instance.MediaType ?? '',
      'aspectRatio':  instance.aspectRatio ?? 0.0,
      'ViewerType':  instance.ViewerType ?? '',
      'durationMedia':  instance.durationMedia ?? 0,
      'widthMedia':  instance.widthMedia ?? 0,
      'heightMedia':  instance.heightMedia ?? 0,
      'DateUpload': instance.DateUpload != null ? instance.DateUpload!.toIso8601String() : '',
      'DateReleas': instance.DateReleas != null ? instance.DateReleas!.toIso8601String() : '',
      'DateExpired': instance.DateExpired != null ? instance.DateExpired!.toIso8601String() : '',
      'Status_Show':  instance.Status_Show ?? '',
      'Number_Views':  instance.Number_Views ?? 0,
      'Number_Like':  instance.Number_Like ?? 0,
      'sizeMedia':  instance.sizeMedia ?? 0.0,
      'isCopy':  instance.isCopy ?? 0,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(CoreMediaTable   instance) {

    Map<String,dynamic>? UserImgtmp= null;
    try{
      UserImgtmp = instance.UserImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? MediaPathtmp= null;
    try{
      MediaPathtmp = instance.MediaPath!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'UserName':  instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId':  instance.StoreId ?? '',
      'StoreName':  instance.StoreName ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'Title':  instance.Title ?? '',
      'Description':  instance.Description ?? '',
      'MediaPath': MediaPathtmp,
      'Repeat':  instance.Repeat ?? 0,
      'MediaType':  instance.MediaType ?? '',
      'aspectRatio':  instance.aspectRatio ?? 0.0,
      'ViewerType':  instance.ViewerType ?? '',
      'durationMedia':  instance.durationMedia ?? 0,
      'widthMedia':  instance.widthMedia ?? 0,
      'heightMedia':  instance.heightMedia ?? 0,
      'DateUpload': instance.DateUpload != null ? instance.DateUpload!.toIso8601String() : '',
      'DateReleas': instance.DateReleas != null ? instance.DateReleas!.toIso8601String() : '',
      'DateExpired': instance.DateExpired != null ? instance.DateExpired!.toIso8601String() : '',
      'Status_Show':  instance.Status_Show ?? '',
      'Number_Views':  instance.Number_Views ?? 0,
      'Number_Like':  instance.Number_Like ?? 0,
      'sizeMedia':  instance.sizeMedia ?? 0.0,
      'isCopy':  instance.isCopy ?? 0,

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(CoreMediaTable   instance) {

    Map<String,dynamic>? UserImgtmp= null;
    try{
      UserImgtmp = instance.UserImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StroeLogoImgtmp= null;
    try{
      StroeLogoImgtmp = instance.StroeLogoImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? MediaPathtmp= null;
    try{
      MediaPathtmp = instance.MediaPath!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'UserName':  instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId':  instance.StoreId ?? '',
      'StoreName':  instance.StoreName ?? '',
      'StroeLogoImg': StroeLogoImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'Title':  instance.Title ?? '',
      'Description':  instance.Description ?? '',
      'MediaPath': MediaPathtmp,
      'Repeat':  instance.Repeat ?? 0,
      'MediaType':  instance.MediaType ?? '',
      'aspectRatio':  instance.aspectRatio ?? 0.0,
      'ViewerType':  instance.ViewerType ?? '',
      'durationMedia':  instance.durationMedia ?? 0,
      'widthMedia':  instance.widthMedia ?? 0,
      'heightMedia':  instance.heightMedia ?? 0,
      'DateUpload': instance.DateUpload != null ? instance.DateUpload!.toIso8601String() : '',
      'DateReleas': instance.DateReleas != null ? instance.DateReleas!.toIso8601String() : '',
      'DateExpired': instance.DateExpired != null ? instance.DateExpired!.toIso8601String() : '',
      'Status_Show':  instance.Status_Show ?? '',
      'Number_Views':  instance.Number_Views ?? 0,
      'Number_Like':  instance.Number_Like ?? 0,
      'sizeMedia':  instance.sizeMedia ?? 0.0,
      'isCopy':  instance.isCopy ?? 0,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  CoreMediaTable.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.UserName = mapData['UserName'] ?? '';
    this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreName = mapData['StoreName'] ?? '';
    this.StroeLogoImg = (mapData['StroeLogoImg'] != null  && mapData['StroeLogoImg'] !='')?MetaDataModel.fromMap(mapData['StroeLogoImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Title = mapData['Title'] ?? '';
    this.Description = mapData['Description'] ?? '';
    this.MediaPath = (mapData['MediaPath'] != null  && mapData['MediaPath'] !='')?MetaDataModel.fromMap(mapData['MediaPath']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.Repeat = mapData['Repeat'] ?? 0;
    this.MediaType = mapData['MediaType'] ?? '';
    this.aspectRatio = double.parse(mapData['aspectRatio']!=null? mapData['aspectRatio'].toString():"0.0");
    this.ViewerType = mapData['ViewerType'] ?? '';
    this.durationMedia = mapData['durationMedia'] ?? 0;
    this.widthMedia = mapData['widthMedia'] ?? 0;
    this.heightMedia = mapData['heightMedia'] ?? 0;
    this.DateUpload = mapData['DateUpload'] == null ? null : DateTime.parse(mapData['DateUpload']);
    this.DateReleas = mapData['DateReleas'] == null ? null : DateTime.parse(mapData['DateReleas']);
    this.DateExpired = mapData['DateExpired'] == null ? null : DateTime.parse(mapData['DateExpired']);
    this.Status_Show = mapData['Status_Show'] ?? '';
    this.Number_Views = mapData['Number_Views'] ?? 0;
    this.Number_Like = mapData['Number_Like'] ?? 0;
    this.sizeMedia = double.parse(mapData['sizeMedia']!=null? mapData['sizeMedia'].toString():"0.0");
    this.isCopy = mapData['isCopy'] ?? 0;

  }

  CoreMediaTable.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.UserName = mapData['UserName'] ?? '';
    this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreName = mapData['StoreName'] ?? '';
    this.StroeLogoImg = (mapData['StroeLogoImg'] != null  && mapData['StroeLogoImg'] !='')?MetaDataModel.fromMap(mapData['StroeLogoImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Title = mapData['Title'] ?? '';
    this.Description = mapData['Description'] ?? '';
    this.MediaPath = (mapData['MediaPath'] != null  && mapData['MediaPath'] !='')?MetaDataModel.fromMap(mapData['MediaPath']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.Repeat = mapData['Repeat'] ?? 0;
    this.MediaType = mapData['MediaType'] ?? '';
    this.aspectRatio = double.parse(mapData['aspectRatio']!=null? mapData['aspectRatio'].toString():"0.0");
    this.ViewerType = mapData['ViewerType'] ?? '';
    this.durationMedia = mapData['durationMedia'] ?? 0;
    this.widthMedia = mapData['widthMedia'] ?? 0;
    this.heightMedia = mapData['heightMedia'] ?? 0;
    this.DateUpload = mapData['DateUpload'] == null ? null : DateTime.parse(mapData['DateUpload']);
    this.DateReleas = mapData['DateReleas'] == null ? null : DateTime.parse(mapData['DateReleas']);
    this.DateExpired = mapData['DateExpired'] == null ? null : DateTime.parse(mapData['DateExpired']);
    this.Status_Show = mapData['Status_Show'] ?? '';
    this.Number_Views = mapData['Number_Views'] ?? 0;
    this.Number_Like = mapData['Number_Like'] ?? 0;
    this.sizeMedia = double.parse(mapData['sizeMedia']!=null? mapData['sizeMedia'].toString():"0.0");
    this.isCopy = mapData['isCopy'] ?? 0;

  }

  CoreMediaTable.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.UserName = mapData['UserName'] ?? '';
    this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreName = mapData['StoreName'] ?? '';
    this.StroeLogoImg = (mapData['StroeLogoImg'] != null  && mapData['StroeLogoImg'] !='')?MetaDataModel.fromMap(mapData['StroeLogoImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CoreId = mapData['CoreId'] ?? '';
    this.Title = mapData['Title'] ?? '';
    this.Description = mapData['Description'] ?? '';
    this.MediaPath = (mapData['MediaPath'] != null  && mapData['MediaPath'] !='')?MetaDataModel.fromMap(mapData['MediaPath']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.Repeat = mapData['Repeat'] ?? 0;
    this.MediaType = mapData['MediaType'] ?? '';
    this.aspectRatio = double.parse(mapData['aspectRatio']!=null? mapData['aspectRatio'].toString():"0.0");
    this.ViewerType = mapData['ViewerType'] ?? '';
    this.durationMedia = mapData['durationMedia'] ?? 0;
    this.widthMedia = mapData['widthMedia'] ?? 0;
    this.heightMedia = mapData['heightMedia'] ?? 0;
    this.DateUpload = mapData['DateUpload'] == null ? null : DateTime.parse(mapData['DateUpload']);
    this.DateReleas = mapData['DateReleas'] == null ? null : DateTime.parse(mapData['DateReleas']);
    this.DateExpired = mapData['DateExpired'] == null ? null : DateTime.parse(mapData['DateExpired']);
    this.Status_Show = mapData['Status_Show'] ?? '';
    this.Number_Views = mapData['Number_Views'] ?? 0;
    this.Number_Like = mapData['Number_Like'] ?? 0;
    this.sizeMedia = double.parse(mapData['sizeMedia']!=null? mapData['sizeMedia'].toString():"0.0");
    this.isCopy = mapData['isCopy'] ?? 0;

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
