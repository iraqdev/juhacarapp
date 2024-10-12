
import 'dart:typed_data';


class  OrganizationModel {
  OrganizationModel ([
    this.id,
    this.Index,
    this.logoOrganization,
    this.NameOrganization,
    this.TypeOrganization,
    this.RegionOrganization,
    this.AddressOrganization,
    this.websiteOrganization,
    this.EmailOrganization,
    this.MobileOrganization,
    this.CountryOrganization,
  ]);



  String? id;  //
  int? Index;  //
  String? logoOrganization;  //
  String? NameOrganization;  //
  String? TypeOrganization;  //
  String? RegionOrganization;  //
  String? AddressOrganization;  //
  String? websiteOrganization;  //
  String? EmailOrganization;  //
  String? MobileOrganization;  //
  String? CountryOrganization;  //


  Uint8List? datatoUpload;
  bool? isBusyForDelete= false;

  String   AllFieldWantSearch () {

    return
      "   ";
  }




  static String  staticNameCollection () {

    return  'OrganizationModel' ;
  }



  static String  idFN () {

    return  'id' ;
  }

  static String  IndexFN () {

    return  'Index' ;
  }

  static String  logoOrganizationFN () {

    return  'logoOrganization' ;
  }

  static String  NameOrganizationFN () {

    return  'NameOrganization' ;
  }

  static String  TypeOrganizationFN () {

    return  'TypeOrganization' ;
  }

  static String  RegionOrganizationFN () {

    return  'RegionOrganization' ;
  }

  static String  AddressOrganizationFN () {

    return  'AddressOrganization' ;
  }

  static String  websiteOrganizationFN () {

    return  'websiteOrganization' ;
  }

  static String  EmailOrganizationFN () {

    return  'EmailOrganization' ;
  }

  static String  MobileOrganizationFN () {

    return  'MobileOrganization' ;
  }

  static String  CountryOrganizationFN () {

    return  'CountryOrganization' ;
  }

  void setDynVal(String field, dynamic dynVal) {
    switch (field) {




      case  'id' :
        {
          this.id = dynVal;
          break;
        }


      case  'Index' :
        {
          this.Index = dynVal;
          break;
        }


      case  'logoOrganization' :
        {
          this.logoOrganization = dynVal;
          break;
        }


      case  'NameOrganization' :
        {
          this.NameOrganization = dynVal;
          break;
        }


      case  'TypeOrganization' :
        {
          this.TypeOrganization = dynVal;
          break;
        }


      case  'RegionOrganization' :
        {
          this.RegionOrganization = dynVal;
          break;
        }


      case  'AddressOrganization' :
        {
          this.AddressOrganization = dynVal;
          break;
        }


      case  'websiteOrganization' :
        {
          this.websiteOrganization = dynVal;
          break;
        }


      case  'EmailOrganization' :
        {
          this.EmailOrganization = dynVal;
          break;
        }


      case  'MobileOrganization' :
        {
          this.MobileOrganization = dynVal;
          break;
        }


      case  'CountryOrganization' :
        {
          this.CountryOrganization = dynVal;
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

      case  'Index' :
        {
          return  this.Index ;
        }

      case  'logoOrganization' :
        {
          return  this.logoOrganization ;
        }

      case  'NameOrganization' :
        {
          return  this.NameOrganization ;
        }

      case  'TypeOrganization' :
        {
          return  this.TypeOrganization ;
        }

      case  'RegionOrganization' :
        {
          return  this.RegionOrganization ;
        }

      case  'AddressOrganization' :
        {
          return  this.AddressOrganization ;
        }

      case  'websiteOrganization' :
        {
          return  this.websiteOrganization ;
        }

      case  'EmailOrganization' :
        {
          return  this.EmailOrganization ;
        }

      case  'MobileOrganization' :
        {
          return  this.MobileOrganization ;
        }

      case  'CountryOrganization' :
        {
          return  this.CountryOrganization ;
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

          case  'Index' :
            {
              return  'Index' ;
            }

          case  'logoOrganization' :
            {
              return  'Logo of Organization' ;
            }

          case  'NameOrganization' :
            {
              return  'Name of Organization' ;
            }

          case  'TypeOrganization' :
            {
              return  'TypeOrganization' ;
            }

          case  'RegionOrganization' :
            {
              return  'Region of Organization' ;
            }

          case  'AddressOrganization' :
            {
              return  'Address of Organization' ;
            }

          case  'websiteOrganization' :
            {
              return  'website of Organization' ;
            }

          case  'EmailOrganization' :
            {
              return  'Email of Organization' ;
            }

          case  'MobileOrganization' :
            {
              return  'Mobile of Organization' ;
            }

          case  'CountryOrganization' :
            {
              return  'CountryOrganization' ;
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

          case  'Index' :
            {
              return   'تسلسل' ;
            }

          case  'logoOrganization' :
            {
              return   'Logo of Organization' ;
            }

          case  'NameOrganization' :
            {
              return   'Name of Organization' ;
            }

          case  'TypeOrganization' :
            {
              return   'TypeOrganization' ;
            }

          case  'RegionOrganization' :
            {
              return   'Region of Organization' ;
            }

          case  'AddressOrganization' :
            {
              return   'Address of Organization' ;
            }

          case  'websiteOrganization' :
            {
              return   'website of Organization' ;
            }

          case  'EmailOrganization' :
            {
              return   'Email of Organization' ;
            }

          case  'MobileOrganization' :
            {
              return   'Mobile of Organization' ;
            }

          case  'CountryOrganization' :
            {
              return   'CountryOrganization' ;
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
      'Index'  : 0,
      'logoOrganization'  : '',
      'NameOrganization'  : '',
      'TypeOrganization'  : '',
      'RegionOrganization'  : '',
      'AddressOrganization'  : '',
      'websiteOrganization'  : '',
      'EmailOrganization'  : '',
      'MobileOrganization'  : '',
      'CountryOrganization'  : '',
    };
  }

  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(OrganizationModel   instance) {
    return  <String, dynamic>{

      'Index'  : instance.Index ?? 0,
      'logoOrganization'  : instance.logoOrganization ?? '',
      'NameOrganization'  : instance.NameOrganization ?? '',
      'TypeOrganization'  : instance.TypeOrganization ?? '',
      'RegionOrganization'  : instance.RegionOrganization ?? '',
      'AddressOrganization'  : instance.AddressOrganization ?? '',
      'websiteOrganization'  : instance.websiteOrganization ?? '',
      'EmailOrganization'  : instance.EmailOrganization ?? '',
      'MobileOrganization'  : instance.MobileOrganization ?? '',
      'CountryOrganization'  : instance.CountryOrganization ?? '',
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(OrganizationModel   instance) {
    return  <String, dynamic>{

      'id'  : instance.id ?? '',
      'Index'  : instance.Index ?? 0,
      'logoOrganization'  : instance.logoOrganization ?? '',
      'NameOrganization'  : instance.NameOrganization ?? '',
      'TypeOrganization'  : instance.TypeOrganization ?? '',
      'RegionOrganization'  : instance.RegionOrganization ?? '',
      'AddressOrganization'  : instance.AddressOrganization ?? '',
      'websiteOrganization'  : instance.websiteOrganization ?? '',
      'EmailOrganization'  : instance.EmailOrganization ?? '',
      'MobileOrganization'  : instance.MobileOrganization ?? '',
      'CountryOrganization'  : instance.CountryOrganization ?? '',
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(OrganizationModel   instance) {
    return  <String, dynamic>{

      'Index'  : instance.Index ?? 0,
      'NameOrganization'  : instance.NameOrganization ?? '',
      'TypeOrganization'  : instance.TypeOrganization ?? '',
      'RegionOrganization'  : instance.RegionOrganization ?? '',
      'AddressOrganization'  : instance.AddressOrganization ?? '',
      'websiteOrganization'  : instance.websiteOrganization ?? '',
      'EmailOrganization'  : instance.EmailOrganization ?? '',
      'MobileOrganization'  : instance.MobileOrganization ?? '',
      'CountryOrganization'  : instance.CountryOrganization ?? '',
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(OrganizationModel   instance) {
    return  <String, dynamic>{

      'Index'  : instance.Index ?? 0,
      'logoOrganization'  : instance.logoOrganization ?? '',
      'NameOrganization'  : instance.NameOrganization ?? '',
      'TypeOrganization'  : instance.TypeOrganization ?? '',
      'RegionOrganization'  : instance.RegionOrganization ?? '',
      'AddressOrganization'  : instance.AddressOrganization ?? '',
      'websiteOrganization'  : instance.websiteOrganization ?? '',
      'EmailOrganization'  : instance.EmailOrganization ?? '',
      'MobileOrganization'  : instance.MobileOrganization ?? '',
      'CountryOrganization'  : instance.CountryOrganization ?? '',
      'datatoUpload'  : instance.datatoUpload ??  null,
      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  OrganizationModel.fromMap( Map<String, dynamic> mapData) {

    this.id  = mapData['id'] ?? '';
    this.Index  = mapData['Index'] ?? 0;
    this.logoOrganization  = mapData['logoOrganization'] ?? '';
    this.NameOrganization  = mapData['NameOrganization'] ?? '';
    this.TypeOrganization  = mapData['TypeOrganization'] ?? '';
    this.RegionOrganization  = mapData['RegionOrganization'] ?? '';
    this.AddressOrganization  = mapData['AddressOrganization'] ?? '';
    this.websiteOrganization  = mapData['websiteOrganization'] ?? '';
    this.EmailOrganization  = mapData['EmailOrganization'] ?? '';
    this.MobileOrganization  = mapData['MobileOrganization'] ?? '';
    this.CountryOrganization  = mapData['CountryOrganization'] ?? '';
  }

  OrganizationModel.fromMapID(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index  = mapData['Index'] ?? 0;
    this.logoOrganization  = mapData['logoOrganization'] ?? '';
    this.NameOrganization  = mapData['NameOrganization'] ?? '';
    this.TypeOrganization  = mapData['TypeOrganization'] ?? '';
    this.RegionOrganization  = mapData['RegionOrganization'] ?? '';
    this.AddressOrganization  = mapData['AddressOrganization'] ?? '';
    this.websiteOrganization  = mapData['websiteOrganization'] ?? '';
    this.EmailOrganization  = mapData['EmailOrganization'] ?? '';
    this.MobileOrganization  = mapData['MobileOrganization'] ?? '';
    this.CountryOrganization  = mapData['CountryOrganization'] ?? '';
  }

  OrganizationModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index  = mapData['Index'] ?? 0;
    this.logoOrganization  = mapData['logoOrganization'] ?? '';
    this.NameOrganization  = mapData['NameOrganization'] ?? '';
    this.TypeOrganization  = mapData['TypeOrganization'] ?? '';
    this.RegionOrganization  = mapData['RegionOrganization'] ?? '';
    this.AddressOrganization  = mapData['AddressOrganization'] ?? '';
    this.websiteOrganization  = mapData['websiteOrganization'] ?? '';
    this.EmailOrganization  = mapData['EmailOrganization'] ?? '';
    this.MobileOrganization  = mapData['MobileOrganization'] ?? '';
    this.CountryOrganization  = mapData['CountryOrganization'] ?? '';

    this.datatoUpload  = mapData['datatoUpload'] ?? null ;
  }

}