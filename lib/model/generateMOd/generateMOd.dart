// import 'dart:typed_data';


class GenerateMod {
  GenerateMod([
    this.idTable,
    this.id,
    this.TypeValue = 'String',
    this.TypeValVaildation = 'select',
    this.TypeFiltterVaildation = 'select',
    this.TypeSource='select',
    this.ObjectDynamic='select',

    this.NameVal = '',

    this.forShowEnglish='',
    this.forShowArabic='',
    this.forShowKurdi='',


    this.comment = '',
    this.defaultF='',
    this.forSort=false,
    this.forShow = false,
    this.fromProperty= false,
    this.itParentForThisModel = false,

    this.nameOfModelToFetchFromDataBaseToCompoBox = '',
    this.nameOfFieldOFParentToShowInCompoBox = '',
    this.pathOfModelToFetchFromDataBaseToCompoBox = '',


    this.ForEnter = false,
    this.NotRequired=false,



    this.ForSearch = false,
    this.ForUpload = false,

    this.HaveHierarchical=false,
    this.GroupHierarchical = '',
    this.LevelHierarchical=0,
    this.haveRang = false,
    this.ran1 = '',
    this.ran2 = '',
    //groupLangName
    //CodeLAng
    this.haveGroupLang,
    this.groupLangName = '',
    this.CodeLAng = '',
    this.ComBoxLocal='',


  ]);

  bool? AddEdit=false;
  int? Level = -1;
  String? idTable;
  String? id;
  String? TypeValue = 'select';
  String? TypeValVaildation = 'select';
  String? TypeFiltterVaildation='select';
  String? TypeSource='select';
  String? ObjectDynamic='select';


  String? NameVal = '';
  String? forShowEnglish = '';
  String? forShowArabic = '';
  String? forShowKurdi='';

  String? comment = ''; //sdfsd
  String defaultF='';
  bool? forSort = false;
  bool? forShow = false;
  bool? fromProperty=false;
  bool? itParentForThisModel = false;
  String? nameOfModelToFetchFromDataBaseToCompoBox = '';
  String? nameOfFieldOFParentToShowInCompoBox = '';
  String? pathOfModelToFetchFromDataBaseToCompoBox = '';
  bool? ForSearch = false;
  bool? ForUpload = false;

  bool? ForEnter = false;
  bool? NotRequired=false;

  bool? HaveHierarchical= false;
  String? GroupHierarchical = '';
  int? LevelHierarchical=0;

  bool? haveRang = false;
 
  String? ran1 = '';
  String? ran2 = '';

  bool? haveGroupLang = false;
  String? groupLangName = '';
  String? CodeLAng = '';

  String? ComBoxLocal='';
  bool? hasChange=false;




  static String  staticNameCollection () {

    return  'GenerateMod' ;
  }

  static String  staticParintID () {

    return  'idTable' ;
  }
  static String  staticParintModelcollection () {

    return  'MainTableModel' ;
  }


  static Map<String, dynamic>  staticToJsonID () {
    return  <String, dynamic>{

      'idTable' :  '',
      'Level' :   -1,
      'TypeValue' :   'select',
      'TypeValVaildation' :   'select',
      'TypeFiltterVaildation':'select',
      'TypeSource':'select',
      'ObjectDynamic':'select',
      'NameVal' :   '',

      'forShowEnglish' :   '',
      'forShowArabic' :   '',
      'forShowKurdi' :   '',



      'comment' :   '',
      'defaultF' :   '',

      'itParentForThisModel' :   false,
      'ForSearch' :   false,
      'ForUpload' :  false,
      'ForEnter' :   false,
      'NotRequired':false,
      'nameOfModelToFetchFromDataBaseToCompoBox' :   '',

      'nameOfFieldOFParentToShowInCompoBox': '',

      'pathOfModelToFetchFromDataBaseToCompoBox': '',





      'forShow' :  false,
      'fromProperty':false,
      'forSort' :  false,

      'HaveHierarchical':false,
      'GroupHierarchical':'',
      'LevelHierarchical':0,
      'haveRang' :  false,
      'haveGroupLang' : false,
      'ran1' : '',
      'ran2' :  '',
      //groupLangName
      //CodeLAng
      'groupLangName' : '',
      'CodeLAng' :  '',
      'ComBoxLocal' :  '',


    };
  }




  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(GenerateMod   instance) {
    return  <String, dynamic>{

    'idTable' : instance.idTable ?? '',
    'Level' : instance.Level ?? -1,
    'TypeValue' : instance.TypeValue ?? '',
    'NameVal' : instance.NameVal ?? '',

      'forShowEnglish' : instance.forShowEnglish ?? '',
      'forShowArabic' : instance.forShowArabic ?? '',
      'forShowKurdi' : instance.forShowKurdi ?? '',




      'comment' : instance.comment ?? '',
      'defaultF' : instance.defaultF ?? '',

      //defaultF
    'itParentForThisModel' : instance.itParentForThisModel ?? false,
    'ForSearch' : instance.ForSearch ?? false,
    'ForUpload' : instance.ForUpload ?? false,
    'ForEnter' : instance.ForEnter ?? false,
      'NotRequired':instance.NotRequired??false,
    'nameOfModelToFetchFromDataBaseToCompoBox' : instance.nameOfModelToFetchFromDataBaseToCompoBox ?? '',
      'nameOfFieldOFParentToShowInCompoBox' : instance.nameOfFieldOFParentToShowInCompoBox ?? '',
      'pathOfModelToFetchFromDataBaseToCompoBox' : instance.pathOfModelToFetchFromDataBaseToCompoBox ?? '',




    'TypeValVaildation' : instance.TypeValVaildation ?? 'select',
      'TypeFiltterVaildation' : instance.TypeFiltterVaildation ??  'select',
      'TypeSource' : instance.TypeSource ?? 'select',
      'ObjectDynamic' : instance.ObjectDynamic ?? 'select',


    'forShow' : instance.forShow ?? false,
      'fromProperty': instance.fromProperty?? false,
      'forSort' : instance.forSort ?? false,

    'HaveHierarchical':instance.HaveHierarchical??false,

      'GroupHierarchical':instance.GroupHierarchical??'',

      'LevelHierarchical':instance.LevelHierarchical??0,


    'haveRang' : instance.haveRang ?? false,
    'haveGroupLang':instance.haveGroupLang??false,
    'ran1' : instance.ran1 ?? '',
    'ran2' : instance.ran2 ?? '',

      'groupLangName' : instance.groupLangName ?? '',
      'CodeLAng' : instance.CodeLAng ?? '',

      'ComBoxLocal' : instance.ComBoxLocal ?? '',
    };
  }

  Map<String, dynamic>  toJsonForUpdateLevel ()  => _itemtoJsonForUpdateLevel(this);
  Map<String, dynamic>  _itemtoJsonForUpdateLevel(GenerateMod   instance) {
    return  <String, dynamic>{

      'Level' : instance.Level ?? -1,

    };
  }

  GenerateMod.fromMap(  Map<String, dynamic> mapData) {

    this.id  = mapData['id'] ?? '';
    this.AddEdit=false;
    this.idTable  = mapData['idTable'] ?? '';
    this.Level = mapData['Level'] ?? 0;
    this.TypeValue = mapData['TypeValue'] ?? '';
    this.NameVal = mapData['NameVal'] ?? '';

    this.forShowEnglish = mapData['forShowEnglish'] ?? '';
    this.forShowArabic = mapData['forShowArabic'] ?? '';
    this.forShowKurdi = mapData['forShowKurdi'] ?? '';


    this.comment = mapData['comment'] ?? '';

    this.defaultF = mapData['defaultF'] ?? '';

    //defaultF
    this.itParentForThisModel = mapData['itParentForThisModel'] ?? false;
    this.ForSearch = mapData['ForSearch'] ?? false;
    this.ForUpload = mapData['ForUpload'] ?? false;
    this.ForEnter = mapData['ForEnter'] ?? false;
    this.NotRequired = mapData['NotRequired'] ?? false;
    this.nameOfModelToFetchFromDataBaseToCompoBox = mapData['nameOfModelToFetchFromDataBaseToCompoBox'] ?? '';
    this.nameOfFieldOFParentToShowInCompoBox = mapData['nameOfFieldOFParentToShowInCompoBox'] ?? '';

    this.pathOfModelToFetchFromDataBaseToCompoBox = mapData['pathOfModelToFetchFromDataBaseToCompoBox'] ?? '';



    this.TypeValVaildation = mapData['TypeValVaildation'] ?? 'select';
    this.TypeFiltterVaildation = mapData['TypeFiltterVaildation'] ?? 'select';
    this.TypeSource = mapData['TypeSource']?? 'select';

    this.ObjectDynamic = mapData['ObjectDynamic']?? 'select';


    this.forShow = mapData['forShow'] ?? false;
    this.fromProperty= mapData['fromProperty']??false;

    this.forSort = mapData['forSort'] ?? false;


    this.HaveHierarchical = mapData['HaveHierarchical'] ?? false;


    this.GroupHierarchical = mapData['GroupHierarchical'] ?? '';


    this.LevelHierarchical = mapData['LevelHierarchical'] ?? 0;



    this.haveRang = mapData['haveRang'] ?? false;
    this.haveGroupLang = mapData['haveGroupLang'] ?? false;

    this.ran1 = mapData['ran1'] ?? '';
    this.ran2 = mapData['ran2'] ?? '';
    //groupLangName
    //CodeLAng
    this.groupLangName = mapData['groupLangName'] ?? '';
    this.CodeLAng = mapData['CodeLAng'] ?? '';

    this.ComBoxLocal =  mapData['ComBoxLocal'] ?? '';
  }
  GenerateMod.fromMapID(String id,  Map<String, dynamic> mapData) {

    this.id  = id;
    this.AddEdit=false;
    this.idTable  = mapData['idTable'] ?? '';
    this.Level = mapData['Level'] ?? 0;
    this.TypeValue = mapData['TypeValue'] ?? '';
    this.NameVal = mapData['NameVal'] ?? '';

    this.forShowEnglish = mapData['forShowEnglish'] ?? '';
    this.forShowArabic = mapData['forShowArabic'] ?? '';
    this.forShowKurdi = mapData['forShowKurdi'] ?? '';


    this.comment = mapData['comment'] ?? '';
    this.defaultF = mapData['defaultF'] ?? '';

    //defaultF
    this.itParentForThisModel = mapData['itParentForThisModel'] ?? false;
    this.ForSearch = mapData['ForSearch'] ?? false;
    this.ForUpload = mapData['ForUpload'] ?? false;
    this.ForEnter = mapData['ForEnter'] ?? false;
    this.NotRequired = mapData['NotRequired'] ?? false;
    this.nameOfModelToFetchFromDataBaseToCompoBox = mapData['nameOfModelToFetchFromDataBaseToCompoBox'] ?? '';
    this.nameOfFieldOFParentToShowInCompoBox = mapData['nameOfFieldOFParentToShowInCompoBox'] ?? '';


    this.pathOfModelToFetchFromDataBaseToCompoBox = mapData['pathOfModelToFetchFromDataBaseToCompoBox'] ?? '';




    this.TypeValVaildation = mapData['TypeValVaildation'] ?? 'select';
    this.TypeFiltterVaildation = mapData['TypeFiltterVaildation'] ?? 'select';
    this.TypeSource = mapData['TypeSource']?? 'select';

    this.ObjectDynamic = mapData['ObjectDynamic']?? 'select';

    this.forShow = mapData['forShow'] ?? false;
    this.fromProperty= mapData['fromProperty']??false;
    this.forSort = mapData['forSort'] ?? false;


    this.HaveHierarchical = mapData['HaveHierarchical'] ?? false;

    this.GroupHierarchical = mapData['GroupHierarchical'] ?? '';


    this.LevelHierarchical = mapData['LevelHierarchical'] ?? 0;



    this.haveRang = mapData['haveRang'] ?? false;
    this.haveGroupLang = mapData['haveGroupLang'] ?? false;


    this.ran1 = mapData['ran1'] ?? '';
    this.ran2 = mapData['ran2'] ?? '';

    //groupLangName
    //CodeLAng
    this.groupLangName = mapData['groupLangName'] ?? '';
    this.CodeLAng = mapData['CodeLAng'] ?? '';


    this.ComBoxLocal = mapData['ComBoxLocal']??'';
  }
  
  void setDynVal(String field, dynamic dynVal) {
    switch (field) {
      case 'TypeValue':
        {
          this.TypeValue = dynVal;
          break;
        }
      case 'NameVal':
        {
          this.NameVal = dynVal;
          break;
        }


      case 'forShowEnglish':
        {
          this.forShowEnglish = dynVal;
          break;
        }

      case 'forShowArabic':
        {
          this.forShowArabic = dynVal;
          break;
        }

      case 'forShowKurdi':
        {
          this.forShowKurdi = dynVal;
          break;
        }


      case 'comment':
        {
          this.comment = dynVal;
          break;
        }
      case 'defaultF':
        {
          this.defaultF = dynVal;
          break;
        }


      case 'itParentForThisModel':
        {
          this.itParentForThisModel = dynVal;
          break;
        }
      case 'ForSearch':
        {
          this.ForSearch = dynVal;
          break;
        }
      case 'ForUpload':
        {
          this.ForUpload = dynVal;
          break;
        }
      case 'ForEnter':
        {
          this.ForEnter = dynVal;
          break;
        }

      case 'NotRequired':
        {
          this.NotRequired = dynVal;
          break;
        }

      case 'nameOfModelToFetchFromDataBaseToCompoBox':
        {
          this.nameOfModelToFetchFromDataBaseToCompoBox = dynVal;
          break;
        }
      case 'nameOfFieldOFParentToShowInCompoBox':
        {
          this.nameOfFieldOFParentToShowInCompoBox = dynVal;
          break;
        }

      case 'pathOfModelToFetchFromDataBaseToCompoBox':
        {
          this.pathOfModelToFetchFromDataBaseToCompoBox = dynVal;
          break;
        }

      case 'TypeValVaildation':
        {
          this.TypeValVaildation = dynVal;
          break;
        }
      case 'TypeFiltterVaildation':
        {
          this.TypeFiltterVaildation=dynVal;
          break;
        }

      case 'TypeSource':
        {
          this.TypeSource=dynVal;
          break;
        }
      case 'ObjectDynamic':
        {
          this.ObjectDynamic=dynVal;
          break;
        }


      case 'forShow':
        {
          this.forShow = dynVal;
          break;
        }
      case 'fromProperty':
        {
          this.fromProperty=dynVal;
          break;
        }
      case 'forSort':
        {
          this.forSort = dynVal;
          break;
        }


//HaveHierarchical
      case 'HaveHierarchical':
        {
          this.HaveHierarchical = dynVal;
          break;
        }

      case 'GroupHierarchical':
        {
          this.GroupHierarchical = dynVal;
          break;
        }

      case 'LevelHierarchical':
        {
          this.LevelHierarchical =int.parse(dynVal.toString()) ;
          break;
        }
        //
    //

      case 'haveRang':
        {
          this.haveRang = dynVal;
          break;
        }

      case 'haveGroupLang':
        {
          this.haveGroupLang=dynVal;
          break;
        }
      case 'ran1':
        {
          this.ran1 = dynVal;
          break;
        }
      case 'ran2':
        {
          this.ran2 = dynVal;
          break;
        }

      case 'groupLangName':
        {
          this.groupLangName = dynVal;
          break;
        }
      case 'CodeLAng':
        {
          this.CodeLAng = dynVal;
          break;
        }
      case 'ComBoxLocal':
        {
          this.ComBoxLocal = dynVal;
          break;
        }

        //ComBoxLocal

    }
  }
  dynamic getDynVal(String field) {
    switch (field) {
      case 'TypeValue':
        {
          return  this.TypeValue ;
        }
      case 'NameVal':
        {
          return  this.NameVal ;
        }

      case 'forShowEnglish':
        {
          return  this.forShowEnglish ;
        }
      case 'forShowArabic':
        {
          return  this.forShowArabic ;
        }
      case 'forShowKurdi':
        {
          return this.forShowKurdi;
        }



      case 'comment':
        {
          return  this.comment ;
        }
      case 'defaultF':
        {
          return  this.defaultF ;
        }
        //defaultF
      case 'itParentForThisModel':
        {
          return  this.itParentForThisModel ;
        }
      case 'ForSearch':
        {
          return this.ForSearch ;
        }
      case 'ForUpload':
        {
          return this.ForUpload ;
        }
      case 'ForEnter':
        {
          return this.ForEnter ;
        }
      case 'NotRequired':
        {
          return this.NotRequired ;
        }
      case 'nameOfModelToFetchFromDataBaseToCompoBox':
        {
          return this.nameOfModelToFetchFromDataBaseToCompoBox ;
        }
      case 'nameOfFieldOFParentToShowInCompoBox':
        {
          return this.nameOfFieldOFParentToShowInCompoBox ;
        }

      case 'pathOfModelToFetchFromDataBaseToCompoBox':
        {
          return this.pathOfModelToFetchFromDataBaseToCompoBox ;
        }

      case 'TypeValVaildation':
        {
          return  this.TypeValVaildation ;
        }
      case 'TypeFiltterVaildation':
        {
          return  this.TypeFiltterVaildation ;

        }
      case 'TypeSource':
        {
          return  this.TypeSource ;

        }
      case 'ObjectDynamic':
        {
          return this.ObjectDynamic;
        }
      case 'forShow':
        {
          return this.forShow ;
        }
      case 'fromProperty':{
        return this.fromProperty;
      }
      case 'forSort':
        {
          return this.forSort ;
        }
//HaveHierarchical
      case 'HaveHierarchical':
        {
          return this.HaveHierarchical ;
        }
      case 'GroupHierarchical':
        {
          return this.GroupHierarchical;
        }

      case 'LevelHierarchical':
        {
          return this.LevelHierarchical ;
        }
      case 'haveRang':
        {
          return this.haveRang ;
        }
      case 'haveGroupLang':
        {
          return this.haveGroupLang;
        }
      case 'ran1':
        {
          return  this.ran1 ;
        }
      case 'ran2':
        {
          return this.ran2 ;
        }
    //groupLangName
    //CodeLAng
      case 'groupLangName':
        {
          return  this.groupLangName ;
        }
      case 'CodeLAng':
        {
          return this.CodeLAng ;
        }
      case 'ComBoxLocal':
        {
          return this.ComBoxLocal ;
        }
    }
  }

}
