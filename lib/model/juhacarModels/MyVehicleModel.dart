import 'dart:typed_data';

class MyVehicleModel {

  MyVehicleModel(
      [
        this.id,
        this.Index,
        this.UserId,
        this.LCD,
        this.VehicleType,
        this.BodyStyle,
        this.MakeBrand,
        this.VehicleModel,
        this.YearMake,
        this.CarColor,
        this.RegionalSpecifications,
        this.ExternalSpecifications,
        this.InternalSpecifications,
        this.FuelType,
        this.TransmissionType,
        this.PaintCondition,
        this.ChassisCondition,
        this.Odometer,
        this.Country,
        this.DrivingTrain,
        this.Cylinder,
        this.EngineSize,
        this.EngineType,
        this.TypePlateNumber,
        this.DamageType,
        this.CustomsStatus,
        this.VINChassisNumber,
        this.nikeName,
        this.SweetForUsed,
        this.GalleryOfImages,

      ]);

  String? id;
  int? Index;
  String? UserId;
  DateTime? LCD;
  String? VehicleType;
  String? BodyStyle;
  String? MakeBrand;
  String? VehicleModel;
  int? YearMake;
  String? CarColor;
  String? RegionalSpecifications;
  String? ExternalSpecifications;
  String? InternalSpecifications;
  String? FuelType;
  String? TransmissionType;
  String? PaintCondition;
  String? ChassisCondition;
  int? Odometer;
  String? Country;
  String? DrivingTrain;
  String? Cylinder;
  String? EngineSize;
  String? EngineType;
  String? TypePlateNumber;
  String? DamageType;
  String? CustomsStatus;
  String? VINChassisNumber;
  String? nikeName;
  String? SweetForUsed;
  List<Map<String, dynamic>>? GalleryOfImages;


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
    return 'MyVehicleModel';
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
  static String  LCDFN () {
    return  'LCD' ;
  }
  static String  VehicleTypeFN () {
    return  'VehicleType' ;
  }
  static String  BodyStyleFN () {
    return  'BodyStyle' ;
  }
  static String  MakeBrandFN () {
    return  'MakeBrand' ;
  }
  static String  VehicleModelFN () {
    return  'VehicleModel' ;
  }
  static String  YearMakeFN () {
    return  'YearMake' ;
  }
  static String  CarColorFN () {
    return  'CarColor' ;
  }
  static String  RegionalSpecificationsFN () {
    return  'RegionalSpecifications' ;
  }
  static String  ExternalSpecificationsFN () {
    return  'ExternalSpecifications' ;
  }
  static String  InternalSpecificationsFN () {
    return  'InternalSpecifications' ;
  }
  static String  FuelTypeFN () {
    return  'FuelType' ;
  }
  static String  TransmissionTypeFN () {
    return  'TransmissionType' ;
  }
  static String  PaintConditionFN () {
    return  'PaintCondition' ;
  }
  static String  ChassisConditionFN () {
    return  'ChassisCondition' ;
  }
  static String  OdometerFN () {
    return  'Odometer' ;
  }
  static String  CountryFN () {
    return  'Country' ;
  }
  static String  DrivingTrainFN () {
    return  'DrivingTrain' ;
  }
  static String  CylinderFN () {
    return  'Cylinder' ;
  }
  static String  EngineSizeFN () {
    return  'EngineSize' ;
  }
  static String  EngineTypeFN () {
    return  'EngineType' ;
  }
  static String  TypePlateNumberFN () {
    return  'TypePlateNumber' ;
  }
  static String  DamageTypeFN () {
    return  'DamageType' ;
  }
  static String  CustomsStatusFN () {
    return  'CustomsStatus' ;
  }
  static String  VINChassisNumberFN () {
    return  'VINChassisNumber' ;
  }
  static String  nikeNameFN () {
    return  'nikeName' ;
  }
  static String  SweetForUsedFN () {
    return  'SweetForUsed' ;
  }
  static String  GalleryOfImagesFN () {
    return  'GalleryOfImages' ;
  }




  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'UserId': '',
      'LCD': DateTime.now().toIso8601String(),
      'VehicleType': '',
      'BodyStyle': '',
      'MakeBrand': '',
      'VehicleModel': '',
      'YearMake': 0,
      'CarColor': '',
      'RegionalSpecifications': '',
      'ExternalSpecifications': '',
      'InternalSpecifications': '',
      'FuelType': '',
      'TransmissionType': '',
      'PaintCondition': '',
      'ChassisCondition': '',
      'Odometer': 0,
      'Country': '',
      'DrivingTrain': '',
      'Cylinder': '',
      'EngineSize': '',
      'EngineType': '',
      'TypePlateNumber': '',
      'DamageType': '',
      'CustomsStatus': '',
      'VINChassisNumber': '',
      'nikeName': '',
      'SweetForUsed': '',
      'GalleryOfImages':[],

    };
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


      case 'LCD':
        {
          this.LCD = dynVal;
          break;
        }


      case 'VehicleType':
        {
          this.VehicleType = dynVal;
          break;
        }


      case 'BodyStyle':
        {
          this.BodyStyle = dynVal;
          break;
        }


      case 'MakeBrand':
        {
          this.MakeBrand = dynVal;
          break;
        }


      case 'VehicleModel':
        {
          this.VehicleModel = dynVal;
          break;
        }


      case 'YearMake':
        {
          this.YearMake = dynVal;
          break;
        }


      case 'CarColor':
        {
          this.CarColor = dynVal;
          break;
        }


      case 'RegionalSpecifications':
        {
          this.RegionalSpecifications = dynVal;
          break;
        }


      case 'ExternalSpecifications':
        {
          this.ExternalSpecifications = dynVal;
          break;
        }


      case 'InternalSpecifications':
        {
          this.InternalSpecifications = dynVal;
          break;
        }


      case 'FuelType':
        {
          this.FuelType = dynVal;
          break;
        }


      case 'TransmissionType':
        {
          this.TransmissionType = dynVal;
          break;
        }


      case 'PaintCondition':
        {
          this.PaintCondition = dynVal;
          break;
        }


      case 'ChassisCondition':
        {
          this.ChassisCondition = dynVal;
          break;
        }


      case 'Odometer':
        {
          this.Odometer = dynVal;
          break;
        }


      case 'Country':
        {
          this.Country = dynVal;
          break;
        }


      case 'DrivingTrain':
        {
          this.DrivingTrain = dynVal;
          break;
        }


      case 'Cylinder':
        {
          this.Cylinder = dynVal;
          break;
        }


      case 'EngineSize':
        {
          this.EngineSize = dynVal;
          break;
        }


      case 'EngineType':
        {
          this.EngineType = dynVal;
          break;
        }


      case 'TypePlateNumber':
        {
          this.TypePlateNumber = dynVal;
          break;
        }


      case 'DamageType':
        {
          this.DamageType = dynVal;
          break;
        }


      case 'CustomsStatus':
        {
          this.CustomsStatus = dynVal;
          break;
        }


      case 'VINChassisNumber':
        {
          this.VINChassisNumber = dynVal;
          break;
        }


      case 'nikeName':
        {
          this.nikeName = dynVal;
          break;
        }


      case 'SweetForUsed':
        {
          this.SweetForUsed = dynVal;
          break;
        }


      case 'GalleryOfImages':
        {
          this.GalleryOfImages = dynVal;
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


      case 'LCD':
        {
          return this.LCD;
        }


      case 'VehicleType':
        {
          return this.VehicleType;
        }


      case 'BodyStyle':
        {
          return this.BodyStyle;
        }


      case 'MakeBrand':
        {
          return this.MakeBrand;
        }


      case 'VehicleModel':
        {
          return this.VehicleModel;
        }


      case 'YearMake':
        {
          return this.YearMake;
        }


      case 'CarColor':
        {
          return this.CarColor;
        }


      case 'RegionalSpecifications':
        {
          return this.RegionalSpecifications;
        }


      case 'ExternalSpecifications':
        {
          return this.ExternalSpecifications;
        }


      case 'InternalSpecifications':
        {
          return this.InternalSpecifications;
        }


      case 'FuelType':
        {
          return this.FuelType;
        }


      case 'TransmissionType':
        {
          return this.TransmissionType;
        }


      case 'PaintCondition':
        {
          return this.PaintCondition;
        }


      case 'ChassisCondition':
        {
          return this.ChassisCondition;
        }


      case 'Odometer':
        {
          return this.Odometer;
        }


      case 'Country':
        {
          return this.Country;
        }


      case 'DrivingTrain':
        {
          return this.DrivingTrain;
        }


      case 'Cylinder':
        {
          return this.Cylinder;
        }


      case 'EngineSize':
        {
          return this.EngineSize;
        }


      case 'EngineType':
        {
          return this.EngineType;
        }


      case 'TypePlateNumber':
        {
          return this.TypePlateNumber;
        }


      case 'DamageType':
        {
          return this.DamageType;
        }


      case 'CustomsStatus':
        {
          return this.CustomsStatus;
        }


      case 'VINChassisNumber':
        {
          return this.VINChassisNumber;
        }


      case 'nikeName':
        {
          return this.nikeName;
        }


      case 'SweetForUsed':
        {
          return this.SweetForUsed;
        }


      case 'GalleryOfImages':
        {
          return this.GalleryOfImages;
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
                return 'id';
              }


            case 'Index':
              {
                return '#';
              }


            case 'UserId':
              {
                return 'UserId';
              }


            case 'LCD':
              {
                return 'lcd';
              }


            case 'VehicleType':
              {
                return 'Vehicle Type';
              }


            case 'BodyStyle':
              {
                return 'Body Style';
              }


            case 'MakeBrand':
              {
                return 'Make';
              }


            case 'VehicleModel':
              {
                return 'Model';
              }


            case 'YearMake':
              {
                return 'Year Make';
              }


            case 'CarColor':
              {
                return 'Car color';
              }


            case 'RegionalSpecifications':
              {
                return 'Regional specifications';
              }


            case 'ExternalSpecifications':
              {
                return 'External specifications';
              }


            case 'InternalSpecifications':
              {
                return 'Internal specifications';
              }


            case 'FuelType':
              {
                return 'Fuel type';
              }


            case 'TransmissionType':
              {
                return 'Transmission type';
              }


            case 'PaintCondition':
              {
                return 'Paint condition';
              }


            case 'ChassisCondition':
              {
                return 'Chassis condition';
              }


            case 'Odometer':
              {
                return 'Odometer';
              }


            case 'Country':
              {
                return 'Country';
              }


            case 'DrivingTrain':
              {
                return 'Driving train';
              }


            case 'Cylinder':
              {
                return 'Cylinder';
              }


            case 'EngineSize':
              {
                return 'Engine size';
              }


            case 'EngineType':
              {
                return 'Engine type';
              }


            case 'TypePlateNumber':
              {
                return 'Type of plate number';
              }


            case 'DamageType':
              {
                return 'Damage Type';
              }


            case 'CustomsStatus':
              {
                return 'Customs status';
              }


            case 'VINChassisNumber':
              {
                return 'VIN/Lot Chassis number';
              }


            case 'nikeName':
              {
                return 'nickname';
              }


            case 'SweetForUsed':
              {
                return 'Sweet for';
              }


            case 'GalleryOfImages':
              {
                return 'gallery of images';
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
                return 'id';
              }


            case 'Index':
              {
                return '#';
              }


            case 'UserId':
              {
                return 'UserId';
              }


            case 'LCD':
              {
                return 'lcd';
              }


            case 'VehicleType':
              {
                return 'نوع المركبة';
              }


            case 'BodyStyle':
              {
                return 'نمط الجسم';
              }


            case 'MakeBrand':
              {
                return 'الماركة';
              }


            case 'VehicleModel':
              {
                return 'الطراز';
              }


            case 'YearMake':
              {
                return 'سنة الصنع';
              }


            case 'CarColor':
              {
                return 'لون السيارة';
              }


            case 'RegionalSpecifications':
              {
                return 'المواصفات الإقليمية';
              }


            case 'ExternalSpecifications':
              {
                return 'المواصفات الخارجية';
              }


            case 'InternalSpecifications':
              {
                return 'المواصفات الداخلية';
              }


            case 'FuelType':
              {
                return 'نوع الوقود';
              }


            case 'TransmissionType':
              {
                return 'ناقل الحركة الكير';
              }


            case 'PaintCondition':
              {
                return 'حالة الطلاء';
              }


            case 'ChassisCondition':
              {
                return 'حالة الهيكل';
              }


            case 'Odometer':
              {
                return 'عداد الكيلومتر';
              }


            case 'Country':
              {
                return 'البلد المنشآ';
              }


            case 'DrivingTrain':
              {
                return 'نظام السحب والدفع';
              }


            case 'Cylinder':
              {
                return 'السلندر';
              }


            case 'EngineSize':
              {
                return 'حجم المحرك';
              }


            case 'EngineType':
              {
                return 'نوع المحرك';
              }


            case 'TypePlateNumber':
              {
                return 'نوع الرقم المروري';
              }


            case 'DamageType':
              {
                return 'نوع الضرر';
              }


            case 'CustomsStatus':
              {
                return 'الحالة الجمركية';
              }


            case 'VINChassisNumber':
              {
                return 'VIN/Lot رقم الشاصي';
              }


            case 'nikeName':
              {
                return 'الكنية';
              }


            case 'SweetForUsed':
              {
                return 'ملائم للاستخدام';
              }


            case 'GalleryOfImages':
              {
                return 'معرض الصور';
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
                return 'id';
              }


            case 'Index':
              {
                return '#';
              }


            case 'UserId':
              {
                return 'UserId';
              }


            case 'LCD':
              {
                return 'lcd';
              }


            case 'VehicleType':
              {
                return 'نوع المركبة';
              }


            case 'BodyStyle':
              {
                return 'نمط الجسم';
              }


            case 'MakeBrand':
              {
                return 'الماركة';
              }


            case 'VehicleModel':
              {
                return 'الطراز';
              }


            case 'YearMake':
              {
                return 'سنة الصنع';
              }


            case 'CarColor':
              {
                return 'لون السيارة';
              }


            case 'RegionalSpecifications':
              {
                return 'المواصفات الإقليمية';
              }


            case 'ExternalSpecifications':
              {
                return 'المواصفات الخارجية';
              }


            case 'InternalSpecifications':
              {
                return 'المواصفات الداخلية';
              }


            case 'FuelType':
              {
                return 'نوع الوقود';
              }


            case 'TransmissionType':
              {
                return 'ناقل الحركة الكير';
              }


            case 'PaintCondition':
              {
                return 'حالة الطلاء';
              }


            case 'ChassisCondition':
              {
                return 'حالة الهيكل';
              }


            case 'Odometer':
              {
                return 'عداد الكيلومتر';
              }


            case 'Country':
              {
                return 'البلد المنشآ';
              }


            case 'DrivingTrain':
              {
                return 'نظام السحب والدفع';
              }


            case 'Cylinder':
              {
                return 'السلندر';
              }


            case 'EngineSize':
              {
                return 'حجم المحرك';
              }


            case 'EngineType':
              {
                return 'نوع المحرك';
              }


            case 'TypePlateNumber':
              {
                return 'نوع الرقم المروري';
              }


            case 'DamageType':
              {
                return 'نوع الضرر';
              }


            case 'CustomsStatus':
              {
                return 'الحالة الجمركية';
              }


            case 'VINChassisNumber':
              {
                return 'VIN/Lot رقم الشاصي';
              }


            case 'nikeName':
              {
                return 'الكنية';
              }


            case 'SweetForUsed':
              {
                return 'ملائم للاستخدام';
              }


            case 'GalleryOfImages':
              {
                return 'معرض الصور';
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
      'LCD',
      'VehicleType',
      'BodyStyle',
      'MakeBrand',
      'VehicleModel',
      'YearMake',
      'CarColor',
      'RegionalSpecifications',
      'ExternalSpecifications',
      'InternalSpecifications',
      'FuelType',
      'TransmissionType',
      'PaintCondition',
      'ChassisCondition',
      'Odometer',
      'Country',
      'DrivingTrain',
      'Cylinder',
      'EngineSize',
      'EngineType',
      'TypePlateNumber',
      'DamageType',
      'CustomsStatus',
      'VINChassisNumber',
      'nikeName',
      'SweetForUsed',
      'GalleryOfImages',

    ];
  }
  static List<String> ListWhoFromLocal() {
    return [
      'VehicleType',
      'BodyStyle',
      'MakeBrand',
      'VehicleModel',
      'YearMake',
      'CarColor',
      'RegionalSpecifications',
      'ExternalSpecifications',
      'InternalSpecifications',
      'FuelType',
      'TransmissionType',
      'PaintCondition',
      'ChassisCondition',
      'Country',
      'DrivingTrain',
      'Cylinder',
      'EngineSize',
      'EngineType',
      'TypePlateNumber',
      'DamageType',
      'CustomsStatus',
      'SweetForUsed',


    ];
  }


  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(MyVehicleModel instance) {
    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.UserId ?? '',
      instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      instance.VehicleType ?? '',
      instance.BodyStyle ?? '',
      instance.MakeBrand ?? '',
      instance.VehicleModel ?? '',
      instance.YearMake ?? 0,
      instance.CarColor ?? '',
      instance.RegionalSpecifications ?? '',
      instance.ExternalSpecifications ?? '',
      instance.InternalSpecifications ?? '',
      instance.FuelType ?? '',
      instance.TransmissionType ?? '',
      instance.PaintCondition ?? '',
      instance.ChassisCondition ?? '',
      instance.Odometer ?? 0,
      instance.Country ?? '',
      instance.DrivingTrain ?? '',
      instance.Cylinder ?? '',
      instance.EngineSize ?? '',
      instance.EngineType ?? '',
      instance.TypePlateNumber ?? '',
      instance.DamageType ?? '',
      instance.CustomsStatus ?? '',
      instance.VINChassisNumber ?? '',
      instance.nikeName ?? '',
      instance.SweetForUsed ?? '',
      instance.GalleryOfImages ?? [],


    ];
  }


  Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(MyVehicleModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'VehicleType':  instance.VehicleType ?? '',
      'BodyStyle':  instance.BodyStyle ?? '',
      'MakeBrand':  instance.MakeBrand ?? '',
      'VehicleModel':  instance.VehicleModel ?? '',
      'YearMake':  instance.YearMake ?? 0,
      'CarColor':  instance.CarColor ?? '',
      'RegionalSpecifications':  instance.RegionalSpecifications ?? '',
      'ExternalSpecifications':  instance.ExternalSpecifications ?? '',
      'InternalSpecifications':  instance.InternalSpecifications ?? '',
      'FuelType':  instance.FuelType ?? '',
      'TransmissionType':  instance.TransmissionType ?? '',
      'PaintCondition':  instance.PaintCondition ?? '',
      'ChassisCondition':  instance.ChassisCondition ?? '',
      'Odometer':  instance.Odometer ?? 0,
      'Country':  instance.Country ?? '',
      'DrivingTrain':  instance.DrivingTrain ?? '',
      'Cylinder':  instance.Cylinder ?? '',
      'EngineSize':  instance.EngineSize ?? '',
      'EngineType':  instance.EngineType ?? '',
      'TypePlateNumber':  instance.TypePlateNumber ?? '',
      'DamageType':  instance.DamageType ?? '',
      'CustomsStatus':  instance.CustomsStatus ?? '',
      'VINChassisNumber':  instance.VINChassisNumber ?? '',
      'nikeName':  instance.nikeName ?? '',
      'SweetForUsed':  instance.SweetForUsed ?? '',
      'GalleryOfImages':  instance.GalleryOfImages ?? [],

      //without id
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(MyVehicleModel   instance) {
    return  <String, dynamic>{
      'id':  instance.id ?? '',
      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'VehicleType':  instance.VehicleType ?? '',
      'BodyStyle':  instance.BodyStyle ?? '',
      'MakeBrand':  instance.MakeBrand ?? '',
      'VehicleModel':  instance.VehicleModel ?? '',
      'YearMake':  instance.YearMake ?? 0,
      'CarColor':  instance.CarColor ?? '',
      'RegionalSpecifications':  instance.RegionalSpecifications ?? '',
      'ExternalSpecifications':  instance.ExternalSpecifications ?? '',
      'InternalSpecifications':  instance.InternalSpecifications ?? '',
      'FuelType':  instance.FuelType ?? '',
      'TransmissionType':  instance.TransmissionType ?? '',
      'PaintCondition':  instance.PaintCondition ?? '',
      'ChassisCondition':  instance.ChassisCondition ?? '',
      'Odometer':  instance.Odometer ?? 0,
      'Country':  instance.Country ?? '',
      'DrivingTrain':  instance.DrivingTrain ?? '',
      'Cylinder':  instance.Cylinder ?? '',
      'EngineSize':  instance.EngineSize ?? '',
      'EngineType':  instance.EngineType ?? '',
      'TypePlateNumber':  instance.TypePlateNumber ?? '',
      'DamageType':  instance.DamageType ?? '',
      'CustomsStatus':  instance.CustomsStatus ?? '',
      'VINChassisNumber':  instance.VINChassisNumber ?? '',
      'nikeName':  instance.nikeName ?? '',
      'SweetForUsed':  instance.SweetForUsed ?? '',
      'GalleryOfImages':  instance.GalleryOfImages ?? [],

      //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(MyVehicleModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'VehicleType':  instance.VehicleType ?? '',
      'BodyStyle':  instance.BodyStyle ?? '',
      'MakeBrand':  instance.MakeBrand ?? '',
      'VehicleModel':  instance.VehicleModel ?? '',
      'YearMake':  instance.YearMake ?? 0,
      'CarColor':  instance.CarColor ?? '',
      'RegionalSpecifications':  instance.RegionalSpecifications ?? '',
      'ExternalSpecifications':  instance.ExternalSpecifications ?? '',
      'InternalSpecifications':  instance.InternalSpecifications ?? '',
      'FuelType':  instance.FuelType ?? '',
      'TransmissionType':  instance.TransmissionType ?? '',
      'PaintCondition':  instance.PaintCondition ?? '',
      'ChassisCondition':  instance.ChassisCondition ?? '',
      'Odometer':  instance.Odometer ?? 0,
      'Country':  instance.Country ?? '',
      'DrivingTrain':  instance.DrivingTrain ?? '',
      'Cylinder':  instance.Cylinder ?? '',
      'EngineSize':  instance.EngineSize ?? '',
      'EngineType':  instance.EngineType ?? '',
      'TypePlateNumber':  instance.TypePlateNumber ?? '',
      'DamageType':  instance.DamageType ?? '',
      'CustomsStatus':  instance.CustomsStatus ?? '',
      'VINChassisNumber':  instance.VINChassisNumber ?? '',
      'nikeName':  instance.nikeName ?? '',
      'SweetForUsed':  instance.SweetForUsed ?? '',
      'GalleryOfImages':  instance.GalleryOfImages ?? [],

      //without upload_fields and id
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(MyVehicleModel   instance) {
    return  <String, dynamic>{

      'Index':  instance.Index ?? 0,
      'UserId':  instance.UserId ?? '',
      'LCD': instance.LCD != null ? instance.LCD!.toIso8601String() : '',
      'VehicleType':  instance.VehicleType ?? '',
      'BodyStyle':  instance.BodyStyle ?? '',
      'MakeBrand':  instance.MakeBrand ?? '',
      'VehicleModel':  instance.VehicleModel ?? '',
      'YearMake':  instance.YearMake ?? 0,
      'CarColor':  instance.CarColor ?? '',
      'RegionalSpecifications':  instance.RegionalSpecifications ?? '',
      'ExternalSpecifications':  instance.ExternalSpecifications ?? '',
      'InternalSpecifications':  instance.InternalSpecifications ?? '',
      'FuelType':  instance.FuelType ?? '',
      'TransmissionType':  instance.TransmissionType ?? '',
      'PaintCondition':  instance.PaintCondition ?? '',
      'ChassisCondition':  instance.ChassisCondition ?? '',
      'Odometer':  instance.Odometer ?? 0,
      'Country':  instance.Country ?? '',
      'DrivingTrain':  instance.DrivingTrain ?? '',
      'Cylinder':  instance.Cylinder ?? '',
      'EngineSize':  instance.EngineSize ?? '',
      'EngineType':  instance.EngineType ?? '',
      'TypePlateNumber':  instance.TypePlateNumber ?? '',
      'DamageType':  instance.DamageType ?? '',
      'CustomsStatus':  instance.CustomsStatus ?? '',
      'VINChassisNumber':  instance.VINChassisNumber ?? '',
      'nikeName':  instance.nikeName ?? '',
      'SweetForUsed':  instance.SweetForUsed ?? '',
      'GalleryOfImages':  instance.GalleryOfImages ?? [],


      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }

  MyVehicleModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.VehicleType = mapData['VehicleType'] ?? '';
    this.BodyStyle = mapData['BodyStyle'] ?? '';
    this.MakeBrand = mapData['MakeBrand'] ?? '';
    this.VehicleModel = mapData['VehicleModel'] ?? '';
    this.YearMake = mapData['YearMake'] ?? 0;
    this.CarColor = mapData['CarColor'] ?? '';
    this.RegionalSpecifications = mapData['RegionalSpecifications'] ?? '';
    this.ExternalSpecifications = mapData['ExternalSpecifications'] ?? '';
    this.InternalSpecifications = mapData['InternalSpecifications'] ?? '';
    this.FuelType = mapData['FuelType'] ?? '';
    this.TransmissionType = mapData['TransmissionType'] ?? '';
    this.PaintCondition = mapData['PaintCondition'] ?? '';
    this.ChassisCondition = mapData['ChassisCondition'] ?? '';
    this.Odometer = mapData['Odometer'] ?? 0;
    this.Country = mapData['Country'] ?? '';
    this.DrivingTrain = mapData['DrivingTrain'] ?? '';
    this.Cylinder = mapData['Cylinder'] ?? '';
    this.EngineSize = mapData['EngineSize'] ?? '';
    this.EngineType = mapData['EngineType'] ?? '';
    this.TypePlateNumber = mapData['TypePlateNumber'] ?? '';
    this.DamageType = mapData['DamageType'] ?? '';
    this.CustomsStatus = mapData['CustomsStatus'] ?? '';
    this.VINChassisNumber = mapData['VINChassisNumber'] ?? '';
    this.nikeName = mapData['nikeName'] ?? '';
    this.SweetForUsed = mapData['SweetForUsed'] ?? '';
    try{
      this.GalleryOfImages =[];
      if(mapData['GalleryOfImages']!=null){
        List<dynamic> ld = mapData['GalleryOfImages'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.GalleryOfImages =lmd;
      }else{
        this.GalleryOfImages =[];
      }
    }catch(exp){
      this.GalleryOfImages =[];
    }


  }

  MyVehicleModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.VehicleType = mapData['VehicleType'] ?? '';
    this.BodyStyle = mapData['BodyStyle'] ?? '';
    this.MakeBrand = mapData['MakeBrand'] ?? '';
    this.VehicleModel = mapData['VehicleModel'] ?? '';
    this.YearMake = mapData['YearMake'] ?? 0;
    this.CarColor = mapData['CarColor'] ?? '';
    this.RegionalSpecifications = mapData['RegionalSpecifications'] ?? '';
    this.ExternalSpecifications = mapData['ExternalSpecifications'] ?? '';
    this.InternalSpecifications = mapData['InternalSpecifications'] ?? '';
    this.FuelType = mapData['FuelType'] ?? '';
    this.TransmissionType = mapData['TransmissionType'] ?? '';
    this.PaintCondition = mapData['PaintCondition'] ?? '';
    this.ChassisCondition = mapData['ChassisCondition'] ?? '';
    this.Odometer = mapData['Odometer'] ?? 0;
    this.Country = mapData['Country'] ?? '';
    this.DrivingTrain = mapData['DrivingTrain'] ?? '';
    this.Cylinder = mapData['Cylinder'] ?? '';
    this.EngineSize = mapData['EngineSize'] ?? '';
    this.EngineType = mapData['EngineType'] ?? '';
    this.TypePlateNumber = mapData['TypePlateNumber'] ?? '';
    this.DamageType = mapData['DamageType'] ?? '';
    this.CustomsStatus = mapData['CustomsStatus'] ?? '';
    this.VINChassisNumber = mapData['VINChassisNumber'] ?? '';
    this.nikeName = mapData['nikeName'] ?? '';
    this.SweetForUsed = mapData['SweetForUsed'] ?? '';
    try{
      this.GalleryOfImages =[];
      if(mapData['GalleryOfImages']!=null){
        List<dynamic> ld = mapData['GalleryOfImages'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.GalleryOfImages =lmd;
      }else{
        this.GalleryOfImages =[];
      }
    }catch(exp){
      this.GalleryOfImages =[];
    }


  }

  MyVehicleModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
    this.Index = mapData['Index'] ?? 0;
    this.UserId = mapData['UserId'] ?? '';
    this.LCD = mapData['LCD'] == null ? null : DateTime.parse(mapData['LCD']);
    this.VehicleType = mapData['VehicleType'] ?? '';
    this.BodyStyle = mapData['BodyStyle'] ?? '';
    this.MakeBrand = mapData['MakeBrand'] ?? '';
    this.VehicleModel = mapData['VehicleModel'] ?? '';
    this.YearMake = mapData['YearMake'] ?? 0;
    this.CarColor = mapData['CarColor'] ?? '';
    this.RegionalSpecifications = mapData['RegionalSpecifications'] ?? '';
    this.ExternalSpecifications = mapData['ExternalSpecifications'] ?? '';
    this.InternalSpecifications = mapData['InternalSpecifications'] ?? '';
    this.FuelType = mapData['FuelType'] ?? '';
    this.TransmissionType = mapData['TransmissionType'] ?? '';
    this.PaintCondition = mapData['PaintCondition'] ?? '';
    this.ChassisCondition = mapData['ChassisCondition'] ?? '';
    this.Odometer = mapData['Odometer'] ?? 0;
    this.Country = mapData['Country'] ?? '';
    this.DrivingTrain = mapData['DrivingTrain'] ?? '';
    this.Cylinder = mapData['Cylinder'] ?? '';
    this.EngineSize = mapData['EngineSize'] ?? '';
    this.EngineType = mapData['EngineType'] ?? '';
    this.TypePlateNumber = mapData['TypePlateNumber'] ?? '';
    this.DamageType = mapData['DamageType'] ?? '';
    this.CustomsStatus = mapData['CustomsStatus'] ?? '';
    this.VINChassisNumber = mapData['VINChassisNumber'] ?? '';
    this.nikeName = mapData['nikeName'] ?? '';
    this.SweetForUsed = mapData['SweetForUsed'] ?? '';
    try{
      this.GalleryOfImages =[];
      if(mapData['GalleryOfImages']!=null){
        List<dynamic> ld = mapData['GalleryOfImages'];
        List<Map<String, dynamic>>? lmd=[];
        ld.forEach((element) {
          if(element !=null ){
            lmd.add(element);
          }
        });
        this.GalleryOfImages =lmd;
      }else{
        this.GalleryOfImages =[];
      }
    }catch(exp){
      this.GalleryOfImages =[];
    }


    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;


  }
}
