import 'dart:typed_data';

class TestDModel {

  TestDModel(
      [
        this.Index,
        this.id,
        this.mytime,
        this.flage_cat,
        this.mydate,
        this.myyjson,
        this.mylistjson,
        this.Mydouble,
        this.dob,

      ]);

  int? Index;
  String? id;
  DateTime? mytime;
  bool? flage_cat;
  DateTime? mydate;
  Map<dynamic, dynamic>? myyjson;
  List<Map<String, dynamic>>? mylistjson;
  double? Mydouble;
  DateTime? dob;


  Uint8List? datatoUpload;
  Uint8List? thumbaleDatatoUpload;
  String? mime = '';
  int filesize = 0;
  bool isBusyForDelete = false;


  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }
  static String staticNameCollection() {
    return 'TestDModel';
  }
  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'Index': 0,
      'id': '',
      'mytime': DateTime.now().toIso8601String(),
      'flage_cat':false,
      'mydate': DateTime.now().toIso8601String(),
      'myyjson':null,
      'mylistjson':[],
      'Mydouble':0.0,
      'dob': DateTime.now().toIso8601String(),

    };
  }

  void setDynVal(String field, dynamic dynVal) {
    switch (field) {


      case 'Index':
        {
          this.Index = dynVal;
          break;
        }


      case 'id':
        {
          this.id = dynVal;
          break;
        }


      case 'mytime':
        {
          this.mytime = dynVal;
          break;
        }


      case 'flage_cat':
        {
          this.flage_cat = dynVal;
          break;
        }


      case 'mydate':
        {
          this.mydate = dynVal;
          break;
        }


      case 'myyjson':
        {
          this.myyjson = dynVal;
          break;
        }


      case 'mylistjson':
        {
          this.mylistjson = dynVal;
          break;
        }


      case 'Mydouble':
        {
          this.Mydouble = dynVal;
          break;
        }


      case 'dob':
        {
          this.dob = dynVal;
          break;
        }

    }
  }

  dynamic getDynVal(String field) {
    switch (field) {


      case 'Index':
        {
          return this.Index;
        }


      case 'id':
        {
          return this.id;
        }


      case 'mytime':
        {
          return this.mytime;
        }


      case 'flage_cat':
        {
          return this.flage_cat;
        }


      case 'mydate':
        {
          return this.mydate;
        }


      case 'myyjson':
        {
          return this.myyjson;
        }


      case 'mylistjson':
        {
          return this.mylistjson;
        }


      case 'Mydouble':
        {
          return this.Mydouble;
        }


      case 'dob':
        {
          return this.dob;
        }



    }
  }

  String getTransEnAr(String field, String loc) {
    switch (loc) {
      case 'en':
        {
          switch (field) {



            case 'Index':
              {
                return '#';
              }


            case 'id':
              {
                return 'id';
              }


            case 'mytime':
              {
                return 'mytime';
              }


            case 'flage_cat':
              {
                return 'flage_cat';
              }


            case 'mydate':
              {
                return 'mydate';
              }


            case 'myyjson':
              {
                return 'myyjson';
              }


            case 'mylistjson':
              {
                return 'mylistjson';
              }


            case 'Mydouble':
              {
                return 'Mydouble';
              }


            case 'dob':
              {
                return 'dob';
              }


            default:
              return 'non';
          }
        }
      case 'ar':
        {
          switch (field) {



            case 'Index':
              {
                return '#';
              }


            case 'id':
              {
                return 'id';
              }


            case 'mytime':
              {
                return 'mytime';
              }


            case 'flage_cat':
              {
                return 'flage_cat';
              }


            case 'mydate':
              {
                return 'mydate';
              }


            case 'myyjson':
              {
                return 'myyjson';
              }


            case 'mylistjson':
              {
                return 'mylistjson';
              }


            case 'Mydouble':
              {
                return 'Mydouble';
              }


            case 'dob':
              {
                return 'dob';
              }


            default:
              return 'non';
          }
        }
      case 'kr':
        {
          switch (field) {



            case 'Index':
              {
                return '#';
              }


            case 'id':
              {
                return 'id';
              }


            case 'mytime':
              {
                return 'mytime';
              }


            case 'flage_cat':
              {
                return 'flage_cat';
              }


            case 'mydate':
              {
                return 'mydate';
              }


            case 'myyjson':
              {
                return 'myyjson';
              }


            case 'mylistjson':
              {
                return 'mylistjson';
              }


            case 'Mydouble':
              {
                return 'Mydouble';
              }


            case 'dob':
              {
                return 'dob';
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
      'Index',
      'id',
      'mytime',
      'flage_cat',
      'mydate',
      'myyjson',
      'mylistjson',
      'Mydouble',
      'dob',

    ];
  }

  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(TestDModel instance) {
    return [
      instance.Index ?? 0,
      instance.id ?? '',
      instance.mytime != null ? instance.mytime!.toIso8601String() : '',
      instance.flage_cat ?? false,
      instance.mydate != null ? instance.mydate!.toIso8601String() : '',
      instance.myyjson ?? null,
      instance.mylistjson ?? [],
      instance.Mydouble ?? 0.0,
      instance.dob != null ? instance.dob!.toIso8601String() : '',


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(TestDModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'mytime': instance.mytime != null ? instance.mytime!.toIso8601String() : '',
      'flage_cat':  instance.flage_cat ?? false,
      'mydate': instance.mydate != null ? instance.mydate!.toIso8601String() : '',
      'myyjson':  instance.myyjson ?? null,
      'mylistjson':  instance.mylistjson ?? [],
      'Mydouble':  instance.Mydouble ?? 0.0,
      'dob': instance.dob != null ? instance.dob!.toIso8601String() : '',

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(TestDModel   instance) {
    return  <String, dynamic>{
      'Index':  instance.Index ?? 0,
      'id':  instance.id ?? '',
      'mytime': instance.mytime != null ? instance.mytime!.toIso8601String() : '',
      'flage_cat':  instance.flage_cat ?? false,
      'mydate': instance.mydate != null ? instance.mydate!.toIso8601String() : '',
      'myyjson':  instance.myyjson ?? null,
      'mylistjson':  instance.mylistjson ?? [],
      'Mydouble':  instance.Mydouble ?? 0.0,
      'dob': instance.dob != null ? instance.dob!.toIso8601String() : '',

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(TestDModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'mytime': instance.mytime != null ? instance.mytime!.toIso8601String() : '',
      'flage_cat':  instance.flage_cat ?? false,
      'mydate': instance.mydate != null ? instance.mydate!.toIso8601String() : '',
      'myyjson':  instance.myyjson ?? null,
      'mylistjson':  instance.mylistjson ?? [],
      'Mydouble':  instance.Mydouble ?? 0.0,
      'dob': instance.dob != null ? instance.dob!.toIso8601String() : '',

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(TestDModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'mytime': instance.mytime != null ? instance.mytime!.toIso8601String() : '',
      'flage_cat':  instance.flage_cat ?? false,
      'mydate': instance.mydate != null ? instance.mydate!.toIso8601String() : '',
      'myyjson':  instance.myyjson ?? null,
      'mylistjson':  instance.mylistjson ?? [],
      'Mydouble':  instance.Mydouble ?? 0.0,
      'dob': instance.dob != null ? instance.dob!.toIso8601String() : '',


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  TestDModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.mytime = mapData['mytime'] == null ? null : DateTime.parse(mapData['mytime']);
    this.flage_cat = mapData['flage_cat'] ?? false;
    this.mydate = mapData['mydate'] == null ? null : DateTime.parse(mapData['mydate']);
    this.myyjson = mapData['myyjson']==''?null: mapData['myyjson'] ;
    this.mylistjson = mapData['mylistjson']==''?[]: mapData['mylistjson'] ;
    this.Mydouble = mapData['Mydouble'] ?? 0.0;
    this.dob = mapData['dob'] == null ? null : DateTime.parse(mapData['dob']);

  }

  TestDModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.mytime = mapData['mytime'] == null ? null : DateTime.parse(mapData['mytime']);
    this.flage_cat = mapData['flage_cat'] ?? false;
    this.mydate = mapData['mydate'] == null ? null : DateTime.parse(mapData['mydate']);
    this.myyjson = mapData['myyjson']==''?null: mapData['myyjson'] ;
    this.mylistjson = mapData['mylistjson']==''?[]: mapData['mylistjson'] ;
    this.Mydouble = mapData['Mydouble'] ?? 0.0;
    this.dob = mapData['dob'] == null ? null : DateTime.parse(mapData['dob']);

  }

  TestDModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.mytime = mapData['mytime'] == null ? null : DateTime.parse(mapData['mytime']);
    this.flage_cat = mapData['flage_cat'] ?? false;
    this.mydate = mapData['mydate'] == null ? null : DateTime.parse(mapData['mydate']);
    this.myyjson = mapData['myyjson']==''?null: mapData['myyjson'] ;
    this.mylistjson = mapData['mylistjson']==''?[]: mapData['mylistjson'] ;
    this.Mydouble = mapData['Mydouble'] ?? 0.0;
    this.dob = mapData['dob'] == null ? null : DateTime.parse(mapData['dob']);

    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
