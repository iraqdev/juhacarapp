import 'dart:typed_data';

import 'package:juhacar/model/ListotherRoleJuhacar.dart';
import 'package:juhacar/model/otherClass/OtherRoleJuhacarModel.dart';

import 'ListOtherRoleFull.dart';
import 'juhacarModels/MetaDataModel.dart';

class UserApp {
  ListOtherRoleFull lorFull = new ListOtherRoleFull();
  // Access the list of OtherRoleJuhacarModel
  List<OtherRoleJuhacarModel> listotherRoleJuhacar =
      ListotherRoleJuhacar().getRoles();

  UserApp(
      [this.id,
      this.SearchToken,
      this.token,
      this.isLink,
      this.NameUser,
      this.BirthDayUser,
      this.EmailUser,
      this.GenderUser,
      this.RegionCode,
      this.FullAddress,
      this.MobileUser,
      this.CivilIdentityNumber,
      this.role,
      this.urlImageAvatar,
      this.StoreUrlLogo,
      this.countryCode,
      this.created,
      this.lastchangesession,
      this.platformStr,
      this.idDevice,
      this.tokenFMC,
      this.LangApp,
      this.StatusFromAdmin,
      this.MutliPlatform,
      this.otherRoleFull,
      this.otherRoleJuhacar,
      this.StoreID,
      this.StoreName,
      this.isLock,
      this.online,
      this.time]);

  String? id;
  String? SearchToken;
  String? token = '';
  bool? isLink;
  String? NameUser;
  String? BirthDayUser;
  String? EmailUser;
  String? GenderUser;

  String? RegionCode;
  String? FullAddress;

  String? MobileUser;
  String? CivilIdentityNumber;
  String? role;
  Map<String, dynamic>? urlImageAvatar;
  String? countryCode;

  DateTime? created;
  DateTime? lastchangesession;
  String? platformStr;
  String? idDevice;
  String? tokenFMC;
  String? LangApp;
  int? StatusFromAdmin;
  int? MutliPlatform;

  //cimaline admin
  Map<dynamic, dynamic>? otherRoleFull;
  List<OtherRoleJuhacarModel>? otherRoleJuhacar;
  String? OrganizationID;

  String? StoreID;
  String? StoreName;
  Map<String, dynamic>? StoreUrlLogo;

  String? idInstitutionsModel;
  String? idBranchModel;

  String? InstitutionsModelName;

  bool? isLock;
  bool? online;
  String? time;

  Uint8List? datatoUpload;
  String? mime = '';
  int filesize = 0;
  bool isBusyForDelete = false;
  String password = '';
  int? AddEditMode = 0;
  String? AllFieldWantSearchToAdminOffice() {
    return this.NameUser.toString() +
        " " +
        this.EmailUser.toString() +
        " " +
        this.MobileUser.toString() +
        " " +
        this.NameUser.toString() +
        " ";
  }

  void setDynVal(String field, dynamic dynVal) {
    switch (field) {
      case 'StoreID':
        {
          this.StoreID = dynVal;
          break;
        }
      case 'StoreName':
        {
          this.StoreName = dynVal;
          break;
        }

      case 'idInstitutionsModel':
        {
          this.idInstitutionsModel = dynVal;
          break;
        }

      case 'idBranchModel':
        {
          this.idBranchModel = dynVal;
          break;
        }
      case 'urlImageAvatar':
        {
          this.urlImageAvatar = dynVal;
          break;
        }

      //StoreUrlLogo
      case 'StoreUrlLogo':
        {
          this.StoreUrlLogo = dynVal;
          break;
        }

      case 'NameUser':
        {
          this.NameUser = dynVal;
          break;
        }

      case 'RegionCode':
        {
          this.RegionCode = dynVal;
          break;
        }

      case 'FullAddress':
        {
          this.FullAddress = dynVal;
          break;
        }
      case 'GenderUser':
        {
          this.GenderUser = dynVal;
          break;
        }
      case 'otherRoleJuhacar':
        {
          this.otherRoleJuhacar = dynVal;
          break;
        }
      case 'LangApp':
        {
          this.LangApp = dynVal;
          break;
        }
    }
  }

  dynamic getDynVal(String field) {
    switch (field) {
      case 'StoreID':
        {
          return this.StoreID;
        }
      case 'StoreName':
        {
          return this.StoreName;
        }

      case 'idInstitutionsModel':
        {
          return this.idInstitutionsModel;
        }

      case 'idBranchModel':
        {
          return this.idBranchModel;
        }

      case 'urlImageAvatar':
        {
          return this.urlImageAvatar;
        }
      //StoreUrlLogo
      case 'StoreUrlLogo':
        {
          return this.StoreUrlLogo;
        }
      case 'NameUser':
        {
          return this.NameUser;
        }

      case 'RegionCode':
        {
          return this.RegionCode;
        }

      case 'FullAddress':
        {
          return this.FullAddress;
        }
      case 'GenderUser':
        {
          return this.GenderUser;
        }
      case 'otherRoleJuhacar':
        {
          return this.otherRoleJuhacar;
        }

      case 'LangApp':
        {
          return this.LangApp;
        }
    }
  }

  String getTransEnAr(String field, String loc) {
    switch (loc) {
      case 'en':
        {
          switch (field) {
            case 'StoreID':
              {
                return 'storeId';
              }
            case 'StoreName':
              {
                return 'StoreName';
              }

            default:
              return 'non';
          }
        }
      case 'ar':
        {
          switch (field) {
            case 'StoreID':
              {
                return 'StoreID';
              }
            case 'StoreName':
              {
                return 'StoreName';
              }

            default:
              return 'non';
          }
        }
      case 'kr':
        {
          switch (field) {
            case 'StoreID':
              {
                return 'storeId';
              }
            case 'StoreName':
              {
                return 'StoreName';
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
      'NameUser',
      'BirthDayUser',
      'EmailUser',
      'GenderUser',
      'MobileUser',
      'StoreName',
      'InstitutionsModelName',
      'created',
      'lastchangesession',
      'isLock'
    ];
  }

  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(UserApp instance) {
    List<dynamic> lOtherRoleJuhacar = [];
    try {
      instance.otherRoleJuhacar!.forEach((elemenOtherRoleJuhacar) {
        lOtherRoleJuhacar.add(elemenOtherRoleJuhacar.toJsonID());
      });
    } catch (exp) {
      lOtherRoleJuhacar = [];
    }
    return [
      instance.NameUser ?? '',
      instance.BirthDayUser ?? '',
      instance.EmailUser ?? '',
      instance.GenderUser ?? '',
      instance.MobileUser ?? '',
      instance.StoreName,
      lOtherRoleJuhacar,
      instance.InstitutionsModelName,
      instance.created != null ? instance.created!.toIso8601String() : '',
      instance.lastchangesession != null
          ? instance.lastchangesession!.toIso8601String()
          : '',
      instance.isLock ?? false,
    ];
  }

//instance
  Map<String, dynamic> toJsonAddNew() => _itemToJsonAddNew(this);
  Map<String, dynamic> _itemToJsonAddNew(UserApp instance) {
    if (instance.otherRoleFull == null) {
      instance.otherRoleFull = new Map<dynamic, dynamic>();
      lorFull.listOtherRoleItems.forEach((f) {
        instance.otherRoleFull![f] = false;
      });
    } else {
      lorFull.listOtherRoleItems.forEach((f) {
        if (instance.otherRoleFull![f] == null) {
          instance.otherRoleFull![f] = false;
        }
      });
    }
    List<dynamic> lOtherRoleJuhacar = [];
    try {
      instance.otherRoleJuhacar!.forEach((elemenOtherRoleJuhacar) {
        lOtherRoleJuhacar.add(elemenOtherRoleJuhacar.toJsonID());
      });
    } catch (exp) {
      lOtherRoleJuhacar = [];
    }

    return <String, dynamic>{
      'SearchToken': instance.SearchToken ?? '',

      'isLink': false, // instance.isLink??false,

      'NameUser': instance.NameUser ?? '',
      'BirthDayUser': instance.BirthDayUser ?? '',
      'EmailUser': instance.EmailUser ?? '',
      'GenderUser': instance.GenderUser ?? '',

      'RegionCode': instance.RegionCode ?? '',
      'FullAddress': instance.FullAddress ?? '',

      'MobileUser': instance.MobileUser ?? '',
      'CivilIdentityNumber': instance.CivilIdentityNumber ?? '',
      //CivilIdentityNumber
      'role': instance.role ?? '',
      'urlImageAvatar': instance.urlImageAvatar,
      'StoreUrlLogo': instance.StoreUrlLogo,
      'password': instance.password ?? 'F00tb@ll',
      'countryCode': instance.countryCode ?? '',
      'created':
          instance.created != null ? instance.created!.toIso8601String() : '',

      'lastchangesession': instance.lastchangesession != null
          ? instance.lastchangesession!.toIso8601String()
          : '',
      'platformStr': instance.platformStr ?? '',
      'idDevice': instance.idDevice ?? '',
      'tokenFMC': instance.tokenFMC ?? '',
      'LangApp': instance.LangApp ?? '',
      'StatusFromAdmin': instance.StatusFromAdmin ?? 0,
      'MutliPlatform': instance.MutliPlatform ?? 0,
      'otherRoleFull': instance.otherRoleFull ?? null,
      'otherRoleJuhacar': lOtherRoleJuhacar,

      'StoreID': instance.StoreID,
      'StoreName': instance.StoreName ?? '',
      'isLock': instance.isLock ?? false,
      'online': instance.online ?? false,
      'time': instance.time ?? '',
    };
  }

  Map<String, dynamic> toJson() => _itemToJson(this);
  Map<String, dynamic> _itemToJson(UserApp instance) {
    if (instance.otherRoleFull == null) {
      instance.otherRoleFull = new Map<dynamic, dynamic>();
      lorFull.listOtherRoleItems.forEach((f) {
        instance.otherRoleFull![f] = false;
      });
    } else {
      lorFull.listOtherRoleItems.forEach((f) {
        if (instance.otherRoleFull![f] == null) {
          instance.otherRoleFull![f] = false;
        }
      });
    }
    List<dynamic> lOtherRoleJuhacar = [];
    try {
      instance.otherRoleJuhacar!.forEach((elemenOtherRoleJuhacar) {
        lOtherRoleJuhacar.add(elemenOtherRoleJuhacar.toJsonID());
      });
    } catch (exp) {
      lOtherRoleJuhacar = [];
    }

    return <String, dynamic>{
      'SearchToken': instance.SearchToken ?? '',

      'isLink': instance.isLink ?? false,

      'NameUser': instance.NameUser ?? '',
      'BirthDayUser': instance.BirthDayUser ?? '',
      'EmailUser': instance.EmailUser ?? '',
      'GenderUser': instance.GenderUser ?? '',
      'RegionCode': instance.RegionCode ?? '',
      'FullAddress': instance.FullAddress ?? '',

      'MobileUser': instance.MobileUser ?? '',
      'CivilIdentityNumber': instance.CivilIdentityNumber ?? '',
      //CivilIdentityNumber
      'role': instance.role ?? '',
      'urlImageAvatar': instance.urlImageAvatar,
      'StoreUrlLogo': instance.StoreUrlLogo,
      'countryCode': instance.countryCode ?? '',
      // 'created':   null,
      'created': instance.created == null
          ? DateTime.now().toIso8601String()
          : instance.created!.toIso8601String(),
      'lastchangesession': instance.lastchangesession == null
          ? DateTime.now().toIso8601String()
          : instance.lastchangesession!.toIso8601String(),
      // 'lastchangesession':  null,
      'platformStr': instance.platformStr ?? '',
      'idDevice': instance.idDevice ?? '',
      'tokenFMC': instance.tokenFMC ?? '',
      'LangApp': instance.LangApp ?? '',
      'StatusFromAdmin': instance.StatusFromAdmin ?? 0,
      'MutliPlatform': instance.MutliPlatform ?? 0,
      'otherRoleFull': instance.otherRoleFull ?? null,
      'otherRoleJuhacar': lOtherRoleJuhacar,
      'StoreID': instance.StoreID ?? '',
      'StoreName': instance.StoreName ?? '',
      'isLock': instance.isLock ?? false,
      'online': instance.online ?? false,
      'time': instance.time ?? '',
    };
  }

//toJsonWithOutImage
  Map<String, dynamic> toJsonWithOutImage() => _itemtoJsonWithOutImage(this);
  Map<String, dynamic> _itemtoJsonWithOutImage(UserApp instance) {
    print('from convert :' + instance.role.toString());
    if (instance.otherRoleFull == null) {
      instance.otherRoleFull = new Map<dynamic, dynamic>();
      lorFull.listOtherRoleItems.forEach((f) {
        instance.otherRoleFull![f] = false;
      });
    } else {
      lorFull.listOtherRoleItems.forEach((f) {
        if (instance.otherRoleFull![f] == null) {
          instance.otherRoleFull![f] = false;
        }
      });
    }
    List<dynamic> lOtherRoleJuhacar = [];
    try {
      instance.otherRoleJuhacar!.forEach((elemenOtherRoleJuhacar) {
        lOtherRoleJuhacar.add(elemenOtherRoleJuhacar.toJsonID());
      });
    } catch (exp) {
      lOtherRoleJuhacar = [];
    }

    return <String, dynamic>{
      'SearchToken': instance.SearchToken ?? '',

      'isLink': instance.isLink ?? false,

      'NameUser': instance.NameUser ?? '',
      'BirthDayUser': instance.BirthDayUser ?? '',
      'EmailUser': instance.EmailUser ?? '',
      'GenderUser': instance.GenderUser ?? '',
      'RegionCode': instance.RegionCode ?? '',
      'FullAddress': instance.FullAddress ?? '',

      'MobileUser': instance.MobileUser ?? '',
      'CivilIdentityNumber': instance.CivilIdentityNumber ?? '',
      //CivilIdentityNumber
      'role': instance.role ?? '',

      'countryCode': instance.countryCode ?? '',
      'created': instance.created == null
          ? DateTime.now().toIso8601String()
          : instance.created!.toIso8601String(),
      'lastchangesession': instance.lastchangesession == null
          ? DateTime.now().toIso8601String()
          : instance.lastchangesession!.toIso8601String(),
      'platformStr': instance.platformStr ?? '',
      'idDevice': instance.idDevice ?? '',
      'tokenFMC': instance.tokenFMC ?? '',
      'LangApp': instance.LangApp ?? '',
      'StatusFromAdmin': instance.StatusFromAdmin ?? 0,
      'MutliPlatform': instance.MutliPlatform ?? 0,
      'otherRoleFull': instance.otherRoleFull ?? null,
      'otherRoleJuhacar': lOtherRoleJuhacar,
      'StoreID': instance.StoreID ?? '',
      'StoreName': instance.StoreName ?? '',
      'isLock': instance.isLock ?? false,
      'online': instance.online ?? false,
      'time': instance.time ?? '',
    };
  }

  Map<String, dynamic> toJsonID() => _itemtoJsonID(this);
  Map<String, dynamic> _itemtoJsonID(UserApp instance) {
    if (instance.otherRoleFull == null) {
      instance.otherRoleFull = new Map<dynamic, dynamic>();
      lorFull.listOtherRoleItems.forEach((f) {
        instance.otherRoleFull![f] = false;
      });
    } else {
      lorFull.listOtherRoleItems.forEach((f) {
        if (instance.otherRoleFull![f] == null) {
          instance.otherRoleFull![f] = false;
        }
      });
    }
    List<dynamic> lOtherRoleJuhacar = [];
    try {
      instance.otherRoleJuhacar!.forEach((elemenOtherRoleJuhacar) {
        lOtherRoleJuhacar.add(elemenOtherRoleJuhacar.toJsonID());
      });
    } catch (exp) {
      lOtherRoleJuhacar = [];
    }
    return <String, dynamic>{
      'id': instance.id,
      'SearchToken': instance.SearchToken ?? '',

      'isLink': instance.isLink ?? false,
      'NameUser': instance.NameUser ?? '',
      'BirthDayUser': instance.BirthDayUser ?? '',
      'EmailUser': instance.EmailUser ?? '',
      'GenderUser': instance.GenderUser ?? '',
      'RegionCode': instance.RegionCode ?? '',
      'FullAddress': instance.FullAddress ?? '',

      'MobileUser': instance.MobileUser ?? '',
      'CivilIdentityNumber': instance.CivilIdentityNumber ?? '',
      //CivilIdentityNumber
      'role': instance.role ?? '',
      'urlImageAvatar': instance.urlImageAvatar,
      'StoreUrlLogo': instance.StoreUrlLogo,
      'countryCode': instance.countryCode ?? '',
      'created': instance.created == null
          ? DateTime.now().toIso8601String()
          : instance.created!.toIso8601String(),
      'lastchangesession': instance.lastchangesession == null
          ? DateTime.now().toIso8601String()
          : instance.lastchangesession!.toIso8601String(),
      'platformStr': instance.platformStr ?? '',
      'idDevice': instance.idDevice ?? '',
      'tokenFMC': instance.tokenFMC ?? '',
      'LangApp': instance.LangApp ?? '',
      'StatusFromAdmin': instance.StatusFromAdmin ?? 0,
      'MutliPlatform': instance.MutliPlatform ?? 0,
      'otherRoleFull': instance.otherRoleFull ?? new Map<dynamic, dynamic>(),
      'otherRoleJuhacar': lOtherRoleJuhacar,
      'StoreID': instance.StoreID ?? '',
      'StoreName': instance.StoreName ?? '',
      'isLock': instance.isLock ?? false,
      'online': instance.online ?? false,
      'time': instance.time ?? '',
    };
  }


  Map<String, dynamic> toJsonIDAI() {
    List<dynamic> lOtherRoleJuhacar = [];
    try {
      otherRoleJuhacar!.forEach((elemenOtherRoleJuhacar) {
        lOtherRoleJuhacar.add(elemenOtherRoleJuhacar.toJsonID());
      });
    } catch (exp) {
      lOtherRoleJuhacar = [];
    }

    return <String, dynamic>{
      'id': id,
      'SearchToken': SearchToken ?? '',
      'isLink': isLink ?? false,
      'NameUser': NameUser ?? '',
      'BirthDayUser': BirthDayUser ?? '',
      'EmailUser': EmailUser ?? '',
      'GenderUser': GenderUser ?? '',
      'RegionCode': RegionCode ?? '',
      'FullAddress': FullAddress ?? '',
      'MobileUser': MobileUser ?? '',
      'CivilIdentityNumber': CivilIdentityNumber ?? '',
      'role': role ?? '',
      // Properly serialize urlImageAvatar and StoreUrlLogo
      // 'urlImageAvatar': urlImageAvatar != null ? MetaDataModel.fromMap(urlImageAvatar!).toJson() : MetaDataModel.staticToJsonID(),
      // 'StoreUrlLogo': StoreUrlLogo != null ? MetaDataModel.fromMap(StoreUrlLogo!).toJson() : MetaDataModel.staticToJsonID(),
      'urlImageAvatar': urlImageAvatar != null ? urlImageAvatar : MetaDataModel.staticToJsonID(),
      'StoreUrlLogo': StoreUrlLogo != null ? StoreUrlLogo : MetaDataModel.staticToJsonID(),

      'countryCode': countryCode ?? '',
      'created': created != null ? created!.toIso8601String() : DateTime.now().toIso8601String(),
      'lastchangesession': lastchangesession != null ? lastchangesession!.toIso8601String() : DateTime.now().toIso8601String(),
      'platformStr': platformStr ?? '',
      'idDevice': idDevice ?? '',
      'tokenFMC': tokenFMC ?? '',
      'LangApp': LangApp ?? '',
      'StatusFromAdmin': StatusFromAdmin ?? 0,
      'MutliPlatform': MutliPlatform ?? 0,
      'otherRoleFull': otherRoleFull ?? {},
      'otherRoleJuhacar': lOtherRoleJuhacar,
      'StoreID': StoreID ?? '',
      'StoreName': StoreName ?? '',
      'isLock': isLock ?? false,
      'online': online ?? false,
      'time': time ?? '',
    };
  }




  Map<String, dynamic> toJsonTokenFCM() => _itemtoJsonTokenFCM(this);
  Map<String, dynamic> _itemtoJsonTokenFCM(UserApp instance) {
    return <String, dynamic>{
      'id': instance.id,
      'tokenFMC': instance.tokenFMC ?? '',
    };
  }

  static String staticNameCollection() {
    return 'UserApp';
  }
  static String  urlImageAvatarFN () {
    return  'urlImageAvatar' ;
  }
  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'SearchToken': '',

      'isLink': false,
      'NameUser': '',
      'BirthDayUser': '',
      'EmailUser': '',
      'GenderUser': '',
      'RegionCode': '',
      'FullAddress': '',

      'MobileUser': '',
      'CivilIdentityNumber': '',
      //CivilIdentityNumber
      'role': '',
      'urlImageAvatar': {},
      'StoreUrlLogo': {},//NameUser//urlImageAvatar
      'countryCode': '',
      'created': DateTime.now()
          .toIso8601String(), //instance.lastchangesession==null  ?  DateTime.now().toIso8601String(): instance.lastchangesession!.toIso8601String(),
      'lastchangesession': DateTime.now().toIso8601String(),
      'platformStr': '',
      'idDevice': '',
      'tokenFMC': '',
      'LangApp': '',
      'StatusFromAdmin': 0,
      'MutliPlatform': 0,
      'otherRoleFull': null,
      'otherRoleJuhacar': [],

      'StoreID': '',
      'StoreName': '',
      'isLock': false,
      'online': false,
      'time': '',
    };
  }

  UserApp.fromMap(Map<String, dynamic> mapData) {
    print('try convert');
    this.id = mapData['id'];

    this.SearchToken = mapData['SearchToken'] ?? '';
    this.token = mapData['token'] ?? '';
    this.isLink = mapData['isLink'] ?? false;
    // this.password = mapData['password'] ?? '';
    this.NameUser = mapData['NameUser'] ?? '';
    this.BirthDayUser = mapData['BirthDayUser'] ?? '';
    this.EmailUser = mapData['EmailUser'] ?? '';
    this.GenderUser = mapData['GenderUser'] ?? '';
    this.RegionCode = mapData['RegionCode'] ?? '';
    this.FullAddress = mapData['FullAddress'] ?? '';

    this.MobileUser = mapData['MobileUser'] ?? '';
    this.CivilIdentityNumber = mapData['CivilIdentityNumber'] ?? '';

    this.role = mapData['role'] ?? 'user';

    // this.urlImageAvatar = (mapData['urlImageAvatar'] != null  && mapData['urlImageAvatar'] !='')?MetaDataModel.fromMap(mapData['urlImageAvatar']).toJsonID(): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()).toJsonID() ;
    // this.StoreUrlLogo = (mapData['StoreUrlLogo'] != null  && mapData['StoreUrlLogo'] !='')?MetaDataModel.fromMap(mapData['StoreUrlLogo']).toJsonID(): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()).toJsonID() ;

    if (mapData['urlImageAvatar'] != null && mapData['urlImageAvatar'] is Map<String, dynamic>) {
      this.urlImageAvatar = Map<String, dynamic>.from(mapData['urlImageAvatar']);
    } else {
      this.urlImageAvatar = MetaDataModel.staticToJsonID(); // Default value if null or invalid
    }

    // Handle StoreUrlLogo
    if (mapData['StoreUrlLogo'] != null && mapData['StoreUrlLogo'] is Map<String, dynamic>) {
      this.StoreUrlLogo = Map<String, dynamic>.from(mapData['StoreUrlLogo']);
    } else {
      this.StoreUrlLogo = MetaDataModel.staticToJsonID(); // Default value if null or invalid
    }
    this.countryCode = mapData['countryCode'] ?? '';
    this.created =
        mapData['created'] == null ? null : DateTime.parse(mapData['created']);
    //     : DateTime.fromMillisecondsSinceEpoch(
    //         mapData['created'].millisecondsSinceEpoch);
    this.lastchangesession = mapData['lastchangesession'] == null
        ? null
        : DateTime.parse(mapData['lastchangesession']);

    this.platformStr = mapData['platformStr'] ?? '';
    this.idDevice = mapData['idDevice'] ?? '';
    this.tokenFMC = mapData['tokenFMC'] ?? '';
    this.LangApp = mapData['LangApp'] ?? '';
    this.StatusFromAdmin = mapData['StatusFromAdmin'] ?? 0;
    this.MutliPlatform = mapData['MutliPlatform'] ?? 0;


    try {
      this.otherRoleJuhacar = [];
      print('from user 1');
      if (mapData['otherRoleJuhacar'] != null) {
        print('from user 2');
        if (mapData['otherRoleJuhacar'].runtimeType == List<dynamic>) {
          print('from user 3');
          //print('not else ListAttributes');
          List<dynamic> ld = mapData['otherRoleJuhacar'];

          List<Map<String, dynamic>>? lmd = [];
          ld.forEach((element) {
            if (element != null) {
              lmd.add(element);
            }
          });
          List<OtherRoleJuhacarModel>? LisOtherRoleJuhacarModeltmp = [];
          lmd.forEach((element) {
            OtherRoleJuhacarModel otherRoleJuhacarModel =
                new OtherRoleJuhacarModel.fromMap(element);
            LisOtherRoleJuhacarModeltmp.add(otherRoleJuhacarModel);
          });
          this.otherRoleJuhacar = LisOtherRoleJuhacarModeltmp.toList();
        } else {
          print('else otherRoleJuhacar');
          this.otherRoleJuhacar = mapData['otherRoleJuhacar'];
        }

        List<OtherRoleJuhacarModel> mostAddTmp = [];
        this.listotherRoleJuhacar.forEach((actionRoleJuhacar) {

          bool tst = false;
          OtherRoleJuhacarModel otherRoleJuhacarModel = OtherRoleJuhacarModel.fromMap(actionRoleJuhacar.toJsonID());
            otherRoleJuhacar!.forEach((actionBasicRoleJuhacar) {

            if (actionRoleJuhacar.role.toString() == actionBasicRoleJuhacar.role.toString()) {
              tst = true;
            }
          });
          if (tst == false) {
            mostAddTmp.add(otherRoleJuhacarModel);
          }
        });
        if (mostAddTmp.length > 0) {

          this.otherRoleJuhacar!.addAll(mostAddTmp);
        }
      } else {
        this.otherRoleJuhacar = listotherRoleJuhacar;
      }
    } catch (exp) {
      this.otherRoleJuhacar = listotherRoleJuhacar;
    }
    this.StoreID = mapData['StoreID'] ?? '';
    this.StoreName = mapData['StoreName'] ?? '';
    this.isLock = mapData['isLock'] ?? false;
    this.online = mapData['online'] ?? false;
    this.time = mapData['time'] ?? '';
  }
  UserApp.fromMapID(String? did, Map<String, dynamic> mapData) {
   try{
     this.id = did;


     this.SearchToken = mapData['SearchToken'] ?? '';
     this.token = mapData['token'] ?? '';
     this.isLink = mapData['isLink'] ?? false;
     // this.password = mapData['password'] ?? '';
     this.NameUser = mapData['NameUser'] ?? '';
     this.BirthDayUser = mapData['BirthDayUser'] ?? '';
     this.EmailUser = mapData['EmailUser'] ?? '';
     this.GenderUser = mapData['GenderUser'] ?? '';
     this.RegionCode = mapData['RegionCode'] ?? '';
     this.FullAddress = mapData['FullAddress'] ?? '';

     this.MobileUser = mapData['MobileUser'] ?? '';
     this.CivilIdentityNumber = mapData['CivilIdentityNumber'] ?? '';

     this.role = mapData['role'] ?? 'user';
     // this.urlImageAvatar = (mapData['urlImageAvatar'] != null  && mapData['urlImageAvatar'] !='')?MetaDataModel.fromMap(mapData['urlImageAvatar']).toJsonID(): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()).toJsonID() ;
     // // this.urlImageAvatar = mapData['urlImageAvatar'] == null ? null : mapData['urlImageAvatar'];
     // //this.StoreUrlLogo = mapData['StoreUrlLogo'] == null? null : mapData['StoreUrlLogo'];
     // this.StoreUrlLogo = (mapData['StoreUrlLogo'] != null  && mapData['StoreUrlLogo'] !='')?MetaDataModel.fromMap(mapData['StoreUrlLogo']).toJsonID(): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()).toJsonID() ;

     if (mapData['urlImageAvatar'] != null && mapData['urlImageAvatar'] is Map<String, dynamic>) {
       this.urlImageAvatar = Map<String, dynamic>.from(mapData['urlImageAvatar']);
     } else {
       this.urlImageAvatar = MetaDataModel.staticToJsonID(); // Default value if null or invalid
     }

     // Handle StoreUrlLogo
     if (mapData['StoreUrlLogo'] != null && mapData['StoreUrlLogo'] is Map<String, dynamic>) {
       this.StoreUrlLogo = Map<String, dynamic>.from(mapData['StoreUrlLogo']);
     } else {
       this.StoreUrlLogo = MetaDataModel.staticToJsonID(); // Default value if null or invalid
     }

     this.countryCode = mapData['countryCode'] ?? '';
     this.created = mapData['created'] == null ? null : DateTime.parse(mapData['created']);

     this.lastchangesession = mapData['lastchangesession'] == null
         ? null
         : DateTime.parse(mapData['lastchangesession']);

     this.platformStr = mapData['platformStr'] ?? '';
     this.idDevice = mapData['idDevice'] ?? '';
     this.tokenFMC = mapData['tokenFMC'] ?? '';
     this.LangApp = mapData['LangApp'] ?? '';
     this.StatusFromAdmin = mapData['StatusFromAdmin'] ?? 0;
     this.MutliPlatform = mapData['MutliPlatform'] ?? 0;



     try {
       this.otherRoleJuhacar = [];
       print('from user 1');
       if (mapData['otherRoleJuhacar'] != null) {
         print('from user 2');
         if (mapData['otherRoleJuhacar'].runtimeType == List<dynamic>) {
           print('from user 3');
           //print('not else ListAttributes');
           List<dynamic> ld = mapData['otherRoleJuhacar'];

           List<Map<String, dynamic>>? lmd = [];
           ld.forEach((element) {
             if (element != null) {
               lmd.add(element);
             }
           });
           List<OtherRoleJuhacarModel>? LisOtherRoleJuhacarModeltmp = [];
           lmd.forEach((element) {
             OtherRoleJuhacarModel otherRoleJuhacarModel =
             new OtherRoleJuhacarModel.fromMap(element);
             LisOtherRoleJuhacarModeltmp.add(otherRoleJuhacarModel);
           });
           this.otherRoleJuhacar = LisOtherRoleJuhacarModeltmp.toList();
         } else {
           print('else otherRoleJuhacar');
           this.otherRoleJuhacar = mapData['otherRoleJuhacar'];
         }

         List<OtherRoleJuhacarModel> mostAddTmp = [];
         this.listotherRoleJuhacar.forEach((actionRoleJuhacar) {

           bool tst = false;
           OtherRoleJuhacarModel otherRoleJuhacarModel = OtherRoleJuhacarModel.fromMap(actionRoleJuhacar.toJsonID());
           otherRoleJuhacar!.forEach((actionBasicRoleJuhacar) {

             if (actionRoleJuhacar.role.toString() == actionBasicRoleJuhacar.role.toString()) {
               tst = true;
             }
           });
           if (tst == false) {
             mostAddTmp.add(otherRoleJuhacarModel);
           }
         });
         if (mostAddTmp.length > 0) {

           this.otherRoleJuhacar!.addAll(mostAddTmp);
         }
       } else {
         this.otherRoleJuhacar = listotherRoleJuhacar;
       }
     } catch (exp) {
       this.otherRoleJuhacar = listotherRoleJuhacar;
     }
     this.StoreID = mapData['StoreID'] ?? '';
     this.StoreName = mapData['StoreName'] ?? '';
     this.isLock = mapData['isLock'] ?? false;
     this.online = mapData['online'] ?? false;
     this.time = mapData['time'] ?? '';
   }catch(exprr){print(exprr.toString());}

  }
}
