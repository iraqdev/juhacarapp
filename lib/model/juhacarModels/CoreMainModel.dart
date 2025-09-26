import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:math';
import 'CoreMediaTable.dart';
import 'CoreDetailesModel.dart';
import 'MetaDataModel.dart';

class CoreMainModel {
  CoreMainModel(
      [this.id,
      this.Index,
      this.DepartmentId,
      this.CategoryId,
      this.Operation,
      this.Title,
      this.Description,
      this.ListMedia,
      this.FullText,
      this.HaveReels,
      this.JustReel,
      this.ListAttributes,
      this.UserId,
      this.FromStoreOrUser,
      this.UserName,
      this.UserImg,
      this.StoreId,
      this.StoreName,
      this.StoreImgLogo,
      this.DateCreated,
      this.DateReleas,
      this.haveExpired,
      this.DateExpired,
      this.Expired,
      this.Status_Show,
      this.Number_Views,
      this.Number_Like,
      this.Number_Conversations,
      this.Close_From_How,
      this.ColserUSer,
      this.ShowPrice,
      this.currencyType,
      this.PriceVal,
      this.NumberForContant,
      this.ShowNumber,
      this.Governorate,
      this.Address_location,
      this.Phone_Contact,
      this.CoreOrAsk,
      this.UserOrStore,
      this.ActionBackOffice,
      this.ActionBOMessage]);

  String? id;
  int? Index;
  String? DepartmentId;
  String? CategoryId;
  String? Operation;
  String? Title;
  String? Description;
  List<CoreMediaTable>? ListMedia;
  String? FullText;
  bool? HaveReels;
  bool? JustReel;
  List<CoreDetailesModel>? ListAttributes;

  String? UserId;
  String? FromStoreOrUser;
  String? UserName;
  MetaDataModel? UserImg;

  String? StoreId;
  String? StoreName;
  MetaDataModel? StoreImgLogo;

  DateTime? DateCreated;
  DateTime? DateUpdate;
  DateTime? DateReleas;
  bool? haveExpired;
  DateTime? DateExpired;
  int? Expired;
  String? Status_Show;
  int? Number_Views;
  int? Number_Like;
  int? Number_Conversations;
  String? Close_From_How;
  String? ColserUSer;
  String? ShowPrice;
  String? currencyType;
  double? PriceVal;
  String? NumberForContant;
  bool? ShowNumber;
  String? Governorate;
  String? Address_location;
  String? Phone_Contact;
  String? CoreOrAsk;
  String? UserOrStore;
  String? ActionBackOffice; //حالة موافقة الادمن وتاخذ accept reject pending
  String? ActionBOMessage; // رسالة حالة قرار الادمن
  File? photoF;
  Uint8List? datatoUpload;
  Uint8List? thumbaleDatatoUpload;
  String? mime = '';
  int filesize = 0;
  bool isBusyForDelete = false;
  int AddEditMode = 1;
  bool checkForDelete = false;
  bool checkForUpdate = false;

  // Add this merge function to update only some fields
  void mergeWithMap(Map<String, dynamic> newData) {
    newData.forEach((key, value) {
      switch (key) {
        case 'minused_Number_Like':
          try {
            print('try minused');
            print('Before update: $Number_Like');
            print('Value: ${int.parse(value.toString())}');

            // Ensure that Number_Like is updated and does not go below 0
            int newValue = (Number_Like ?? 0) +
                (value != null ? int.parse(value.toString()) : 0);
            Number_Like = max(0, newValue);

            print('After update: $Number_Like');
          } catch (exp) {
            print('Error: ${exp.toString()}');
          }
          break;
        case 'minused_Number_Views':
          try {
            print('try minused');
            print('Before update: $Number_Views');
            print('Value: ${int.parse(value.toString())}');

            // Ensure that Number_Like is updated and does not go below 0
            int newValue = (Number_Views ?? 0) +
                (value != null ? int.parse(value.toString()) : 0);
            Number_Views = max(0, newValue);

            print('After update: $Number_Views');
          } catch (exp) {
            print('Error: ${exp.toString()}');
          }
          break;
        case 'minused_Number_Conversations':
          try {
            print('try minused');
            print('Before update: $Number_Conversations');
            print('Value: ${int.parse(value.toString())}');

            // Ensure that Number_Like is updated and does not go below 0
            int newValue = (Number_Conversations ?? 0) +
                (value != null ? int.parse(value.toString()) : 0);
            Number_Conversations = max(0, newValue);

            print('After update: $Number_Conversations');
          } catch (exp) {
            print('Error: ${exp.toString()}');
          }
          break;
        case 'id':
          id = value ?? id;
          break;
        case 'Index':
          Index = value ?? Index;
          break;
        case 'DepartmentId':
          DepartmentId = value ?? DepartmentId;
          break;
        case 'CategoryId':
          CategoryId = value ?? CategoryId;
          break;
        case 'Operation':
          Operation = value ?? Operation;
          break;
        case 'Title':
          Title = value ?? Title;
          break;
        case 'Description':
          Description = value ?? Description;
          break;
        case 'ListMedia':
          if (value != null && value is List<dynamic>) {
            ListMedia = value.map((e) => CoreMediaTable.fromMap(e)).toList();
          }
          break;
        case 'FullText':
          FullText = value ?? FullText;
          break;
        case 'HaveReels':
          HaveReels = value ?? HaveReels;
          break;
        case 'JustReel':
          JustReel = value ?? JustReel;
          break;
        case 'ListAttributes':
          if (value != null && value is List<dynamic>) {
            ListAttributes =
                value.map((e) => CoreDetailesModel.fromMap(e)).toList();
          }
          break;
        case 'UserId':
          UserId = value ?? UserId;
          break;
        case 'FromStoreOrUser':
          FromStoreOrUser = value ?? FromStoreOrUser;
          break;
        case 'UserName':
          UserName = value ?? UserName;
          break;
        case 'UserImg':
          if (value != null) {
            UserImg = MetaDataModel.fromMap(value);
          }
          break;
        case 'StoreId':
          StoreId = value ?? StoreId;
          break;
        case 'StoreName':
          StoreName = value ?? StoreName;
          break;
        case 'StoreImgLogo':
          if (value != null) {
            StoreImgLogo = MetaDataModel.fromMap(value);
          }
          break;
        case 'DateCreated':
          DateCreated = value != null ? DateTime.parse(value) : DateCreated;
          break;
        case 'DateUpdate':
          DateUpdate = value != null ? DateTime.parse(value) : DateUpdate;
          break;
        case 'DateReleas':
          DateReleas = value != null ? DateTime.parse(value) : DateReleas;
          break;
        case 'haveExpired':
          haveExpired = value ?? haveExpired;
          break;
        case 'DateExpired':
          DateExpired = value != null ? DateTime.parse(value) : DateExpired;
          break;
        case 'Expired':
          Expired = value ?? Expired;
          break;
        case 'Status_Show':
          Status_Show = value ?? Status_Show;
          break;
        case 'Number_Views':
          Number_Views = value ?? Number_Views;
          break;
        case 'Number_Like':
          Number_Like = value ?? Number_Like;
          break;
        case 'Number_Conversations':
          Number_Conversations = value ?? Number_Conversations;
          break;
        case 'Close_From_How':
          Close_From_How = value ?? Close_From_How;
          break;
        case 'ColserUSer':
          ColserUSer = value ?? ColserUSer;
          break;
        case 'ShowPrice':
          ShowPrice = value ?? ShowPrice;
          break;
        case 'currencyType':
          currencyType = value ?? currencyType;
          break;
        case 'PriceVal':
          PriceVal =
              value != null ? double.tryParse(value.toString()) : PriceVal;
          break;
        case 'NumberForContant':
          NumberForContant = value ?? NumberForContant;
          break;
        case 'ShowNumber':
          ShowNumber = value ?? ShowNumber;
          break;
        case 'Governorate':
          Governorate = value ?? Governorate;
          break;
        case 'Address_location':
          Address_location = value ?? Address_location;
          break;
        case 'Phone_Contact':
          Phone_Contact = value ?? Phone_Contact;
          break;
        case 'CoreOrAsk':
          CoreOrAsk = value ?? CoreOrAsk;
          break;
        case 'UserOrStore':
          UserOrStore = value ?? UserOrStore;
          break;
        case 'ActionBackOffice':
          ActionBackOffice = value ?? ActionBackOffice;
          break;
        case 'ActionBOMessage':
          ActionBOMessage = value ?? ActionBOMessage;
          break;
        default:
          print("Field '$key' not recognized or not handled.");
      }
    });
  }

  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }

  static String staticNameCollection() {
    return 'CoreMainModel';
  }

  static String idFN() {
    return 'id';
  }

  static String IndexFN() {
    return 'Index';
  }

  static String DepartmentIdFN() {
    return 'DepartmentId';
  }

  static String CategoryIdFN() {
    return 'CategoryId';
  }

  static String OperationFN() {
    return 'Operation';
  }

  static String TitleFN() {
    return 'Title';
  }

  static String DescriptionFN() {
    return 'Description';
  }

  static String ListMediaFN() {
    return 'ListMedia';
  }

  static String FullTextFN() {
    return 'FullText';
  }

  static String HaveReelsFN() {
    return 'HaveReels';
  }

  static String JustReelFN() {
    return 'JustReel';
  }

  static String ListAttributesFN() {
    return 'ListAttributes';
  }

  static String UserIdFN() {
    return 'UserId';
  }

  static String FromStoreOrUserFN() {
    return 'FromStoreOrUser';
  }

  static String UserNameFN() {
    return 'UserName';
  }

  static String UserImgFN() {
    return 'UserImg';
  }

  static String StoreIdFN() {
    return 'StoreId';
  }

  static String StoreNameFN() {
    return 'StoreName';
  }

  static String StoreImgLogoFN() {
    return 'StoreImgLogo';
  }

  static String DateCreatedFN() {
    return 'DateCreated';
  }

  static String DateReleasFN() {
    return 'DateReleas';
  }

  static String haveExpiredFN() {
    return 'haveExpired';
  }

  static String DateExpiredFN() {
    return 'DateExpired';
  }

  static String ExpiredFN() {
    return 'Expired';
  }

  static String Status_ShowFN() {
    return 'Status_Show';
  }

  static String Number_ViewsFN() {
    return 'Number_Views';
  }

  static String Number_LikeFN() {
    return 'Number_Like';
  }

  static String Number_ConversationsFN() {
    return 'Number_Conversations';
  }

  static String Close_From_HowFN() {
    return 'Close_From_How';
  }

  static String ColserUSerFN() {
    return 'ColserUSer';
  }

  static String ShowPriceFN() {
    return 'ShowPrice';
  }

  static String currencyTypeFN() {
    return 'currencyType';
  }

  static String PriceValFN() {
    return 'PriceVal';
  }

  static String NumberForContantFN() {
    return 'NumberForContant';
  }

  static String ShowNumberFN() {
    return 'ShowNumber';
  }

  static String GovernorateFN() {
    return 'Governorate';
  }

  static String Address_locationFN() {
    return 'Address_location';
  }

  static String Phone_ContactFN() {
    return 'Phone_Contact';
  }

  static String CoreOrAskFN() {
    return 'CoreOrAsk';
  }

  static String UserOrStoreFN() {
    return 'UserOrStore';
  }

  static String ActionBackOfficeFN() {
    return 'ActionBackOffice';
  }

  static String ActionBOMessageFN() {
    return 'ActionBOMessage';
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

      case 'DepartmentId':
        {
          this.DepartmentId = dynVal;
          break;
        }

      case 'CategoryId':
        {
          this.CategoryId = dynVal;
          break;
        }

      case 'Operation':
        {
          this.Operation = dynVal;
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

      case 'ListMedia':
        {
          this.ListMedia = dynVal;
          break;
        }

      case 'FullText':
        {
          this.FullText = dynVal;
          break;
        }

      case 'HaveReels':
        {
          this.HaveReels = dynVal;
          break;
        }
      case 'JustReel':
        {
          this.JustReel = dynVal;
          break;
        }

      case 'ListAttributes':
        {
          this.ListAttributes = dynVal;
          break;
        }

      case 'UserId':
        {
          this.UserId = dynVal;
          break;
        }

      case 'FromStoreOrUser':
        {
          this.FromStoreOrUser = dynVal;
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

      case 'StoreImgLogo':
        {
          this.StoreImgLogo = dynVal;
          break;
        }

      case 'DateCreated':
        {
          this.DateCreated = dynVal;
          break;
        }

      case 'DateReleas':
        {
          this.DateReleas = dynVal;
          break;
        }

      case 'haveExpired':
        {
          this.haveExpired = dynVal;
          break;
        }

      case 'DateExpired':
        {
          this.DateExpired = dynVal;
          break;
        }

      case 'Expired':
        {
          this.Expired = dynVal;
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

      case 'Number_Conversations':
        {
          this.Number_Conversations = dynVal;
          break;
        }

      case 'Close_From_How':
        {
          this.Close_From_How = dynVal;
          break;
        }

      case 'ColserUSer':
        {
          this.ColserUSer = dynVal;
          break;
        }

      case 'ShowPrice':
        {
          this.ShowPrice = dynVal;
          break;
        }

      case 'currencyType':
        {
          this.currencyType = dynVal;
          break;
        }

      case 'PriceVal':
        {
          this.PriceVal = dynVal;
          break;
        }

      case 'NumberForContant':
        {
          this.NumberForContant = dynVal;
          break;
        }

      case 'ShowNumber':
        {
          this.ShowNumber = dynVal;
          break;
        }

      case 'Governorate':
        {
          this.Governorate = dynVal;
          break;
        }

      case 'Address_location':
        {
          this.Address_location = dynVal;
          break;
        }

      case 'Phone_Contact':
        {
          this.Phone_Contact = dynVal;
          break;
        }

      case 'CoreOrAsk':
        {
          this.CoreOrAsk = dynVal;
          break;
        }
      case 'UserOrStore':
        {
          this.UserOrStore = dynVal;
          break;
        }
      case 'ActionBackOffice':
        {
          this.ActionBackOffice = dynVal;
          break;
        }

      case 'ActionBOMessage':
        {
          this.ActionBOMessage = dynVal;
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

      case 'DepartmentId':
        {
          return this.DepartmentId;
        }

      case 'CategoryId':
        {
          return this.CategoryId;
        }

      case 'Operation':
        {
          return this.Operation;
        }

      case 'Title':
        {
          return this.Title;
        }

      case 'Description':
        {
          return this.Description;
        }

      case 'ListMedia':
        {
          return this.ListMedia;
        }

      case 'FullText':
        {
          return this.FullText;
        }

      case 'HaveReels':
        {
          return this.HaveReels;
        }
      case 'JustReel':
        {
          return this.JustReel;
        }

      case 'ListAttributes':
        {
          return this.ListAttributes;
        }

      case 'UserId':
        {
          return this.UserId;
        }

      case 'FromStoreOrUser':
        {
          return this.FromStoreOrUser;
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

      case 'StoreImgLogo':
        {
          return this.StoreImgLogo;
        }

      case 'DateCreated':
        {
          return this.DateCreated;
        }

      case 'DateReleas':
        {
          return this.DateReleas;
        }

      case 'haveExpired':
        {
          return this.haveExpired;
        }

      case 'DateExpired':
        {
          return this.DateExpired;
        }

      case 'Expired':
        {
          return this.Expired;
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

      case 'Number_Conversations':
        {
          return this.Number_Conversations;
        }

      case 'Close_From_How':
        {
          return this.Close_From_How;
        }

      case 'ColserUSer':
        {
          return this.ColserUSer;
        }

      case 'ShowPrice':
        {
          return this.ShowPrice;
        }

      case 'currencyType':
        {
          return this.currencyType;
        }

      case 'PriceVal':
        {
          return this.PriceVal;
        }

      case 'NumberForContant':
        {
          return this.NumberForContant;
        }

      case 'ShowNumber':
        {
          return this.ShowNumber;
        }

      case 'Governorate':
        {
          return this.Governorate;
        }

      case 'Address_location':
        {
          return this.Address_location;
        }

      case 'Phone_Contact':
        {
          return this.Phone_Contact;
        }

      case 'CoreOrAsk':
        {
          return this.CoreOrAsk;
        }
      case 'UserOrStore':
        {
          return this.UserOrStore;
        }
      case 'ActionBackOffice':
        {
          return this.ActionBackOffice;
        }
      case 'ActionBOMessage':
        {
          return this.ActionBOMessage;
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

            case 'DepartmentId':
              {
                return 'Department';
              }

            case 'CategoryId':
              {
                return 'Category';
              }

            case 'Operation':
              {
                return 'Operation';
              }

            case 'Title':
              {
                return 'عنوان النشر';
              }

            case 'Description':
              {
                return 'وصف النشر';
              }

            case 'ListMedia':
              {
                return 'List Media';
              }

            case 'FullText':
              {
                return 'FullText';
              }

            case 'HaveReels':
              {
                return 'HaveReels';
              }
            case 'JustReel':
              {
                return 'JustReel';
              }

            case 'ListAttributes':
              {
                return 'List Attributes';
              }

            case 'UserId':
              {
                return 'User Info';
              }

            case 'FromStoreOrUser':
              {
                return 'FromStoreOrUser';
              }

            case 'UserName':
              {
                return 'User Info';
              }

            case 'UserImg':
              {
                return 'User Info';
              }

            case 'StoreId':
              {
                return 'Store Info';
              }

            case 'StoreName':
              {
                return 'Store Info';
              }

            case 'StoreImgLogo':
              {
                return 'Store Info';
              }

            case 'DateCreated':
              {
                return 'DateCreated';
              }

            case 'DateReleas':
              {
                return 'DateReleas';
              }

            case 'haveExpired':
              {
                return 'haveExpired';
              }

            case 'DateExpired':
              {
                return 'DateExpired';
              }

            case 'Expired':
              {
                return 'Expired';
              }

            case 'Status_Show':
              {
                return 'Status_Show';
              }

            case 'Number_Views':
              {
                return 'Number_Views';
              }

            case 'Number_Like':
              {
                return 'Number_Like';
              }

            case 'Number_Conversations':
              {
                return 'Number_Conversations';
              }

            case 'Close_From_How':
              {
                return 'Close_From_How';
              }

            case 'ColserUSer':
              {
                return 'ColserUSer';
              }

            case 'ShowPrice':
              {
                return 'ShowPrice';
              }

            case 'currencyType':
              {
                return 'currency type';
              }

            case 'PriceVal':
              {
                return 'Price';
              }

            case 'NumberForContant':
              {
                return '';
              }

            case 'ShowNumber':
              {
                return '';
              }

            case 'Governorate':
              {
                return 'Governorate';
              }

            case 'Address_location':
              {
                return '';
              }

            case 'Phone_Contact':
              {
                return 'Phone_Contact';
              }

            case 'CoreOrAsk':
              {
                return '';
              }
            case 'UserOrStore':
              {
                return '';
              }
            case 'ActionBackOffice':
              {
                return '';
              }
            case 'ActionBOMessage':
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

            case 'DepartmentId':
              {
                return 'Department';
              }

            case 'CategoryId':
              {
                return 'Category';
              }

            case 'Operation':
              {
                return 'Operation';
              }

            case 'Title':
              {
                return 'عنوان النشر';
              }

            case 'Description':
              {
                return 'وصف النشر';
              }

            case 'ListMedia':
              {
                return 'List Media';
              }

            case 'FullText':
              {
                return 'FullText';
              }

            case 'HaveReels':
              {
                return 'HaveReels';
              }
            case 'JustReel':
              {
                return 'JustReel';
              }

            case 'ListAttributes':
              {
                return 'قائمة المواصفات';
              }

            case 'UserId':
              {
                return 'معلومات المستخدم';
              }

            case 'FromStoreOrUser':
              {
                return 'FromStoreOrUser';
              }

            case 'UserName':
              {
                return 'معلومات المستخدم';
              }

            case 'UserImg':
              {
                return 'معلومات المستخدم';
              }

            case 'StoreId':
              {
                return 'معلومات المتجر';
              }

            case 'StoreName':
              {
                return 'معلومات المتجر';
              }

            case 'StoreImgLogo':
              {
                return 'معلومات المتجر';
              }

            case 'DateCreated':
              {
                return 'DateCreated';
              }

            case 'DateReleas':
              {
                return 'DateReleas';
              }

            case 'haveExpired':
              {
                return 'haveExpired';
              }

            case 'DateExpired':
              {
                return 'DateExpired';
              }

            case 'Expired':
              {
                return 'Expired';
              }

            case 'Status_Show':
              {
                return 'Status_Show';
              }

            case 'Number_Views':
              {
                return 'Number_Views';
              }

            case 'Number_Like':
              {
                return 'Number_Like';
              }

            case 'Number_Conversations':
              {
                return 'Number_Conversations';
              }

            case 'Close_From_How':
              {
                return 'Close_From_How';
              }

            case 'ColserUSer':
              {
                return 'ColserUSer';
              }

            case 'ShowPrice':
              {
                return 'عرض السعر';
              }

            case 'currencyType':
              {
                return 'نوع العملة';
              }

            case 'PriceVal':
              {
                return 'السعر';
              }

            case 'NumberForContant':
              {
                return '';
              }

            case 'ShowNumber':
              {
                return '';
              }

            case 'Governorate':
              {
                return 'Governorate';
              }

            case 'Address_location':
              {
                return '';
              }

            case 'Phone_Contact':
              {
                return 'Phone_Contact';
              }

            case 'CoreOrAsk':
              {
                return '';
              }
            case 'UserOrStore':
              {
                return '';
              }
            case 'ActionBackOffice':
              {
                return '';
              }
            case 'ActionBOMessage':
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

            case 'DepartmentId':
              {
                return 'Department';
              }

            case 'CategoryId':
              {
                return 'Category';
              }

            case 'Operation':
              {
                return 'Operation';
              }

            case 'Title':
              {
                return 'عنوان النشر';
              }

            case 'Description':
              {
                return 'وصف النشر';
              }

            case 'ListMedia':
              {
                return 'List Media';
              }

            case 'FullText':
              {
                return 'FullText';
              }

            case 'HaveReels':
              {
                return 'HaveReels';
              }
            case 'JustReel':
              {
                return 'JustReel';
              }

            case 'ListAttributes':
              {
                return 'قائمة المواصفات';
              }

            case 'UserId':
              {
                return 'معلومات المستخدم';
              }

            case 'FromStoreOrUser':
              {
                return 'FromStoreOrUser';
              }

            case 'UserName':
              {
                return 'معلومات المستخدم';
              }

            case 'UserImg':
              {
                return 'معلومات المستخدم';
              }

            case 'StoreId':
              {
                return 'معلومات المتجر';
              }

            case 'StoreName':
              {
                return 'معلومات المتجر';
              }

            case 'StoreImgLogo':
              {
                return 'معلومات المتجر';
              }

            case 'DateCreated':
              {
                return 'DateCreated';
              }

            case 'DateReleas':
              {
                return 'DateReleas';
              }

            case 'haveExpired':
              {
                return 'haveExpired';
              }

            case 'DateExpired':
              {
                return 'DateExpired';
              }

            case 'Expired':
              {
                return 'Expired';
              }

            case 'Status_Show':
              {
                return 'Status_Show';
              }

            case 'Number_Views':
              {
                return 'Number_Views';
              }

            case 'Number_Like':
              {
                return 'Number_Like ';
              }

            case 'Number_Conversations':
              {
                return 'Number_Conversations ';
              }

            case 'Close_From_How':
              {
                return 'Close_From_How';
              }

            case 'ColserUSer':
              {
                return 'ColserUSer';
              }

            case 'ShowPrice':
              {
                return 'ShowPrice';
              }

            case 'currencyType':
              {
                return 'currency type';
              }

            case 'PriceVal':
              {
                return 'السعر';
              }

            case 'NumberForContant':
              {
                return '';
              }

            case 'ShowNumber':
              {
                return '';
              }

            case 'Governorate':
              {
                return 'Governorate';
              }

            case 'Address_location':
              {
                return '';
              }

            case 'Phone_Contact':
              {
                return 'Phone_Contact';
              }

            case 'CoreOrAsk':
              {
                return '';
              }
            case 'UserOrStore':
              {
                return '';
              }
            case 'ActionBackOffice':
              {
                return '';
              }
            case 'ActionBOMessage':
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
      'DepartmentId',
      'CategoryId',
      'Operation',
      'Title',
      'Description',
      'ListMedia',
      'FullText',
      'HaveReels',
      'JustReel',
      'ListAttributes',
      'UserId',
      'FromStoreOrUser',
      'UserName',
      'UserImg',
      'StoreId',
      'StoreName',
      'StoreImgLogo',
      'DateCreated',
      'DateReleas',
      'haveExpired',
      'DateExpired',
      'Expired',
      'Status_Show',
      'Number_Views',
      'Number_Like',
      'Number_Conversations',
      'Close_From_How',
      'ColserUSer',
      'ShowPrice',
      'currencyType',
      'PriceVal',
      'NumberForContant',
      'ShowNumber',
      'Governorate',
      'Address_location',
      'Phone_Contact',
      'CoreOrAsk',
      'UserOrStore',
      'ActionBackOffice',
      'ActionBOMessage',
    ];
  }

  static List<String> ListWhoFromLocal() {
    return [];
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'Index': 0,
      'DepartmentId': '',
      'CategoryId': '',
      'Operation': '',
      'Title': '',
      'Description': '',
      'ListMedia': [],
      'FullText': '',
      'HaveReels': false,
      'JustReel': false,
      'ListAttributes': [],
      'UserId': '',
      'FromStoreOrUser': '',
      'UserName': '',
      'UserImg': null,
      'StoreId': '',
      'StoreName': '',
      'StoreImgLogo': null,
      'DateCreated': DateTime.now().toIso8601String(),
      'DateReleas': DateTime.now().toIso8601String(),
      'haveExpired': false,
      'DateExpired': DateTime.now().toIso8601String(),
      'Expired': 0,
      'Status_Show': '',
      'Number_Views': 0,
      'Number_Like': 0,
      'Number_Conversations': 0,
      'Close_From_How': '',
      'ColserUSer': '',
      'ShowPrice': '',
      'currencyType': '',
      'PriceVal': 0.0,
      'NumberForContant': '',
      'ShowNumber': false,
      'Governorate': '',
      'Address_location': '',
      'Phone_Contact': '',
      'CoreOrAsk': '',
      'UserOrStore': '',
      'ActionBackOffice': '',
      'ActionBOMessage': '',
    };
  }

  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(CoreMainModel instance) {
    List<dynamic> ldListMedia = [];
    try {
      instance.ListMedia!.forEach((elementListMedia) {
        ldListMedia.add(elementListMedia.toJsonID());
      });
    } catch (exp) {
      ldListMedia = [];
    }

    List<dynamic> ldListAttributes = [];
    try {
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    } catch (exp) {
      ldListAttributes = [];
    }

    Map<String, dynamic>? UserImgtmp = null;
    try {
      UserImgtmp = instance.UserImg!.toJsonID();
    } catch (exp) {}

    Map<String, dynamic>? StoreImgLogotmp = null;
    try {
      StoreImgLogotmp = instance.StoreImgLogo!.toJsonID();
    } catch (exp) {}

    return [
      instance.id ?? '',
      instance.Index ?? 0,
      instance.DepartmentId ?? '',
      instance.CategoryId ?? '',
      instance.Operation ?? '',
      instance.Title ?? '',
      instance.Description ?? '',
      ldListMedia,
      instance.FullText ?? '',
      instance.HaveReels ?? false,
      instance.JustReel ?? false,
      ldListAttributes,
      instance.UserId ?? '',
      instance.FromStoreOrUser ?? '',
      instance.UserName ?? '',
      UserImgtmp,
      instance.StoreId ?? '',
      instance.StoreName ?? '',
      StoreImgLogotmp,
      instance.DateCreated != null
          ? instance.DateCreated!.toIso8601String()
          : '',
      instance.DateReleas != null ? instance.DateReleas!.toIso8601String() : '',
      instance.haveExpired ?? false,
      instance.DateExpired != null
          ? instance.DateExpired!.toIso8601String()
          : '',
      instance.Expired ?? 0,
      instance.Status_Show ?? '',
      instance.Number_Views ?? 0,
      instance.Number_Like ?? 0,
      instance.Number_Conversations ?? 0,
      instance.Close_From_How ?? '',
      instance.ColserUSer ?? '',
      instance.ShowPrice ?? '',
      instance.currencyType ?? '',
      instance.PriceVal ?? 0.0,
      instance.NumberForContant ?? '',
      instance.ShowNumber ?? false,
      instance.Governorate ?? '',
      instance.Address_location ?? '',
      instance.Phone_Contact ?? '',
      instance.CoreOrAsk ?? '',
      instance.UserOrStore ?? '',
      instance.ActionBackOffice ?? '',
      instance.ActionBOMessage ?? '',
    ];
  }

  Map<String, dynamic> toJson() => _itemtoJson(this);
  Map<String, dynamic> _itemtoJson(CoreMainModel instance) {
    List<dynamic> ldListMedia = [];
    try {
      instance.ListMedia!.forEach((elementListMedia) {
        ldListMedia.add(elementListMedia.toJsonID());
      });
    } catch (exp) {
      ldListMedia = [];
    }

    List<dynamic> ldListAttributes = [];
    try {
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    } catch (exp) {
      ldListAttributes = [];
    }

    Map<String, dynamic>? UserImgtmp = null;
    try {
      UserImgtmp = instance.UserImg!.toJsonID();
    } catch (exp) {}

    Map<String, dynamic>? StoreImgLogotmp = null;
    try {
      StoreImgLogotmp = instance.StoreImgLogo!.toJsonID();
    } catch (exp) {}

    return <String, dynamic>{
      'Index': instance.Index ?? 0,
      'DepartmentId': instance.DepartmentId ?? '',
      'CategoryId': instance.CategoryId ?? '',
      'Operation': instance.Operation ?? '',
      'Title': instance.Title ?? '',
      'Description': instance.Description ?? '',
      'ListMedia': ldListMedia,
      'FullText': instance.FullText ?? '',
      'HaveReels': instance.HaveReels ?? false,
      'JustReel': instance.JustReel ?? false,
      'ListAttributes': ldListAttributes,
      'UserId': instance.UserId ?? '',
      'FromStoreOrUser': instance.FromStoreOrUser ?? '',
      'UserName': instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId': instance.StoreId ?? '',
      'StoreName': instance.StoreName ?? '',
      'StoreImgLogo': StoreImgLogotmp,
      'DateCreated': instance.DateCreated != null
          ? instance.DateCreated!.toIso8601String()
          : '',
      'DateReleas': instance.DateReleas != null
          ? instance.DateReleas!.toIso8601String()
          : '',
      'haveExpired': instance.haveExpired ?? false,
      'DateExpired': instance.DateExpired != null
          ? instance.DateExpired!.toIso8601String()
          : '',
      'Expired': instance.Expired ?? 0,
      'Status_Show': instance.Status_Show ?? '',
      'Number_Views': instance.Number_Views ?? 0,
      'Number_Like': instance.Number_Like ?? 0,
      'Number_Conversations': instance.Number_Conversations ?? 0,
      'Close_From_How': instance.Close_From_How ?? '',
      'ColserUSer': instance.ColserUSer ?? '',
      'ShowPrice': instance.ShowPrice ?? '',
      'currencyType': instance.currencyType ?? '',
      'PriceVal': instance.PriceVal ?? 0.0,
      'NumberForContant': instance.NumberForContant ?? '',
      'ShowNumber': instance.ShowNumber ?? false,
      'Governorate': instance.Governorate ?? '',
      'Address_location': instance.Address_location ?? '',
      'Phone_Contact': instance.Phone_Contact ?? '',
      'CoreOrAsk': instance.CoreOrAsk ?? '',
      'UserOrStore': instance.UserOrStore ?? '',
      'ActionBackOffice': instance.ActionBackOffice ?? '',
      'ActionBOMessage': instance.ActionBOMessage ?? '',
      //without id
    };
  }

  Map<String, dynamic> toJsonID() => _itemtoJsonID(this);
  Map<String, dynamic> _itemtoJsonID(CoreMainModel instance) {
    List<dynamic> ldListMedia = [];
    try {
      instance.ListMedia!.forEach((elementListMedia) {
        ldListMedia.add(elementListMedia.toJsonID());
      });
    } catch (exp) {
      ldListMedia = [];
    }

    List<dynamic> ldListAttributes = [];
    try {
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    } catch (exp) {
      ldListAttributes = [];
    }

    Map<String, dynamic>? UserImgtmp = null;
    try {
      UserImgtmp = instance.UserImg!.toJsonID();
    } catch (exp) {}

    Map<String, dynamic>? StoreImgLogotmp = null;
    try {
      StoreImgLogotmp = instance.StoreImgLogo!.toJsonID();
    } catch (exp) {}

    return <String, dynamic>{
      'id': instance.id ?? '',
      'Index': instance.Index ?? 0,
      'DepartmentId': instance.DepartmentId ?? '',
      'CategoryId': instance.CategoryId ?? '',
      'Operation': instance.Operation ?? '',
      'Title': instance.Title ?? '',
      'Description': instance.Description ?? '',
      'ListMedia': ldListMedia,
      'FullText': instance.FullText ?? '',
      'HaveReels': instance.HaveReels ?? false,
      'JustReel': instance.JustReel ?? false,
      'ListAttributes': ldListAttributes,
      'UserId': instance.UserId ?? '',
      'FromStoreOrUser': instance.FromStoreOrUser ?? '',
      'UserName': instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId': instance.StoreId ?? '',
      'StoreName': instance.StoreName ?? '',
      'StoreImgLogo': StoreImgLogotmp,
      'DateCreated': instance.DateCreated != null
          ? instance.DateCreated!.toIso8601String()
          : '',
      'DateReleas': instance.DateReleas != null
          ? instance.DateReleas!.toIso8601String()
          : '',
      'haveExpired': instance.haveExpired ?? false,
      'DateExpired': instance.DateExpired != null
          ? instance.DateExpired!.toIso8601String()
          : '',
      'Expired': instance.Expired ?? 0,
      'Status_Show': instance.Status_Show ?? '',
      'Number_Views': instance.Number_Views ?? 0,
      'Number_Like': instance.Number_Like ?? 0,
      'Number_Conversations': instance.Number_Conversations ?? 0,
      'Close_From_How': instance.Close_From_How ?? '',
      'ColserUSer': instance.ColserUSer ?? '',
      'ShowPrice': instance.ShowPrice ?? '',
      'currencyType': instance.currencyType ?? '',
      'PriceVal': instance.PriceVal ?? 0.0,
      'NumberForContant': instance.NumberForContant ?? '',
      'ShowNumber': instance.ShowNumber ?? false,
      'Governorate': instance.Governorate ?? '',
      'Address_location': instance.Address_location ?? '',
      'Phone_Contact': instance.Phone_Contact ?? '',
      'CoreOrAsk': instance.CoreOrAsk ?? '',
      'UserOrStore': instance.UserOrStore ?? '',
      'ActionBackOffice': instance.ActionBackOffice ?? '',
      'ActionBOMessage': instance.ActionBOMessage ?? '',
      //all
    };
  }

  Map<String, dynamic> toJsonWithOutImage() => _itemtoJsonWithOutImage(this);
  Map<String, dynamic> _itemtoJsonWithOutImage(CoreMainModel instance) {
    // List<dynamic> ldListMedia=[];
    // try{
    //   instance.ListMedia!.forEach((elementListMedia) {
    //     ldListMedia.add(elementListMedia.toJsonID());
    //   });
    // }catch(exp){
    //   ldListMedia=[];
    // }

    List<dynamic> ldListAttributes = [];
    try {
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    } catch (exp) {
      ldListAttributes = [];
    }

    Map<String, dynamic>? UserImgtmp = null;
    try {
      UserImgtmp = instance.UserImg!.toJsonID();
    } catch (exp) {}

    Map<String, dynamic>? StoreImgLogotmp = null;
    try {
      StoreImgLogotmp = instance.StoreImgLogo!.toJsonID();
    } catch (exp) {}

    return <String, dynamic>{
      'Index': instance.Index ?? 0,
      'DepartmentId': instance.DepartmentId ?? '',
      'CategoryId': instance.CategoryId ?? '',
      'Operation': instance.Operation ?? '',
      'Title': instance.Title ?? '',
      'Description': instance.Description ?? '',
      // 'ListMedia': ldListMedia,
      'FullText': instance.FullText ?? '',
      'HaveReels': instance.HaveReels ?? false,
      'JustReel': instance.JustReel ?? false,
      'ListAttributes': ldListAttributes,
      'UserId': instance.UserId ?? '',
      'FromStoreOrUser': instance.FromStoreOrUser ?? '',
      'UserName': instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId': instance.StoreId ?? '',
      'StoreName': instance.StoreName ?? '',
      'StoreImgLogo': StoreImgLogotmp,
      'DateCreated': instance.DateCreated != null
          ? instance.DateCreated!.toIso8601String()
          : '',
      'DateReleas': instance.DateReleas != null
          ? instance.DateReleas!.toIso8601String()
          : '',
      'haveExpired': instance.haveExpired ?? false,
      'DateExpired': instance.DateExpired != null
          ? instance.DateExpired!.toIso8601String()
          : '',
      'Expired': instance.Expired ?? 0,
      'Status_Show': instance.Status_Show ?? '',
      'Number_Views': instance.Number_Views ?? 0,
      'Number_Like': instance.Number_Like ?? 0,
      'Number_Conversations': instance.Number_Conversations ?? 0,
      'Close_From_How': instance.Close_From_How ?? '',
      'ColserUSer': instance.ColserUSer ?? '',
      'ShowPrice': instance.ShowPrice ?? '',
      'currencyType': instance.currencyType ?? '',
      'PriceVal': instance.PriceVal ?? 0.0,
      'NumberForContant': instance.NumberForContant ?? '',
      'ShowNumber': instance.ShowNumber ?? false,
      'Governorate': instance.Governorate ?? '',
      'Address_location': instance.Address_location ?? '',
      'Phone_Contact': instance.Phone_Contact ?? '',
      'CoreOrAsk': instance.CoreOrAsk ?? '',
      'UserOrStore': instance.UserOrStore ?? '',
      'ActionBackOffice': instance.ActionBackOffice ?? '',
      'ActionBOMessage': instance.ActionBOMessage ?? '',
      //without upload_fields and id
    };
  }

  Map<String, dynamic> toJsonToUpload() => _itemtoJsonToUpload(this);
  Map<String, dynamic> _itemtoJsonToUpload(CoreMainModel instance) {
    List<dynamic> ldListMedia = [];
    try {
      instance.ListMedia!.forEach((elementListMedia) {
        ldListMedia.add(elementListMedia.toJsonID());
      });
    } catch (exp) {
      ldListMedia = [];
    }

    List<dynamic> ldListAttributes = [];
    try {
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    } catch (exp) {
      ldListAttributes = [];
    }

    Map<String, dynamic>? UserImgtmp = null;
    try {
      UserImgtmp = instance.UserImg!.toJsonID();
    } catch (exp) {}

    Map<String, dynamic>? StoreImgLogotmp = null;
    try {
      StoreImgLogotmp = instance.StoreImgLogo!.toJsonID();
    } catch (exp) {}

    return <String, dynamic>{
      'Index': instance.Index ?? 0,
      'DepartmentId': instance.DepartmentId ?? '',
      'CategoryId': instance.CategoryId ?? '',
      'Operation': instance.Operation ?? '',
      'Title': instance.Title ?? '',
      'Description': instance.Description ?? '',
      'ListMedia': ldListMedia,
      'FullText': instance.FullText ?? '',
      'HaveReels': instance.HaveReels ?? false,
      'JustReel': instance.JustReel ?? false,
      'ListAttributes': ldListAttributes,
      'UserId': instance.UserId ?? '',
      'FromStoreOrUser': instance.FromStoreOrUser ?? '',
      'UserName': instance.UserName ?? '',
      'UserImg': UserImgtmp,
      'StoreId': instance.StoreId ?? '',
      'StoreName': instance.StoreName ?? '',
      'StoreImgLogo': StoreImgLogotmp,
      'DateCreated': instance.DateCreated != null
          ? instance.DateCreated!.toIso8601String()
          : '',
      'DateReleas': instance.DateReleas != null
          ? instance.DateReleas!.toIso8601String()
          : '',
      'haveExpired': instance.haveExpired ?? false,
      'DateExpired': instance.DateExpired != null
          ? instance.DateExpired!.toIso8601String()
          : '',
      'Expired': instance.Expired ?? 0,
      'Status_Show': instance.Status_Show ?? '',
      'Number_Views': instance.Number_Views ?? 0,
      'Number_Like': instance.Number_Like ?? 0,
      'Number_Conversations': instance.Number_Conversations ?? 0,
      'Close_From_How': instance.Close_From_How ?? '',
      'ColserUSer': instance.ColserUSer ?? '',
      'ShowPrice': instance.ShowPrice ?? '',
      'currencyType': instance.currencyType ?? '',
      'PriceVal': instance.PriceVal ?? 0.0,
      'NumberForContant': instance.NumberForContant ?? '',
      'ShowNumber': instance.ShowNumber ?? false,
      'Governorate': instance.Governorate ?? '',
      'Address_location': instance.Address_location ?? '',
      'Phone_Contact': instance.Phone_Contact ?? '',
      'CoreOrAsk': instance.CoreOrAsk ?? '',
      'UserOrStore': instance.UserOrStore ?? '',
      'ActionBackOffice': instance.ActionBackOffice ?? '',
      'ActionBOMessage': instance.ActionBOMessage ?? '',
      'isBusyForDelete': instance.isBusyForDelete ?? false,
    };
  }

  Map<String, dynamic> toJsonWithoutElements() =>
      _itemtoJsonWithoutElements(this);
  Map<String, dynamic> _itemtoJsonWithoutElements(CoreMainModel instance) {
    return <String, dynamic>{
      'Index': instance.Index ?? 0,
      'DepartmentId': instance.DepartmentId ?? '',
      'CategoryId': instance.CategoryId ?? '',
      'Title': instance.Title ?? '',
      'Operation': instance.Operation ?? '',
      'Description': instance.Description ?? '',
      'HaveReels': instance.HaveReels ?? false,
      'JustReel': instance.JustReel ?? false,
      'FullText': instance.FullText ?? '',
      'UserId': instance.UserId ?? '',
      'FromStoreOrUser': instance.FromStoreOrUser ?? '',
      'UserName': instance.UserName ?? '',
      'StoreId': instance.StoreId ?? '',
      'StoreName': instance.StoreName ?? '',
      'DateCreated': instance.DateCreated != null
          ? instance.DateCreated!.toIso8601String()
          : '',
      'DateReleas': instance.DateReleas != null
          ? instance.DateReleas!.toIso8601String()
          : '',
      'haveExpired': instance.haveExpired ?? false,
      'DateExpired': instance.DateExpired != null
          ? instance.DateExpired!.toIso8601String()
          : '',
      'Expired': instance.Expired ?? 0,
      'Status_Show': instance.Status_Show ?? '',
      'Number_Views': instance.Number_Views ?? 0,
      'Number_Like': instance.Number_Like ?? 0,
      'Number_Conversations': instance.Number_Conversations ?? 0,
      'Close_From_How': instance.Close_From_How ?? '',
      'ColserUSer': instance.ColserUSer ?? '',
      'ShowPrice': instance.ShowPrice ?? '',
      'currencyType': instance.currencyType ?? '',
      'PriceVal': instance.PriceVal ?? 0.0,
      'NumberForContant': instance.NumberForContant ?? '',
      'ShowNumber': instance.ShowNumber ?? false,
      'Governorate': instance.Governorate ?? '',
      'Address_location': instance.Address_location ?? '',
      'Phone_Contact': instance.Phone_Contact ?? '',
      'ActionBackOffice': instance.ActionBackOffice ?? '',
      'ActionBOMessage': instance.ActionBOMessage ?? '',
      //without id
    };
  }

  Map<String, dynamic> toJsonSpecifiedElement() =>
      _itemToJsonSpecifiedElement(this);
  Map<String, dynamic> _itemToJsonSpecifiedElement(CoreMainModel instance) {
    List<dynamic> ldListAttributes = [];
    try {
      instance.ListAttributes!.forEach((elementListAttributes) {
        ldListAttributes.add(elementListAttributes.toJsonID());
      });
    } catch (exp) {
      ldListAttributes = [];
    }

    return <String, dynamic>{
      'FullText': instance.FullText ?? '',
      'ListAttributes': ldListAttributes,
    };
  }

  CoreMainModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'] ?? '';
    this.Index =
        int.parse(mapData['Index'] != null ? mapData['Index'].toString() : "0");
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    this.CategoryId = mapData['CategoryId'] ?? '';
    this.Operation = mapData['Operation'] ?? '';
    this.Title = mapData['Title'] ?? '';
    this.Description = mapData['Description'] ?? '';
    try {
      this.ListMedia = [];
      if (mapData['ListMedia'] != null) {
        if (mapData['ListMedia'].runtimeType == List<dynamic>) {
          //print('not else ListMedia');
          List<dynamic> ld = mapData['ListMedia'];

          List<Map<String, dynamic>>? lmd = [];
          ld.forEach((element) {
            if (element != null) {
              lmd.add(element);
            }
          });
          List<CoreMediaTable>? ListMediatmp = [];
          lmd.forEach((element) {
            CoreMediaTable coremediatabletmp =
                new CoreMediaTable.fromMap(element);
            ListMediatmp.add(coremediatabletmp);
          });
          this.ListMedia = ListMediatmp.toList();
        } else {
          print('else ListMedia');
          this.ListMedia = mapData['ListMedia'];
        }
      } else {
        this.ListMedia = [];
      }
    } catch (exp) {
      this.ListMedia = [];
    }

    this.FullText = mapData['FullText'] ?? '';
    this.HaveReels = mapData['HaveReels'] ?? false;
    this.JustReel = mapData['JustReel'] ?? false;
    try {
      this.ListAttributes = [];
      if (mapData['ListAttributes'] != null) {
        if (mapData['ListAttributes'].runtimeType == List<dynamic>) {
          //print('not else ListAttributes');
          List<dynamic> ld = mapData['ListAttributes'];

          List<Map<String, dynamic>>? lmd = [];
          ld.forEach((element) {
            if (element != null) {
              lmd.add(element);
            }
          });
          List<CoreDetailesModel>? ListAttributestmp = [];
          lmd.forEach((element) {
            CoreDetailesModel coredetailesmodeltmp =
                new CoreDetailesModel.fromMap(element);
            ListAttributestmp.add(coredetailesmodeltmp);
          });
          this.ListAttributes = ListAttributestmp.toList();
        } else {
          print('else ListAttributes');
          this.ListAttributes = mapData['ListAttributes'];
        }
      } else {
        this.ListAttributes = [];
      }
    } catch (exp) {
      this.ListAttributes = [];
    }

    this.UserId = mapData['UserId'] ?? '';
    this.FromStoreOrUser = mapData['FromStoreOrUser'] ?? '';
    this.UserName = mapData['UserName'] ?? '';
    // this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    final rawUserImg = mapData['UserImg'];
    Map<String, dynamic>? userImgJson;

// 1. If it’s already a Map, use it directly
    if (rawUserImg is Map<String, dynamic>) {
      userImgJson = rawUserImg;

// 2. If it’s a non‐empty String, try to JSON‐decode it
    } else if (rawUserImg is String && rawUserImg.isNotEmpty) {
      try {
        userImgJson = jsonDecode(rawUserImg) as Map<String, dynamic>;
      } catch (_) {
        // fall through to default
      }
    }

// 3. Instantiate MetaDataModel, falling back to your static ID map
    if (userImgJson != null) {
      this.UserImg = MetaDataModel.fromMap(userImgJson);
    } else {
      this.UserImg = MetaDataModel.fromMap(MetaDataModel.staticToJsonID());
    }
    //this.StoreImgLogo = (mapData['StoreImgLogo'] != null  && mapData['StoreImgLogo'] !='')?MetaDataModel.fromMap(mapData['StoreImgLogo']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;

    final rawStoreImgLogo = mapData['StoreImgLogo'];
    Map<String, dynamic>? storeImgLogoJson;

// 1. If it’s already a Map, use it directly
    if (rawStoreImgLogo is Map<String, dynamic>) {
      storeImgLogoJson = rawStoreImgLogo;

// 2. If it’s a non‐empty String, try to JSON‐decode it
    } else if (rawStoreImgLogo is String && rawStoreImgLogo.isNotEmpty) {
      try {
        storeImgLogoJson = jsonDecode(rawStoreImgLogo) as Map<String, dynamic>;
      } catch (_) {
        // fall through to default
      }
    }

// 3. Instantiate MetaDataModel, falling back to your static ID map
    if (storeImgLogoJson != null) {
      this.StoreImgLogo = MetaDataModel.fromMap(storeImgLogoJson);
    } else {
      this.StoreImgLogo = MetaDataModel.fromMap(MetaDataModel.staticToJsonID());
    }
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreName = mapData['StoreName'] ?? '';

    this.DateCreated = mapData['DateCreated'] == null
        ? null
        : DateTime.parse(mapData['DateCreated']);
    this.DateUpdate = mapData['DateCreated'] == null
        ? null
        : DateTime.parse(mapData['DateCreated']);
    this.DateReleas = mapData['DateReleas'] == null
        ? null
        : DateTime.parse(mapData['DateReleas']);
    this.haveExpired = mapData['haveExpired'] ?? false;
    this.DateExpired = mapData['DateExpired'] == null
        ? null
        : DateTime.parse(mapData['DateExpired']);
    this.Expired = mapData['Expired'] ?? 0;
    this.Status_Show = mapData['Status_Show'] ?? '';
    this.Number_Views = mapData['Number_Views'] ?? 0;
    this.Number_Like = mapData['Number_Like'] ?? 0;
    this.Number_Conversations = mapData['Number_Conversations'] ?? 0;
    this.Close_From_How = mapData['Close_From_How'] ?? '';
    this.ColserUSer = mapData['ColserUSer'] ?? '';
    this.ShowPrice = mapData['ShowPrice'] ?? '';
    this.currencyType = mapData['currencyType'] ?? '';
    this.PriceVal = double.parse(mapData['PriceVal'].toString()) ?? 0.0;
    this.NumberForContant = mapData['NumberForContant'] ?? '';
    this.ShowNumber = mapData['ShowNumber'] ?? false;
    this.Governorate = mapData['Governorate'] ?? '';
    this.Address_location = mapData['Address_location'] ?? '';
    this.Phone_Contact = mapData['Phone_Contact'] ?? '';
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.UserOrStore = mapData['UserOrStore'] ?? '';
    this.ActionBackOffice = mapData['ActionBackOffice'] ?? '';
    this.ActionBOMessage = mapData['ActionBOMessage'] ?? '';
  }

  CoreMainModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index =
        int.parse(mapData['Index'] != null ? mapData['Index'].toString() : "0");
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    this.CategoryId = mapData['CategoryId'] ?? '';
    this.Operation = mapData['Operation'] ?? '';
    this.Title = mapData['Title'] ?? '';
    this.Description = mapData['Description'] ?? '';
    try {
      this.ListMedia = [];
      if (mapData['ListMedia'] != null) {
        if (mapData['ListMedia'].runtimeType == List<dynamic>) {
          //print('not else ListMedia');
          List<dynamic> ld = mapData['ListMedia'];

          List<Map<String, dynamic>>? lmd = [];
          ld.forEach((element) {
            if (element != null) {
              lmd.add(element);
            }
          });
          List<CoreMediaTable>? ListMediatmp = [];
          lmd.forEach((element) {
            CoreMediaTable coremediatabletmp =
                new CoreMediaTable.fromMap(element);
            ListMediatmp.add(coremediatabletmp);
          });
          this.ListMedia = ListMediatmp.toList();
        } else {
          print('else ListMedia');
          this.ListMedia = mapData['ListMedia'];
        }
      } else {
        this.ListMedia = [];
      }
    } catch (exp) {
      this.ListMedia = [];
    }

    this.FullText = mapData['FullText'] ?? '';
    this.HaveReels = mapData['HaveReels'] ?? false;
    this.JustReel = mapData['JustReel'] ?? false;
    try {
      this.ListAttributes = [];
      if (mapData['ListAttributes'] != null) {
        if (mapData['ListAttributes'].runtimeType == List<dynamic>) {
          //print('not else ListAttributes');
          List<dynamic> ld = mapData['ListAttributes'];

          List<Map<String, dynamic>>? lmd = [];
          ld.forEach((element) {
            if (element != null) {
              lmd.add(element);
            }
          });
          List<CoreDetailesModel>? ListAttributestmp = [];
          lmd.forEach((element) {
            CoreDetailesModel coredetailesmodeltmp =
                new CoreDetailesModel.fromMap(element);
            ListAttributestmp.add(coredetailesmodeltmp);
          });
          this.ListAttributes = ListAttributestmp.toList();
        } else {
          print('else ListAttributes');
          this.ListAttributes = mapData['ListAttributes'];
        }
      } else {
        this.ListAttributes = [];
      }
    } catch (exp) {
      this.ListAttributes = [];
    }

    this.UserId = mapData['UserId'] ?? '';
    this.FromStoreOrUser = mapData['FromStoreOrUser'] ?? '';
    this.UserName = mapData['UserName'] ?? '';

    //this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    // this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    final rawUserImg = mapData['UserImg'];
    Map<String, dynamic>? userImgJson;

// 1. If it’s already a Map, use it directly
    if (rawUserImg is Map<String, dynamic>) {
      userImgJson = rawUserImg;

// 2. If it’s a non‐empty String, try to JSON‐decode it
    } else if (rawUserImg is String && rawUserImg.isNotEmpty) {
      try {
        userImgJson = jsonDecode(rawUserImg) as Map<String, dynamic>;
      } catch (_) {
        // fall through to default
      }
    }

// 3. Instantiate MetaDataModel, falling back to your static ID map
    if (userImgJson != null) {
      this.UserImg = MetaDataModel.fromMap(userImgJson);
    } else {
      this.UserImg = MetaDataModel.fromMap(MetaDataModel.staticToJsonID());
    }
    //this.StoreImgLogo = (mapData['StoreImgLogo'] != null  && mapData['StoreImgLogo'] !='')?MetaDataModel.fromMap(mapData['StoreImgLogo']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;

    final rawStoreImgLogo = mapData['StoreImgLogo'];
    Map<String, dynamic>? storeImgLogoJson;

// 1. If it’s already a Map, use it directly
    if (rawStoreImgLogo is Map<String, dynamic>) {
      storeImgLogoJson = rawStoreImgLogo;

// 2. If it’s a non‐empty String, try to JSON‐decode it
    } else if (rawStoreImgLogo is String && rawStoreImgLogo.isNotEmpty) {
      try {
        storeImgLogoJson = jsonDecode(rawStoreImgLogo) as Map<String, dynamic>;
      } catch (_) {
        // fall through to default
      }
    }

// 3. Instantiate MetaDataModel, falling back to your static ID map
    if (storeImgLogoJson != null) {
      this.StoreImgLogo = MetaDataModel.fromMap(storeImgLogoJson);
    } else {
      this.StoreImgLogo = MetaDataModel.fromMap(MetaDataModel.staticToJsonID());
    }
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreName = mapData['StoreName'] ?? '';
    // this.StoreImgLogo = (mapData['StoreImgLogo'] != null  && mapData['StoreImgLogo'] !='')?MetaDataModel.fromMap(mapData['StoreImgLogo']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DateCreated = mapData['DateCreated'] == null
        ? null
        : DateTime.parse(mapData['DateCreated']);
    this.DateUpdate = mapData['DateCreated'] == null
        ? null
        : DateTime.parse(mapData['DateCreated']);
    this.DateReleas = mapData['DateReleas'] == null
        ? null
        : DateTime.parse(mapData['DateReleas']);
    this.haveExpired = mapData['haveExpired'] ?? false;
    this.DateExpired = mapData['DateExpired'] == null
        ? null
        : DateTime.parse(mapData['DateExpired']);
    this.Expired = mapData['Expired'] ?? 0;
    this.Status_Show = mapData['Status_Show'] ?? '';
    this.Number_Views = mapData['Number_Views'] ?? 0;
    this.Number_Like = mapData['Number_Like'] ?? 0;
    this.Number_Conversations = mapData['Number_Conversations'] ?? 0;
    this.Close_From_How = mapData['Close_From_How'] ?? '';
    this.ColserUSer = mapData['ColserUSer'] ?? '';
    this.ShowPrice = mapData['ShowPrice'] ?? '';
    this.currencyType = mapData['currencyType'] ?? '';
    this.PriceVal = double.parse(mapData['PriceVal'].toString()) ?? 0.0;
    this.NumberForContant = mapData['NumberForContant'] ?? '';
    this.ShowNumber = mapData['ShowNumber'] ?? false;
    this.Governorate = mapData['Governorate'] ?? '';
    this.Address_location = mapData['Address_location'] ?? '';
    this.Phone_Contact = mapData['Phone_Contact'] ?? '';
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.UserOrStore = mapData['UserOrStore'] ?? '';
    this.ActionBackOffice = mapData['ActionBackOffice'] ?? '';
    this.ActionBOMessage = mapData['ActionBOMessage'] ?? '';
  }

  CoreMainModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.Index =
        int.parse(mapData['Index'] != null ? mapData['Index'].toString() : "0");
    this.DepartmentId = mapData['DepartmentId'] ?? '';
    this.CategoryId = mapData['CategoryId'] ?? '';
    this.Operation = mapData['Operation'] ?? '';
    this.Title = mapData['Title'] ?? '';
    this.Description = mapData['Description'] ?? '';
    try {
      this.ListMedia = [];
      if (mapData['ListMedia'] != null) {
        if (mapData['ListMedia'].runtimeType == List<dynamic>) {
          //print('not else ListMedia');
          List<dynamic> ld = mapData['ListMedia'];

          List<Map<String, dynamic>>? lmd = [];
          ld.forEach((element) {
            if (element != null) {
              lmd.add(element);
            }
          });
          List<CoreMediaTable>? ListMediatmp = [];
          lmd.forEach((element) {
            CoreMediaTable coremediatabletmp =
                new CoreMediaTable.fromMap(element);
            ListMediatmp.add(coremediatabletmp);
          });
          this.ListMedia = ListMediatmp.toList();
        } else {
          print('else ListMedia');
          this.ListMedia = mapData['ListMedia'];
        }
      } else {
        this.ListMedia = [];
      }
    } catch (exp) {
      this.ListMedia = [];
    }

    this.FullText = mapData['FullText'] ?? '';
    this.HaveReels = mapData['HaveReels'] ?? false;
    this.JustReel = mapData['JustReel'] ?? false;
    try {
      this.ListAttributes = [];
      if (mapData['ListAttributes'] != null) {
        if (mapData['ListAttributes'].runtimeType == List<dynamic>) {
          List<dynamic> ld = mapData['ListAttributes'];

          List<Map<String, dynamic>>? lmd = [];
          ld.forEach((element) {
            if (element != null) {
              lmd.add(element);
            }
          });
          List<CoreDetailesModel>? ListAttributestmp = [];
          lmd.forEach((element) {
            CoreDetailesModel coredetailesmodeltmp =
                new CoreDetailesModel.fromMap(element);
            ListAttributestmp.add(coredetailesmodeltmp);
          });
          this.ListAttributes = ListAttributestmp.toList();
        } else {
          this.ListAttributes = mapData['ListAttributes'];
        }
      } else {
        this.ListAttributes = [];
      }
    } catch (exp) {
      this.ListAttributes = [];
    }

    this.UserId = mapData['UserId'] ?? '';
    this.FromStoreOrUser = mapData['FromStoreOrUser'] ?? '';
    this.UserName = mapData['UserName'] ?? '';
    // this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    // this.UserImg = (mapData['UserImg'] != null  && mapData['UserImg'] !='')?MetaDataModel.fromMap(mapData['UserImg']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    final rawUserImg = mapData['UserImg'];
    Map<String, dynamic>? userImgJson;

// 1. If it’s already a Map, use it directly
    if (rawUserImg is Map<String, dynamic>) {
      userImgJson = rawUserImg;

// 2. If it’s a non‐empty String, try to JSON‐decode it
    } else if (rawUserImg is String && rawUserImg.isNotEmpty) {
      try {
        userImgJson = jsonDecode(rawUserImg) as Map<String, dynamic>;
      } catch (_) {
        // fall through to default
      }
    }

// 3. Instantiate MetaDataModel, falling back to your static ID map
    if (userImgJson != null) {
      this.UserImg = MetaDataModel.fromMap(userImgJson);
    } else {
      this.UserImg = MetaDataModel.fromMap(MetaDataModel.staticToJsonID());
    }
    //this.StoreImgLogo = (mapData['StoreImgLogo'] != null  && mapData['StoreImgLogo'] !='')?MetaDataModel.fromMap(mapData['StoreImgLogo']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;

    final rawStoreImgLogo = mapData['StoreImgLogo'];
    Map<String, dynamic>? storeImgLogoJson;

// 1. If it’s already a Map, use it directly
    if (rawStoreImgLogo is Map<String, dynamic>) {
      storeImgLogoJson = rawStoreImgLogo;

// 2. If it’s a non‐empty String, try to JSON‐decode it
    } else if (rawStoreImgLogo is String && rawStoreImgLogo.isNotEmpty) {
      try {
        storeImgLogoJson = jsonDecode(rawStoreImgLogo) as Map<String, dynamic>;
      } catch (_) {
        // fall through to default
      }
    }

// 3. Instantiate MetaDataModel, falling back to your static ID map
    if (storeImgLogoJson != null) {
      this.StoreImgLogo = MetaDataModel.fromMap(storeImgLogoJson);
    } else {
      this.StoreImgLogo = MetaDataModel.fromMap(MetaDataModel.staticToJsonID());
    }
    this.StoreId = mapData['StoreId'] ?? '';
    this.StoreName = mapData['StoreName'] ?? '';
    //this.StoreImgLogo = (mapData['StoreImgLogo'] != null  && mapData['StoreImgLogo'] !='')?MetaDataModel.fromMap(mapData['StoreImgLogo']): MetaDataModel.fromMap(MetaDataModel.staticToJsonID()) ;
    this.DateCreated = mapData['DateCreated'] == null
        ? null
        : DateTime.parse(mapData['DateCreated']);
    this.DateReleas = mapData['DateReleas'] == null
        ? null
        : DateTime.parse(mapData['DateReleas']);
    this.haveExpired = mapData['haveExpired'] ?? false;
    this.DateExpired = mapData['DateExpired'] == null
        ? null
        : DateTime.parse(mapData['DateExpired']);
    this.Expired = mapData['Expired'] ?? 0;
    this.Status_Show = mapData['Status_Show'] ?? '';
    this.Number_Views = mapData['Number_Views'] ?? 0;
    this.Number_Like = mapData['Number_Like'] ?? 0;
    this.Number_Conversations = mapData['Number_Conversations'] ?? 0;
    this.Close_From_How = mapData['Close_From_How'] ?? '';
    this.ColserUSer = mapData['ColserUSer'] ?? '';
    this.ShowPrice = mapData['ShowPrice'] ?? '';
    this.currencyType = mapData['currencyType'] ?? '';
    this.PriceVal = double.parse(mapData['PriceVal'].toString()) ?? 0.0;
    this.NumberForContant = mapData['NumberForContant'] ?? '';
    this.ShowNumber = mapData['ShowNumber'] ?? false;
    this.Governorate = mapData['Governorate'] ?? '';
    this.Address_location = mapData['Address_location'] ?? '';
    this.Phone_Contact = mapData['Phone_Contact'] ?? '';
    this.CoreOrAsk = mapData['CoreOrAsk'] ?? '';
    this.UserOrStore = mapData['UserOrStore'] ?? '';
    this.ActionBackOffice = mapData['ActionBackOffice'] ?? '';
    this.ActionBOMessage = mapData['ActionBOMessage'] ?? '';

    this.datatoUpload = mapData['datatoUpload'];
    this.thumbaleDatatoUpload = mapData['thumbaleDatatoUpload'];
  }
}
