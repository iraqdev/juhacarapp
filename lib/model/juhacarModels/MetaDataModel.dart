

class MetaDataModel {

  MetaDataModel(
      [
        this.id,
        this.Index,
        this.filename,
        this.filesize,
        this.filetypa,
this.mime
      ]);

  String? id;
  int? Index;
  String? filename;
  int? filesize;
  String? filetypa;
  String?  mime;


  double? aspectRatio =0;
  int heightMedia=0;
  int widthMedia=0;
  int durationMedia=0;
  double sizeMedia=0;
  int checkAspectRatio=0;

  String mainBase64='';
  String thumbnailBase64='';


  // File? photoF;
  // Uint8List? datatoUpload;
  // Uint8List? thumbaleDatatoUpload;
  // String? mime = '';
  // int filesize = 0;
  // bool isBusyForDelete = false;
  // int AddEditMode=1;
  // bool checkForDelete = false;
  // bool checkForUpdate = false;


  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }
  static String staticNameCollection() {
    return 'MetaDataModel';
  }

  static String  idFN () {
    return  'id' ;
  }
  static String  IndexFN () {
    return  'Index' ;
  }
  static String  filenameFN () {
    return  'filename' ;
  }
  static String  filesizeFN () {
    return  'filesize' ;
  }
  static String  filetypaFN () {
    return  'filetypa' ;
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


      case 'filename':
        {
          this.filename = dynVal;
          break;
        }


      case 'filesize':
        {
          this.filesize = dynVal;
          break;
        }


      case 'filetypa':
        {
          this.filetypa = dynVal;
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


      case 'filename':
        {
          return this.filename;
        }


      case 'filesize':
        {
          return this.filesize;
        }


      case 'filetypa':
        {
          return this.filetypa;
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


            case 'filename':
              {
                return '';
              }


            case 'filesize':
              {
                return '';
              }


            case 'filetypa':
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


            case 'filename':
              {
                return '';
              }


            case 'filesize':
              {
                return '';
              }


            case 'filetypa':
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


            case 'filename':
              {
                return '';
              }


            case 'filesize':
              {
                return '';
              }


            case 'filetypa':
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
      'filename',
      'filesize',
      'filetypa',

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
      'filename': '',
      'filesize': 0,
      'filetypa': '',
      'mime':''

    };
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(MetaDataModel instance) {

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.filename ?? '',
      instance.filesize ?? 0,
      instance.filetypa ?? '',
      instance.mime ??''


    ];
  }


  // Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  // Map<String, dynamic>  _itemtoJson(MetaDataModel   instance) {
  //
  //   return  <String, dynamic>{
  //
  //     'Index':  instance.Index ?? 0,
  //     'filename':  instance.filename ?? '',
  //     'filesize':  instance.filesize ?? 0,
  //     'filetypa':  instance.filetypa ?? '',
  //     'mime':  instance.mime ??''
  //
  //     //without id
  //   };
  // }
  Map<String, dynamic> toJson() => _itemtoJson(this);

  Map<String, dynamic> _itemtoJson(MetaDataModel instance) {
    return <String, dynamic>{
      'Index': instance.Index ?? 0,
      'filename': instance.filename ?? '',
      'filesize': instance.filesize ?? 0,
      'filetypa': instance.filetypa ?? '',
      'mime': instance.mime ?? ''
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(MetaDataModel   instance) {

    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'filename':  instance.filename ?? '',
      'filesize':  instance.filesize ?? 0,
      'filetypa':  instance.filetypa ?? '',
      'mime':  instance.mime ??''
      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(MetaDataModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'filename':  instance.filename ?? '',
      'filesize':  instance.filesize ?? 0,
      'filetypa':  instance.filetypa ?? '',
      'mime':  instance.mime ??''
      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(MetaDataModel   instance) {

    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'filename':  instance.filename ?? '',
      'filesize':  instance.filesize ?? 0,
      'filetypa':  instance.filetypa ?? '',
      'mime':  instance.mime ??''

      // 'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  MetaDataModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.filename = mapData['filename'] ?? '';
    this.filesize = mapData['filesize'] ?? 0;
    this.filetypa = mapData['filetypa'] ?? '';
    this.mime = mapData['mime'] ?? '';

  }

  MetaDataModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.filename = mapData['filename'] ?? '';
    this.filesize = mapData['filesize'] ?? 0;
    this.filetypa = mapData['filetypa'] ?? '';
    this.mime = mapData['mime'] ?? '';
  }

  MetaDataModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.filename = mapData['filename'] ?? '';
    this.filesize = mapData['filesize'] ?? 0;
    this.filetypa = mapData['filetypa'] ?? '';
    this.mime = mapData['mime'] ?? '';
    // this.datatoUpload  = mapData['datatoUpload'] ;
    // this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
