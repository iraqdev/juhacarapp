import 'dart:io';
import 'dart:typed_data';

import 'MetaDataModel.dart';

class BannerItemModel {

  BannerItemModel(
      [
        this.id,
        this.Index,
        this.widthMedia,
        this.BannerMedia,
        this.BackgroundColor,
        this.bottomMedia,
        this.topMedia,
        this.rightMedia,
        this.hieghtMedia,
        this.leftMedia,
        this.TitleBanner,
        this.DescBanner,
        this.TitleColor,
        this.BtnColor,
        this.BtnTitle,
        this.BtnNavigation,
        this.StatusShow,
        this.DataRealse,
        this.Version,
        this.DateExpire,
        this.StoreId,
        this.StoreTitle,
        this.StoreImg,
        this.CoreId,
        this.ForWhere,
        this.DurationsLimited,
        this.FullMedia,
        this.StickyMedia,

      ]);

  String? id;
  int? Index;
  double? widthMedia;
  MetaDataModel? BannerMedia;
  String? BackgroundColor;
  double? bottomMedia;
  double? topMedia;
  double? rightMedia;
  double? hieghtMedia;
  double? leftMedia;
  String? TitleBanner;
  String? DescBanner;
  String? TitleColor;
  String? BtnColor;
  String? BtnTitle;
  String? BtnNavigation;
  int? StatusShow;
  DateTime? DataRealse;
  String? Version;
  DateTime? DateExpire;
  String? StoreId;
  String? StoreTitle;
  MetaDataModel? StoreImg;
  String? CoreId;
  String? ForWhere;
  int? DurationsLimited;
  MetaDataModel? FullMedia;
  MetaDataModel? StickyMedia;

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
    return 'BannerItemModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  widthMediaFN () {
    return  'widthMedia' ;
  }
  static String  BannerMediaFN () {
    return  'BannerMedia' ;
  }
  static String  BackgroundColorFN () {
    return  'BackgroundColor' ;
  }
  static String  bottomMediaFN () {
    return  'bottomMedia' ;
  }
  static String  topMediaFN () {
    return  'topMedia' ;
  }
  static String  rightMediaFN () {
    return  'rightMedia' ;
  }
  static String  hieghtMediaFN () {
    return  'hieghtMedia' ;
  }
  static String  leftMediaFN () {
    return  'leftMedia' ;
  }
  static String  TitleBannerFN () {
    return  'TitleBanner' ;
  }
  static String  DescBannerFN () {
    return  'DescBanner' ;
  }
  static String  TitleColorFN () {
    return  'TitleColor' ;
  }
  static String  BtnColorFN () {
    return  'BtnColor' ;
  }
  static String  BtnTitleFN () {
    return  'BtnTitle' ;
  }
  static String  BtnNavigationFN () {
    return  'BtnNavigation' ;
  }
  static String  StatusShowFN () {
    return  'StatusShow' ;
  }
  static String  DataRealseFN () {
    return  'DataRealse' ;
  }
  static String  VersionFN () {
    return  'Version' ;
  }
  static String  DateExpireFN () {
    return  'DateExpire' ;
  }
  static String  StoreIdFN () {
    return  'StoreId' ;
  }
  static String  StoreTitleFN () {
    return  'StoreTitle' ;
  }
  static String  StoreImgFN () {
    return  'StoreImg' ;
  }
  static String  CoreIdFN () {
    return  'CoreId' ;
  }
  static String  ForWhereFN () {
    return  'ForWhere' ;
  }
  static String  DurationsLimitedFN () {
    return  'DurationsLimited' ;
  }
  static String  FullMediaFN () {
    return  'FullMedia' ;
  }
  static String  StickyMediaFN () {
    return  'StickyMedia' ;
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


      case 'widthMedia':
        {
          this.widthMedia = dynVal;
          break;
        }


      case 'BannerMedia':
        {
          this.BannerMedia = dynVal;
          break;
        }


      case 'BackgroundColor':
        {
          this.BackgroundColor = dynVal;
          break;
        }


      case 'bottomMedia':
        {
          this.bottomMedia = dynVal;
          break;
        }


      case 'topMedia':
        {
          this.topMedia = dynVal;
          break;
        }


      case 'rightMedia':
        {
          this.rightMedia = dynVal;
          break;
        }


      case 'hieghtMedia':
        {
          this.hieghtMedia = dynVal;
          break;
        }


      case 'leftMedia':
        {
          this.leftMedia = dynVal;
          break;
        }


      case 'TitleBanner':
        {
          this.TitleBanner = dynVal;
          break;
        }


      case 'DescBanner':
        {
          this.DescBanner = dynVal;
          break;
        }


      case 'TitleColor':
        {
          this.TitleColor = dynVal;
          break;
        }


      case 'BtnColor':
        {
          this.BtnColor = dynVal;
          break;
        }


      case 'BtnTitle':
        {
          this.BtnTitle = dynVal;
          break;
        }


      case 'BtnNavigation':
        {
          this.BtnNavigation = dynVal;
          break;
        }


      case 'StatusShow':
        {
          this.StatusShow = dynVal;
          break;
        }


      case 'DataRealse':
        {
          this.DataRealse = dynVal;
          break;
        }


      case 'Version':
        {
          this.Version = dynVal;
          break;
        }


      case 'DateExpire':
        {
          this.DateExpire = dynVal;
          break;
        }


      case 'StoreId':
        {
          this.StoreId = dynVal;
          break;
        }


      case 'StoreTitle':
        {
          this.StoreTitle = dynVal;
          break;
        }


      case 'StoreImg':
        {
          this.StoreImg = dynVal;
          break;
        }


      case 'CoreId':
        {
          this.CoreId = dynVal;
          break;
        }


      case 'ForWhere':
        {
          this.ForWhere = dynVal;
          break;
        }


      case 'DurationsLimited':
        {
          this.DurationsLimited = dynVal;
          break;
        }


      case 'FullMedia':
        {
          this.FullMedia = dynVal;
          break;
        }


      case 'StickyMedia':
        {
          this.StickyMedia = dynVal;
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


      case 'widthMedia':
        {
          return this.widthMedia;
        }


      case 'BannerMedia':
        {
          return this.BannerMedia;
        }


      case 'BackgroundColor':
        {
          return this.BackgroundColor;
        }


      case 'bottomMedia':
        {
          return this.bottomMedia;
        }


      case 'topMedia':
        {
          return this.topMedia;
        }


      case 'rightMedia':
        {
          return this.rightMedia;
        }


      case 'hieghtMedia':
        {
          return this.hieghtMedia;
        }


      case 'leftMedia':
        {
          return this.leftMedia;
        }


      case 'TitleBanner':
        {
          return this.TitleBanner;
        }


      case 'DescBanner':
        {
          return this.DescBanner;
        }


      case 'TitleColor':
        {
          return this.TitleColor;
        }


      case 'BtnColor':
        {
          return this.BtnColor;
        }


      case 'BtnTitle':
        {
          return this.BtnTitle;
        }


      case 'BtnNavigation':
        {
          return this.BtnNavigation;
        }


      case 'StatusShow':
        {
          return this.StatusShow;
        }


      case 'DataRealse':
        {
          return this.DataRealse;
        }


      case 'Version':
        {
          return this.Version;
        }


      case 'DateExpire':
        {
          return this.DateExpire;
        }


      case 'StoreId':
        {
          return this.StoreId;
        }


      case 'StoreTitle':
        {
          return this.StoreTitle;
        }


      case 'StoreImg':
        {
          return this.StoreImg;
        }


      case 'CoreId':
        {
          return this.CoreId;
        }


      case 'ForWhere':
        {
          return this.ForWhere;
        }


      case 'DurationsLimited':
        {
          return this.DurationsLimited;
        }


      case 'FullMedia':
        {
          return this.FullMedia;
        }


      case 'StickyMedia':
        {
          return this.StickyMedia;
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


            case 'widthMedia':
              {
                return '';
              }


            case 'BannerMedia':
              {
                return 'media';
              }


            case 'BackgroundColor':
              {
                return '';
              }


            case 'bottomMedia':
              {
                return '';
              }


            case 'topMedia':
              {
                return '';
              }


            case 'rightMedia':
              {
                return '';
              }


            case 'hieghtMedia':
              {
                return '';
              }


            case 'leftMedia':
              {
                return '';
              }


            case 'TitleBanner':
              {
                return '';
              }


            case 'DescBanner':
              {
                return '';
              }


            case 'TitleColor':
              {
                return '';
              }


            case 'BtnColor':
              {
                return '';
              }


            case 'BtnTitle':
              {
                return '';
              }


            case 'BtnNavigation':
              {
                return '';
              }


            case 'StatusShow':
              {
                return '';
              }


            case 'DataRealse':
              {
                return '';
              }


            case 'Version':
              {
                return '';
              }


            case 'DateExpire':
              {
                return '';
              }


            case 'StoreId':
              {
                return '';
              }


            case 'StoreTitle':
              {
                return '';
              }


            case 'StoreImg':
              {
                return '';
              }


            case 'CoreId':
              {
                return '';
              }


            case 'ForWhere':
              {
                return '';
              }


            case 'DurationsLimited':
              {
                return '';
              }


            case 'FullMedia':
              {
                return '';
              }


            case 'StickyMedia':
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


            case 'widthMedia':
              {
                return '';
              }


            case 'BannerMedia':
              {
                return 'media';
              }


            case 'BackgroundColor':
              {
                return '';
              }


            case 'bottomMedia':
              {
                return '';
              }


            case 'topMedia':
              {
                return '';
              }


            case 'rightMedia':
              {
                return '';
              }


            case 'hieghtMedia':
              {
                return '';
              }


            case 'leftMedia':
              {
                return '';
              }


            case 'TitleBanner':
              {
                return '';
              }


            case 'DescBanner':
              {
                return '';
              }


            case 'TitleColor':
              {
                return '';
              }


            case 'BtnColor':
              {
                return '';
              }


            case 'BtnTitle':
              {
                return '';
              }


            case 'BtnNavigation':
              {
                return '';
              }


            case 'StatusShow':
              {
                return '';
              }


            case 'DataRealse':
              {
                return '';
              }


            case 'Version':
              {
                return '';
              }


            case 'DateExpire':
              {
                return '';
              }


            case 'StoreId':
              {
                return '';
              }


            case 'StoreTitle':
              {
                return '';
              }


            case 'StoreImg':
              {
                return '';
              }


            case 'CoreId':
              {
                return '';
              }


            case 'ForWhere':
              {
                return '';
              }


            case 'DurationsLimited':
              {
                return '';
              }


            case 'FullMedia':
              {
                return '';
              }


            case 'StickyMedia':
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


            case 'widthMedia':
              {
                return '';
              }


            case 'BannerMedia':
              {
                return 'media';
              }


            case 'BackgroundColor':
              {
                return '';
              }


            case 'bottomMedia':
              {
                return '';
              }


            case 'topMedia':
              {
                return '';
              }


            case 'rightMedia':
              {
                return '';
              }


            case 'hieghtMedia':
              {
                return '';
              }


            case 'leftMedia':
              {
                return '';
              }


            case 'TitleBanner':
              {
                return '';
              }


            case 'DescBanner':
              {
                return '';
              }


            case 'TitleColor':
              {
                return '';
              }


            case 'BtnColor':
              {
                return '';
              }


            case 'BtnTitle':
              {
                return '';
              }


            case 'BtnNavigation':
              {
                return '';
              }


            case 'StatusShow':
              {
                return '';
              }


            case 'DataRealse':
              {
                return '';
              }


            case 'Version':
              {
                return '';
              }


            case 'DateExpire':
              {
                return '';
              }


            case 'StoreId':
              {
                return '';
              }


            case 'StoreTitle':
              {
                return '';
              }


            case 'StoreImg':
              {
                return '';
              }


            case 'CoreId':
              {
                return '';
              }


            case 'ForWhere':
              {
                return '';
              }


            case 'DurationsLimited':
              {
                return '';
              }


            case 'FullMedia':
              {
                return '';
              }


            case 'StickyMedia':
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
      'widthMedia',
      'BannerMedia',
      'BackgroundColor',
      'bottomMedia',
      'topMedia',
      'rightMedia',
      'hieghtMedia',
      'leftMedia',
      'TitleBanner',
      'DescBanner',
      'TitleColor',
      'BtnColor',
      'BtnTitle',
      'BtnNavigation',
      'StatusShow',
      'DataRealse',
      'Version',
      'DateExpire',
      'StoreId',
      'StoreTitle',
      'StoreImg',
      'CoreId',
      'ForWhere',
      'DurationsLimited',
      'FullMedia',
      'StickyMedia',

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
      'widthMedia':0.0,
      'BannerMedia':null,
      'BackgroundColor': '',
      'bottomMedia':0.0,
      'topMedia':0.0,
      'rightMedia':0.0,
      'hieghtMedia':0.0,
      'leftMedia':0.0,
      'TitleBanner': '',
      'DescBanner': '',
      'TitleColor': '',
      'BtnColor': '',
      'BtnTitle': '',
      'BtnNavigation': '',
      'StatusShow': 0,
      'DataRealse': DateTime.now().toIso8601String(),
      'Version': '',
      'DateExpire': DateTime.now().toIso8601String(),
      'StoreId': '',
      'StoreTitle': '',
      'StoreImg':null,
      'CoreId': '',
      'ForWhere': '',
      'DurationsLimited': 0,
      'FullMedia':null,
      'StickyMedia':null,

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(BannerItemModel instance) {

    Map<String,dynamic>? BannerMediatmp= null;
    try{
      BannerMediatmp = instance.BannerMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreImgtmp= null;
    try{
      StoreImgtmp = instance.StoreImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StickyMediatmp= null;
    try{
      StickyMediatmp = instance.StickyMedia!.toJsonID();
    }catch(exp){

    }

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.widthMedia ?? 0.0,
      BannerMediatmp,
      instance.BackgroundColor ?? '',
      instance.bottomMedia ?? 0.0,
      instance.topMedia ?? 0.0,
      instance.rightMedia ?? 0.0,
      instance.hieghtMedia ?? 0.0,
      instance.leftMedia ?? 0.0,
      instance.TitleBanner ?? '',
      instance.DescBanner ?? '',
      instance.TitleColor ?? '',
      instance.BtnColor ?? '',
      instance.BtnTitle ?? '',
      instance.BtnNavigation ?? '',
      instance.StatusShow ?? 0,
      instance.DataRealse != null ? instance.DataRealse!.toIso8601String() : '',
      instance.Version ?? '',
      instance.DateExpire != null ? instance.DateExpire!.toIso8601String() : '',
      instance.StoreId ?? '',
      instance.StoreTitle ?? '',
      StoreImgtmp,
      instance.CoreId ?? '',
      instance.ForWhere ?? '',
      instance.DurationsLimited ?? 0,
      FullMediatmp,
      StickyMediatmp,


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(BannerItemModel   instance) {

    Map<String,dynamic>? BannerMediatmp= null;
    try{
      BannerMediatmp = instance.BannerMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreImgtmp= null;
    try{
      StoreImgtmp = instance.StoreImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StickyMediatmp= null;
    try{
      StickyMediatmp = instance.StickyMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'widthMedia':  instance.widthMedia ?? 0.0,
      'BannerMedia': BannerMediatmp,
      'BackgroundColor':  instance.BackgroundColor ?? '',
      'bottomMedia':  instance.bottomMedia ?? 0.0,
      'topMedia':  instance.topMedia ?? 0.0,
      'rightMedia':  instance.rightMedia ?? 0.0,
      'hieghtMedia':  instance.hieghtMedia ?? 0.0,
      'leftMedia':  instance.leftMedia ?? 0.0,
      'TitleBanner':  instance.TitleBanner ?? '',
      'DescBanner':  instance.DescBanner ?? '',
      'TitleColor':  instance.TitleColor ?? '',
      'BtnColor':  instance.BtnColor ?? '',
      'BtnTitle':  instance.BtnTitle ?? '',
      'BtnNavigation':  instance.BtnNavigation ?? '',
      'StatusShow':  instance.StatusShow ?? 0,
      'DataRealse': instance.DataRealse != null ? instance.DataRealse!.toIso8601String() : '',
      'Version':  instance.Version ?? '',
      'DateExpire': instance.DateExpire != null ? instance.DateExpire!.toIso8601String() : '',
      'StoreId':  instance.StoreId ?? '',
      'StoreTitle':  instance.StoreTitle ?? '',
      'StoreImg': StoreImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'ForWhere':  instance.ForWhere ?? '',
      'DurationsLimited':  instance.DurationsLimited ?? 0,
      'FullMedia': FullMediatmp,
      'StickyMedia': StickyMediatmp,

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(BannerItemModel   instance) {

    Map<String,dynamic>? BannerMediatmp= null;
    try{
      BannerMediatmp = instance.BannerMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreImgtmp= null;
    try{
      StoreImgtmp = instance.StoreImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StickyMediatmp= null;
    try{
      StickyMediatmp = instance.StickyMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'widthMedia':  instance.widthMedia ?? 0.0,
      'BannerMedia': BannerMediatmp,
      'BackgroundColor':  instance.BackgroundColor ?? '',
      'bottomMedia':  instance.bottomMedia ?? 0.0,
      'topMedia':  instance.topMedia ?? 0.0,
      'rightMedia':  instance.rightMedia ?? 0.0,
      'hieghtMedia':  instance.hieghtMedia ?? 0.0,
      'leftMedia':  instance.leftMedia ?? 0.0,
      'TitleBanner':  instance.TitleBanner ?? '',
      'DescBanner':  instance.DescBanner ?? '',
      'TitleColor':  instance.TitleColor ?? '',
      'BtnColor':  instance.BtnColor ?? '',
      'BtnTitle':  instance.BtnTitle ?? '',
      'BtnNavigation':  instance.BtnNavigation ?? '',
      'StatusShow':  instance.StatusShow ?? 0,
      'DataRealse': instance.DataRealse != null ? instance.DataRealse!.toIso8601String() : '',
      'Version':  instance.Version ?? '',
      'DateExpire': instance.DateExpire != null ? instance.DateExpire!.toIso8601String() : '',
      'StoreId':  instance.StoreId ?? '',
      'StoreTitle':  instance.StoreTitle ?? '',
      'StoreImg': StoreImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'ForWhere':  instance.ForWhere ?? '',
      'DurationsLimited':  instance.DurationsLimited ?? 0,
      'FullMedia': FullMediatmp,
      'StickyMedia': StickyMediatmp,

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(BannerItemModel   instance) {

    Map<String,dynamic>? BannerMediatmp= null;
    try{
      BannerMediatmp = instance.BannerMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreImgtmp= null;
    try{
      StoreImgtmp = instance.StoreImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StickyMediatmp= null;
    try{
      StickyMediatmp = instance.StickyMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'widthMedia':  instance.widthMedia ?? 0.0,
      'BannerMedia': BannerMediatmp,
      'BackgroundColor':  instance.BackgroundColor ?? '',
      'bottomMedia':  instance.bottomMedia ?? 0.0,
      'topMedia':  instance.topMedia ?? 0.0,
      'rightMedia':  instance.rightMedia ?? 0.0,
      'hieghtMedia':  instance.hieghtMedia ?? 0.0,
      'leftMedia':  instance.leftMedia ?? 0.0,
      'TitleBanner':  instance.TitleBanner ?? '',
      'DescBanner':  instance.DescBanner ?? '',
      'TitleColor':  instance.TitleColor ?? '',
      'BtnColor':  instance.BtnColor ?? '',
      'BtnTitle':  instance.BtnTitle ?? '',
      'BtnNavigation':  instance.BtnNavigation ?? '',
      'StatusShow':  instance.StatusShow ?? 0,
      'DataRealse': instance.DataRealse != null ? instance.DataRealse!.toIso8601String() : '',
      'Version':  instance.Version ?? '',
      'DateExpire': instance.DateExpire != null ? instance.DateExpire!.toIso8601String() : '',
      'StoreId':  instance.StoreId ?? '',
      'StoreTitle':  instance.StoreTitle ?? '',
      'StoreImg': StoreImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'ForWhere':  instance.ForWhere ?? '',
      'DurationsLimited':  instance.DurationsLimited ?? 0,
      'FullMedia': FullMediatmp,
      'StickyMedia': StickyMediatmp,

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(BannerItemModel   instance) {

    Map<String,dynamic>? BannerMediatmp= null;
    try{
      BannerMediatmp = instance.BannerMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StoreImgtmp= null;
    try{
      StoreImgtmp = instance.StoreImg!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? FullMediatmp= null;
    try{
      FullMediatmp = instance.FullMedia!.toJsonID();
    }catch(exp){

    }

    Map<String,dynamic>? StickyMediatmp= null;
    try{
      StickyMediatmp = instance.StickyMedia!.toJsonID();
    }catch(exp){

    }

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'widthMedia':  instance.widthMedia ?? 0.0,
      'BannerMedia': BannerMediatmp,
      'BackgroundColor':  instance.BackgroundColor ?? '',
      'bottomMedia':  instance.bottomMedia ?? 0.0,
      'topMedia':  instance.topMedia ?? 0.0,
      'rightMedia':  instance.rightMedia ?? 0.0,
      'hieghtMedia':  instance.hieghtMedia ?? 0.0,
      'leftMedia':  instance.leftMedia ?? 0.0,
      'TitleBanner':  instance.TitleBanner ?? '',
      'DescBanner':  instance.DescBanner ?? '',
      'TitleColor':  instance.TitleColor ?? '',
      'BtnColor':  instance.BtnColor ?? '',
      'BtnTitle':  instance.BtnTitle ?? '',
      'BtnNavigation':  instance.BtnNavigation ?? '',
      'StatusShow':  instance.StatusShow ?? 0,
      'DataRealse': instance.DataRealse != null ? instance.DataRealse!.toIso8601String() : '',
      'Version':  instance.Version ?? '',
      'DateExpire': instance.DateExpire != null ? instance.DateExpire!.toIso8601String() : '',
      'StoreId':  instance.StoreId ?? '',
      'StoreTitle':  instance.StoreTitle ?? '',
      'StoreImg': StoreImgtmp,
      'CoreId':  instance.CoreId ?? '',
      'ForWhere':  instance.ForWhere ?? '',
      'DurationsLimited':  instance.DurationsLimited ?? 0,
      'FullMedia': FullMediatmp,
      'StickyMedia': StickyMediatmp,


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  BannerItemModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.widthMedia = double.parse(mapData['widthMedia'].toString())  ?? 0.0;
    this.BannerMedia = (mapData['BannerMedia'] != null  && mapData['BannerMedia'] !='')?MetaDataModel.fromMap(mapData['BannerMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.BackgroundColor = mapData['BackgroundColor'] ?? '';
    this.bottomMedia = double.parse(mapData['bottomMedia'].toString())  ?? 0.0;
    this.topMedia = double.parse(mapData['topMedia'].toString())  ?? 0.0;
    this.rightMedia = double.parse(mapData['rightMedia'].toString())  ?? 0.0;
    this.hieghtMedia = double.parse(mapData['hieghtMedia'].toString())  ?? 0.0;
    this.leftMedia = double.parse(mapData['leftMedia'].toString())  ?? 0.0;
    this.TitleBanner = mapData['TitleBanner'] ?? '';
    this.DescBanner = mapData['DescBanner'] ?? '';
    this.TitleColor = mapData['TitleColor'] ?? '';
    this.BtnColor = mapData['BtnColor'] ?? '';
    this.BtnTitle = mapData['BtnTitle'] ?? '';
    this.BtnNavigation = mapData['BtnNavigation'] ?? '';
    this.StatusShow = mapData['StatusShow'] ?? 0;
    this.DataRealse = mapData['DataRealse'] == null ? null : DateTime.parse(mapData['DataRealse']);
    this.Version = mapData['Version'] ?? '';
    this.DateExpire = mapData['DateExpire'] == null ? null : DateTime.parse(mapData['DateExpire']);
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreTitle = mapData['StoreTitle'] ?? '';
    this.StoreImg = (mapData['StoreImg'] != null  && mapData['StoreImg'] !='')?MetaDataModel.fromMap(mapData['StoreImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CoreId = mapData['CoreId'] ?? '';
    this.ForWhere = mapData['ForWhere'] ?? '';
    this.DurationsLimited = mapData['DurationsLimited'] ?? 0;
    this.FullMedia = (mapData['FullMedia'] != null  && mapData['FullMedia'] !='')?MetaDataModel.fromMap(mapData['FullMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StickyMedia = (mapData['StickyMedia'] != null  && mapData['StickyMedia'] !='')?MetaDataModel.fromMap(mapData['StickyMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;

  }

  BannerItemModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.widthMedia = double.parse(mapData['widthMedia'].toString())  ?? 0.0;
    this.BannerMedia = (mapData['BannerMedia'] != null  && mapData['BannerMedia'] !='')?MetaDataModel.fromMap(mapData['BannerMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.BackgroundColor = mapData['BackgroundColor'] ?? '';
    this.bottomMedia = double.parse(mapData['bottomMedia'].toString())  ?? 0.0;
    this.topMedia = double.parse(mapData['topMedia'].toString())  ?? 0.0;
    this.rightMedia = double.parse(mapData['rightMedia'].toString())  ?? 0.0;
    this.hieghtMedia = double.parse(mapData['hieghtMedia'].toString())  ?? 0.0;
    this.leftMedia = double.parse(mapData['leftMedia'].toString())  ?? 0.0;
    this.TitleBanner = mapData['TitleBanner'] ?? '';
    this.DescBanner = mapData['DescBanner'] ?? '';
    this.TitleColor = mapData['TitleColor'] ?? '';
    this.BtnColor = mapData['BtnColor'] ?? '';
    this.BtnTitle = mapData['BtnTitle'] ?? '';
    this.BtnNavigation = mapData['BtnNavigation'] ?? '';
    this.StatusShow = mapData['StatusShow'] ?? 0;
    this.DataRealse = mapData['DataRealse'] == null ? null : DateTime.parse(mapData['DataRealse']);
    this.Version = mapData['Version'] ?? '';
    this.DateExpire = mapData['DateExpire'] == null ? null : DateTime.parse(mapData['DateExpire']);
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreTitle = mapData['StoreTitle'] ?? '';
    this.StoreImg = (mapData['StoreImg'] != null  && mapData['StoreImg'] !='')?MetaDataModel.fromMap(mapData['StoreImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CoreId = mapData['CoreId'] ?? '';
    this.ForWhere = mapData['ForWhere'] ?? '';
    this.DurationsLimited = mapData['DurationsLimited'] ?? 0;
    this.FullMedia = (mapData['FullMedia'] != null  && mapData['FullMedia'] !='')?MetaDataModel.fromMap(mapData['FullMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StickyMedia = (mapData['StickyMedia'] != null  && mapData['StickyMedia'] !='')?MetaDataModel.fromMap(mapData['StickyMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;

  }

  BannerItemModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.widthMedia = double.parse(mapData['widthMedia'].toString())  ?? 0.0;
    this.BannerMedia = (mapData['BannerMedia'] != null  && mapData['BannerMedia'] !='')?MetaDataModel.fromMap(mapData['BannerMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.BackgroundColor = mapData['BackgroundColor'] ?? '';
    this.bottomMedia = double.parse(mapData['bottomMedia'].toString())  ?? 0.0;
    this.topMedia = double.parse(mapData['topMedia'].toString())  ?? 0.0;
    this.rightMedia = double.parse(mapData['rightMedia'].toString())  ?? 0.0;
    this.hieghtMedia = double.parse(mapData['hieghtMedia'].toString())  ?? 0.0;
    this.leftMedia = double.parse(mapData['leftMedia'].toString())  ?? 0.0;
    this.TitleBanner = mapData['TitleBanner'] ?? '';
    this.DescBanner = mapData['DescBanner'] ?? '';
    this.TitleColor = mapData['TitleColor'] ?? '';
    this.BtnColor = mapData['BtnColor'] ?? '';
    this.BtnTitle = mapData['BtnTitle'] ?? '';
    this.BtnNavigation = mapData['BtnNavigation'] ?? '';
    this.StatusShow = mapData['StatusShow'] ?? 0;
    this.DataRealse = mapData['DataRealse'] == null ? null : DateTime.parse(mapData['DataRealse']);
    this.Version = mapData['Version'] ?? '';
    this.DateExpire = mapData['DateExpire'] == null ? null : DateTime.parse(mapData['DateExpire']);
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreTitle = mapData['StoreTitle'] ?? '';
    this.StoreImg = (mapData['StoreImg'] != null  && mapData['StoreImg'] !='')?MetaDataModel.fromMap(mapData['StoreImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.CoreId = mapData['CoreId'] ?? '';
    this.ForWhere = mapData['ForWhere'] ?? '';
    this.DurationsLimited = mapData['DurationsLimited'] ?? 0;
    this.FullMedia = (mapData['FullMedia'] != null  && mapData['FullMedia'] !='')?MetaDataModel.fromMap(mapData['FullMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.StickyMedia = (mapData['StickyMedia'] != null  && mapData['StickyMedia'] !='')?MetaDataModel.fromMap(mapData['StickyMedia']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
