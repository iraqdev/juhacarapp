
import 'dart:convert';
import 'package:juhacar/constants/global_variables.dart';

import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/generateMOd/MainTableModel.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';
import 'package:juhacar/model/OrganizationModel.dart';
import 'package:juhacar/model/juhacarModels/ATypePropertyModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/BannerItemModel.dart';
import 'package:juhacar/model/juhacarModels/BubbleItemModel.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/juhacarModels/HierarchyPropertyModel.dart';
import 'package:juhacar/model/juhacarModels/MainTableFeedback.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/juhacarModels/Updatelogtable.dart';
import 'package:juhacar/model/juhacarModels/UserFeedbackOnCore.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:http/http.dart' as http;
import 'package:juhacar/model/juhacarModels/TestDModel.dart';





 import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/MyVehicleModel.dart';


   import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';




class NotificationModelServiceFutureList extends BaseServiceFutureList<NotificationModel> {
  NotificationModelServiceFutureList() : super(NotificationModel.staticNameCollection());
  NotificationModel build(final Map<String, dynamic> data) => NotificationModel.fromMap(data);
}

class NotificationModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<NotificationModel> {
  NotificationModelServiceFutureOnceByHisID() : super(NotificationModel.staticNameCollection());
  NotificationModel build(final Map<String, dynamic> data) => NotificationModel.fromMap(data);
}

// class NotificationModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<NotificationModel> {
//   NotificationModelServiceFutureListByIdParent() : super(NotificationModel.staticNameCollection());
//   NotificationModel build(final Map<String, dynamic> data) => NotificationModel.fromMap(data);
// }

class NotificationModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<NotificationModel> {
  NotificationModelServiceFutureListDynSerch() : super(NotificationModel.staticNameCollection());
  NotificationModel build(final Map<String, dynamic> data) => NotificationModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class NotificationModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<NotificationModel> {
  NotificationModelServiceFutureListDynNextPrev() : super(NotificationModel.staticNameCollection());
  NotificationModel build(final Map<String, dynamic> data) => NotificationModel.fromMap(data);
}


class UserFeedbackOnCoreServiceFutureList extends BaseServiceFutureList<UserFeedbackOnCore> {
  UserFeedbackOnCoreServiceFutureList() : super(UserFeedbackOnCore.staticNameCollection());
  UserFeedbackOnCore build(final Map<String, dynamic> data) => UserFeedbackOnCore.fromMap(data);
}

class UserFeedbackOnCoreServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<UserFeedbackOnCore> {
  UserFeedbackOnCoreServiceFutureOnceByHisID() : super(UserFeedbackOnCore.staticNameCollection());
  UserFeedbackOnCore build(final Map<String, dynamic> data) => UserFeedbackOnCore.fromMap(data);
}

// class UserFeedbackOnCoreServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<UserFeedbackOnCore> {
//   UserFeedbackOnCoreServiceFutureListByIdParent() : super(UserFeedbackOnCore.staticNameCollection());
//   UserFeedbackOnCore build(final Map<String, dynamic> data) => UserFeedbackOnCore.fromMap(data);
// }

class UserFeedbackOnCoreServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<UserFeedbackOnCore> {
  UserFeedbackOnCoreServiceFutureListDynSerch() : super(UserFeedbackOnCore.staticNameCollection());
  UserFeedbackOnCore build(final Map<String, dynamic> data) => UserFeedbackOnCore.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class UserFeedbackOnCoreServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<UserFeedbackOnCore> {
  UserFeedbackOnCoreServiceFutureListDynNextPrev() : super(UserFeedbackOnCore.staticNameCollection());
  UserFeedbackOnCore build(final Map<String, dynamic> data) => UserFeedbackOnCore.fromMap(data);
}



class MainTableFeedbackServiceFutureList extends BaseServiceFutureList<MainTableFeedback> {
  MainTableFeedbackServiceFutureList() : super(MainTableFeedback.staticNameCollection());
  MainTableFeedback build(final Map<String, dynamic> data) => MainTableFeedback.fromMap(data);
}

class MainTableFeedbackServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<MainTableFeedback> {
  MainTableFeedbackServiceFutureOnceByHisID() : super(MainTableFeedback.staticNameCollection());
  MainTableFeedback build(final Map<String, dynamic> data) => MainTableFeedback.fromMap(data);
}

// class MainTableFeedbackServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<MainTableFeedback> {
//   MainTableFeedbackServiceFutureListByIdParent() : super(MainTableFeedback.staticNameCollection());
//   MainTableFeedback build(final Map<String, dynamic> data) => MainTableFeedback.fromMap(data);
// }

class MainTableFeedbackServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<MainTableFeedback> {
  MainTableFeedbackServiceFutureListDynSerch() : super(MainTableFeedback.staticNameCollection());
  MainTableFeedback build(final Map<String, dynamic> data) => MainTableFeedback.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class MainTableFeedbackServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<MainTableFeedback> {
  MainTableFeedbackServiceFutureListDynNextPrev() : super(MainTableFeedback.staticNameCollection());
  MainTableFeedback build(final Map<String, dynamic> data) => MainTableFeedback.fromMap(data);
}

class UpdatelogtableServiceFutureList extends BaseServiceFutureList<Updatelogtable> {
  UpdatelogtableServiceFutureList() : super(Updatelogtable.staticNameCollection());
  Updatelogtable build(final Map<String, dynamic> data) => Updatelogtable.fromMap(data);
}

class UpdatelogtableServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<Updatelogtable> {
  UpdatelogtableServiceFutureOnceByHisID() : super(Updatelogtable.staticNameCollection());
  Updatelogtable build(final Map<String, dynamic> data) => Updatelogtable.fromMap(data);
}

// class UpdatelogtableServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<Updatelogtable> {
//   UpdatelogtableServiceFutureListByIdParent() : super(Updatelogtable.staticNameCollection());
//   Updatelogtable build(final Map<String, dynamic> data) => Updatelogtable.fromMap(data);
// }

class UpdatelogtableServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<Updatelogtable> {
  UpdatelogtableServiceFutureListDynSerch() : super(Updatelogtable.staticNameCollection());
  Updatelogtable build(final Map<String, dynamic> data) => Updatelogtable.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class UpdatelogtableServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<Updatelogtable> {
  UpdatelogtableServiceFutureListDynNextPrev() : super(Updatelogtable.staticNameCollection());
  Updatelogtable build(final Map<String, dynamic> data) => Updatelogtable.fromMap(data);
}



class BubbleItemModelServiceFutureList extends BaseServiceFutureList<BubbleItemModel> {
  BubbleItemModelServiceFutureList() : super(BubbleItemModel.staticNameCollection());
  BubbleItemModel build(final Map<String, dynamic> data) => BubbleItemModel.fromMap(data);
}

class BubbleItemModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<BubbleItemModel> {
  BubbleItemModelServiceFutureOnceByHisID() : super(BubbleItemModel.staticNameCollection());
  BubbleItemModel build(final Map<String, dynamic> data) => BubbleItemModel.fromMap(data);
}

// class BubbleItemModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<BubbleItemModel> {
//   BubbleItemModelServiceFutureListByIdParent() : super(BubbleItemModel.staticNameCollection());
//   BubbleItemModel build(final Map<String, dynamic> data) => BubbleItemModel.fromMap(data);
// }

class BubbleItemModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<BubbleItemModel> {
  BubbleItemModelServiceFutureListDynSerch() : super(BubbleItemModel.staticNameCollection());
  BubbleItemModel build(final Map<String, dynamic> data) => BubbleItemModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class BubbleItemModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<BubbleItemModel> {
  BubbleItemModelServiceFutureListDynNextPrev() : super(BubbleItemModel.staticNameCollection());
  BubbleItemModel build(final Map<String, dynamic> data) => BubbleItemModel.fromMap(data);
}


class BannerItemModelServiceFutureList extends BaseServiceFutureList<BannerItemModel> {
  BannerItemModelServiceFutureList() : super(BannerItemModel.staticNameCollection());
  BannerItemModel build(final Map<String, dynamic> data) => BannerItemModel.fromMap(data);
}

class BannerItemModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<BannerItemModel> {
  BannerItemModelServiceFutureOnceByHisID() : super(BannerItemModel.staticNameCollection());
  BannerItemModel build(final Map<String, dynamic> data) => BannerItemModel.fromMap(data);
}

class BannerItemModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<BannerItemModel> {
  BannerItemModelServiceFutureListDynSerch() : super(BannerItemModel.staticNameCollection());
  BannerItemModel build(final Map<String, dynamic> data) => BannerItemModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class BannerItemModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<BannerItemModel> {
  BannerItemModelServiceFutureListDynNextPrev() : super(BannerItemModel.staticNameCollection());
  BannerItemModel build(final Map<String, dynamic> data) => BannerItemModel.fromMap(data);
}

class ConvMessageModelServiceFutureList extends BaseServiceFutureList<ConvMessageModel> {
  ConvMessageModelServiceFutureList() : super(ConvMessageModel.staticNameCollection());
  ConvMessageModel build(final Map<String, dynamic> data) => ConvMessageModel.fromMap(data);
}

class ConvMessageModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<ConvMessageModel> {
  ConvMessageModelServiceFutureOnceByHisID() : super(ConvMessageModel.staticNameCollection());
  ConvMessageModel build(final Map<String, dynamic> data) => ConvMessageModel.fromMap(data);
}


class ConvMessageModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<ConvMessageModel> {
  ConvMessageModelServiceFutureListDynSerch() : super(ConvMessageModel.staticNameCollection());
  ConvMessageModel build(final Map<String, dynamic> data) => ConvMessageModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class ConvMessageModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<ConvMessageModel> {
  ConvMessageModelServiceFutureListDynNextPrev() : super(ConvMessageModel.staticNameCollection());
  ConvMessageModel build(final Map<String, dynamic> data) => ConvMessageModel.fromMap(data);
}

class ConversationsModelServiceFutureList extends BaseServiceFutureList<ConversationsModel> {
  ConversationsModelServiceFutureList() : super(ConversationsModel.staticNameCollection());
  ConversationsModel build(final Map<String, dynamic> data) => ConversationsModel.fromMap(data);
}

class ConversationsModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<ConversationsModel> {
  ConversationsModelServiceFutureOnceByHisID() : super(ConversationsModel.staticNameCollection());
  ConversationsModel build(final Map<String, dynamic> data) => ConversationsModel.fromMap(data);
}

// class ConversationsModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<ConversationsModel> {
//   ConversationsModelServiceFutureListByIdParent() : super(ConversationsModel.staticNameCollection());
//   ConversationsModel build(final Map<String, dynamic> data) => ConversationsModel.fromMap(data);
// }

class ConversationsModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<ConversationsModel> {
  ConversationsModelServiceFutureListDynSerch() : super(ConversationsModel.staticNameCollection());
  ConversationsModel build(final Map<String, dynamic> data) => ConversationsModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class ConversationsModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<ConversationsModel> {
  ConversationsModelServiceFutureListDynNextPrev() : super(ConversationsModel.staticNameCollection());
  ConversationsModel build(final Map<String, dynamic> data) => ConversationsModel.fromMap(data);
}

//abstrac
//CoreMainModelServiceStreamerList
//CoreMainModelServiceStreamerOnceByHisID
//CoreMainModelServiceFutureList
//CoreMainModelServiceFutureListByHisID
//CoreMainModelServiceStreamerListByIdParent
//CoreMainModelServiceFutureListByIdParent



class CoreReactUserModelServiceFutureList extends BaseServiceFutureList<CoreReactUserModel> {
  CoreReactUserModelServiceFutureList() : super(CoreReactUserModel.staticNameCollection());
  CoreReactUserModel build(final Map<String, dynamic> data) => CoreReactUserModel.fromMap(data);
}

class CoreReactUserModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<CoreReactUserModel> {
  CoreReactUserModelServiceFutureOnceByHisID() : super(CoreReactUserModel.staticNameCollection());
  CoreReactUserModel build(final Map<String, dynamic> data) => CoreReactUserModel.fromMap(data);
}

// class CoreReactUserModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<CoreReactUserModel> {
//   CoreReactUserModelServiceFutureListByIdParent() : super(CoreReactUserModel.staticNameCollection());
//   CoreReactUserModel build(final Map<String, dynamic> data) => CoreReactUserModel.fromMap(data);
// }

class CoreReactUserModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<CoreReactUserModel> {
  CoreReactUserModelServiceFutureListDynSerch() : super(CoreReactUserModel.staticNameCollection());
  CoreReactUserModel build(final Map<String, dynamic> data) => CoreReactUserModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class CoreReactUserModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<CoreReactUserModel> {
  CoreReactUserModelServiceFutureListDynNextPrev() : super(CoreReactUserModel.staticNameCollection());
  CoreReactUserModel build(final Map<String, dynamic> data) => CoreReactUserModel.fromMap(data);
}

class CoreMainModelServiceFutureList extends BaseServiceFutureList<CoreMainModel> {
  CoreMainModelServiceFutureList() : super(CoreMainModel.staticNameCollection());
  CoreMainModel build(final Map<String, dynamic> data) => CoreMainModel.fromMap(data);
}

class CoreMainModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<CoreMainModel> {
  CoreMainModelServiceFutureOnceByHisID() : super(CoreMainModel.staticNameCollection());
  CoreMainModel build(final Map<String, dynamic> data) => CoreMainModel.fromMap(data);
}

// class CoreMainModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<CoreMainModel> {
//   CoreMainModelServiceFutureListByIdParent() : super(CoreMainModel.staticNameCollection());
//   CoreMainModel build(final Map<String, dynamic> data) => CoreMainModel.fromMap(data);
// }

class CoreMainModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<CoreMainModel> {
  CoreMainModelServiceFutureListDynSerch() : super(CoreMainModel.staticNameCollection());
  CoreMainModel build(final Map<String, dynamic> data) => CoreMainModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class CoreMainModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<CoreMainModel> {
  CoreMainModelServiceFutureListDynNextPrev() : super(CoreMainModel.staticNameCollection());
  CoreMainModel build(final Map<String, dynamic> data) => CoreMainModel.fromMap(data);
}
class CoreMainModelServiceFutureCountDynNextPrev extends BaseServiceFutureCountDynNextPrev<CoreMainModel> {
  CoreMainModelServiceFutureCountDynNextPrev() : super(CoreMainModel.staticNameCollection());
  CoreMainModel build(final Map<String, dynamic> data) => CoreMainModel.fromMap(data);
}
class StoresModelServiceFutureList extends BaseServiceFutureList<StoresModel> {
  StoresModelServiceFutureList() : super(StoresModel.staticNameCollection());
  StoresModel build(final Map<String, dynamic> data) => StoresModel.fromMap(data);
}

class StoresModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<StoresModel> {
  StoresModelServiceFutureOnceByHisID() : super(StoresModel.staticNameCollection());
  StoresModel build(final Map<String, dynamic> data) => StoresModel.fromMap(data);
}
class UserAppServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<UserApp> {
  UserAppServiceFutureOnceByHisID() : super(UserApp.staticNameCollection());
  UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
}

// class StoresModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<StoresModel> {
//   StoresModelServiceFutureListByIdParent() : super(StoresModel.staticNameCollection());
//   StoresModel build(final Map<String, dynamic> data) => StoresModel.fromMap(data);
// }

class StoresModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<StoresModel> {
  StoresModelServiceFutureListDynSerch() : super(StoresModel.staticNameCollection());
  StoresModel build(final Map<String, dynamic> data) => StoresModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class StoresModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<StoresModel> {
  StoresModelServiceFutureListDynNextPrev() : super(StoresModel.staticNameCollection());
  StoresModel build(final Map<String, dynamic> data) => StoresModel.fromMap(data);
}


class SettingSchemaModelServiceFutureList extends BaseServiceFutureList<SettingSchemaModel> {
  SettingSchemaModelServiceFutureList() : super(SettingSchemaModel.staticNameCollection());
  SettingSchemaModel build(final Map<String, dynamic> data) => SettingSchemaModel.fromMap(data);
}

class SettingSchemaModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<SettingSchemaModel> {
  SettingSchemaModelServiceFutureOnceByHisID() : super(SettingSchemaModel.staticNameCollection());
  SettingSchemaModel build(final Map<String, dynamic> data) => SettingSchemaModel.fromMap(data);
}

// class SettingSchemaModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<SettingSchemaModel> {
//   SettingSchemaModelServiceFutureListByIdParent() : super(SettingSchemaModel.staticNameCollection());
//   SettingSchemaModel build(final Map<String, dynamic> data) => SettingSchemaModel.fromMap(data);
// }

class SettingSchemaModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<SettingSchemaModel> {
  SettingSchemaModelServiceFutureListDynSerch() : super(SettingSchemaModel.staticNameCollection());
  SettingSchemaModel build(final Map<String, dynamic> data) => SettingSchemaModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class SettingSchemaModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<SettingSchemaModel> {
  SettingSchemaModelServiceFutureListDynNextPrev() : super(SettingSchemaModel.staticNameCollection());
  SettingSchemaModel build(final Map<String, dynamic> data) => SettingSchemaModel.fromMap(data);
}


class SettingCategoriesModelServiceFutureList extends BaseServiceFutureList<SettingCategoriesModel> {
  SettingCategoriesModelServiceFutureList() : super(SettingCategoriesModel.staticNameCollection());
  SettingCategoriesModel build(final Map<String, dynamic> data) => SettingCategoriesModel.fromMap(data);
}

class SettingCategoriesModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<SettingCategoriesModel> {
  SettingCategoriesModelServiceFutureOnceByHisID() : super(SettingCategoriesModel.staticNameCollection());
  SettingCategoriesModel build(final Map<String, dynamic> data) => SettingCategoriesModel.fromMap(data);
}

// class SettingCategoriesModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<SettingCategoriesModel> {
//   SettingCategoriesModelServiceFutureListByIdParent() : super(SettingCategoriesModel.staticNameCollection());
//   SettingCategoriesModel build(final Map<String, dynamic> data) => SettingCategoriesModel.fromMap(data);
// }

class SettingCategoriesModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<SettingCategoriesModel> {
  SettingCategoriesModelServiceFutureListDynSerch() : super(SettingCategoriesModel.staticNameCollection());
  SettingCategoriesModel build(final Map<String, dynamic> data) => SettingCategoriesModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class SettingCategoriesModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<SettingCategoriesModel> {
  SettingCategoriesModelServiceFutureListDynNextPrev() : super(SettingCategoriesModel.staticNameCollection());
  SettingCategoriesModel build(final Map<String, dynamic> data) => SettingCategoriesModel.fromMap(data);
}


class SettingActivitiesModelServiceFutureList extends BaseServiceFutureList<SettingActivitiesModel> {
  SettingActivitiesModelServiceFutureList() : super(SettingActivitiesModel.staticNameCollection());
  SettingActivitiesModel build(final Map<String, dynamic> data) => SettingActivitiesModel.fromMap(data);
}

class SettingActivitiesModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<SettingActivitiesModel> {
  SettingActivitiesModelServiceFutureOnceByHisID() : super(SettingActivitiesModel.staticNameCollection());
  SettingActivitiesModel build(final Map<String, dynamic> data) => SettingActivitiesModel.fromMap(data);
}

// class SettingActivitiesModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<SettingActivitiesModel> {
//   SettingActivitiesModelServiceFutureListByIdParent() : super(SettingActivitiesModel.staticNameCollection());
//   SettingActivitiesModel build(final Map<String, dynamic> data) => SettingActivitiesModel.fromMap(data);
// }

class SettingActivitiesModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<SettingActivitiesModel> {
  SettingActivitiesModelServiceFutureListDynSerch() : super(SettingActivitiesModel.staticNameCollection());
  SettingActivitiesModel build(final Map<String, dynamic> data) => SettingActivitiesModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class SettingActivitiesModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<SettingActivitiesModel> {
  SettingActivitiesModelServiceFutureListDynNextPrev() : super(SettingActivitiesModel.staticNameCollection());
  SettingActivitiesModel build(final Map<String, dynamic> data) => SettingActivitiesModel.fromMap(data);
}




class SettingDepartmentModelServiceFutureList extends BaseServiceFutureList<SettingDepartmentModel> {
  SettingDepartmentModelServiceFutureList() : super(SettingDepartmentModel.staticNameCollection());
  SettingDepartmentModel build(final Map<String, dynamic> data) => SettingDepartmentModel.fromMap(data);
}

class SettingDepartmentModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<SettingDepartmentModel> {
  SettingDepartmentModelServiceFutureOnceByHisID() : super(SettingDepartmentModel.staticNameCollection());
  SettingDepartmentModel build(final Map<String, dynamic> data) => SettingDepartmentModel.fromMap(data);
}

// class SettingDepartmentModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<SettingDepartmentModel> {
//   SettingDepartmentModelServiceFutureListByIdParent() : super(SettingDepartmentModel.staticNameCollection());
//   SettingDepartmentModel build(final Map<String, dynamic> data) => SettingDepartmentModel.fromMap(data);
// }

class SettingDepartmentModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<SettingDepartmentModel> {
  SettingDepartmentModelServiceFutureListDynSerch() : super(SettingDepartmentModel.staticNameCollection());
  SettingDepartmentModel build(final Map<String, dynamic> data) => SettingDepartmentModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class SettingDepartmentModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<SettingDepartmentModel> {
  SettingDepartmentModelServiceFutureListDynNextPrev() : super(SettingDepartmentModel.staticNameCollection());
  SettingDepartmentModel build(final Map<String, dynamic> data) => SettingDepartmentModel.fromMap(data);
}



class SettingOperationModelServiceFutureList extends BaseServiceFutureList<SettingOperationModel> {
  SettingOperationModelServiceFutureList() : super(SettingOperationModel.staticNameCollection());
  SettingOperationModel build(final Map<String, dynamic> data) => SettingOperationModel.fromMap(data);
}

class SettingOperationModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<SettingOperationModel> {
  SettingOperationModelServiceFutureOnceByHisID() : super(SettingOperationModel.staticNameCollection());
  SettingOperationModel build(final Map<String, dynamic> data) => SettingOperationModel.fromMap(data);
}

// class SettingOperationModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<SettingOperationModel> {
//   SettingOperationModelServiceFutureListByIdParent() : super(SettingOperationModel.staticNameCollection());
//   SettingOperationModel build(final Map<String, dynamic> data) => SettingOperationModel.fromMap(data);
// }

class SettingOperationModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<SettingOperationModel> {
  SettingOperationModelServiceFutureListDynSerch() : super(SettingOperationModel.staticNameCollection());
  SettingOperationModel build(final Map<String, dynamic> data) => SettingOperationModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class SettingOperationModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<SettingOperationModel> {
  SettingOperationModelServiceFutureListDynNextPrev() : super(SettingOperationModel.staticNameCollection());
  SettingOperationModel build(final Map<String, dynamic> data) => SettingOperationModel.fromMap(data);
}



class ATypePropertyModelServiceFutureList extends BaseServiceFutureList<ATypePropertyModel> {
  ATypePropertyModelServiceFutureList() : super(ATypePropertyModel.staticNameCollection());
  ATypePropertyModel build(final Map<String, dynamic> data) => ATypePropertyModel.fromMap(data);
}

class ATypePropertyModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<ATypePropertyModel> {
  ATypePropertyModelServiceFutureOnceByHisID() : super(ATypePropertyModel.staticNameCollection());
  ATypePropertyModel build(final Map<String, dynamic> data) => ATypePropertyModel.fromMap(data);
}

// class ATypePropertyModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<ATypePropertyModel> {
//   ATypePropertyModelServiceFutureListByIdParent() : super(ATypePropertyModel.staticNameCollection());
//   ATypePropertyModel build(final Map<String, dynamic> data) => ATypePropertyModel.fromMap(data);
// }

class ATypePropertyModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<ATypePropertyModel> {
  ATypePropertyModelServiceFutureListDynSerch() : super(ATypePropertyModel.staticNameCollection());
  ATypePropertyModel build(final Map<String, dynamic> data) => ATypePropertyModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class ATypePropertyModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<ATypePropertyModel> {
  ATypePropertyModelServiceFutureListDynNextPrev() : super(ATypePropertyModel.staticNameCollection());
  ATypePropertyModel build(final Map<String, dynamic> data) => ATypePropertyModel.fromMap(data);
}

class SubLinkModelServiceFutureList extends BaseServiceFutureList<SubLinkModel> {
  SubLinkModelServiceFutureList() : super(SubLinkModel.staticNameCollection());
  SubLinkModel build(final Map<String, dynamic> data) => SubLinkModel.fromMap(data);
}

class SubLinkModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<SubLinkModel> {
  SubLinkModelServiceFutureOnceByHisID() : super(SubLinkModel.staticNameCollection());
  SubLinkModel build(final Map<String, dynamic> data) => SubLinkModel.fromMap(data);
}

// class SubLinkModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<SubLinkModel> {
//   SubLinkModelServiceFutureListByIdParent() : super(SubLinkModel.staticNameCollection());
//   SubLinkModel build(final Map<String, dynamic> data) => SubLinkModel.fromMap(data);
// }

class SubLinkModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<SubLinkModel> {
  SubLinkModelServiceFutureListDynSerch() : super(SubLinkModel.staticNameCollection());
  SubLinkModel build(final Map<String, dynamic> data) => SubLinkModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class SubLinkModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<SubLinkModel> {
  SubLinkModelServiceFutureListDynNextPrev() : super(SubLinkModel.staticNameCollection());
  SubLinkModel build(final Map<String, dynamic> data) => SubLinkModel.fromMap(data);
}



//abstrac
//HierarchyPropertyModelServiceStreamerList
//HierarchyPropertyModelServiceStreamerOnceByHisID
//HierarchyPropertyModelServiceFutureList
//HierarchyPropertyModelServiceFutureListByHisID
//HierarchyPropertyModelServiceStreamerListByIdParent
//HierarchyPropertyModelServiceFutureListByIdParent




class HierarchyPropertyModelServiceFutureList extends BaseServiceFutureList<HierarchyPropertyModel> {
  HierarchyPropertyModelServiceFutureList() : super(HierarchyPropertyModel.staticNameCollection());
  HierarchyPropertyModel build(final Map<String, dynamic> data) => HierarchyPropertyModel.fromMap(data);
}

class HierarchyPropertyModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<HierarchyPropertyModel> {
  HierarchyPropertyModelServiceFutureOnceByHisID() : super(HierarchyPropertyModel.staticNameCollection());
  HierarchyPropertyModel build(final Map<String, dynamic> data) => HierarchyPropertyModel.fromMap(data);
}

// class HierarchyPropertyModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<HierarchyPropertyModel> {
//   HierarchyPropertyModelServiceFutureListByIdParent() : super(HierarchyPropertyModel.staticNameCollection());
//   HierarchyPropertyModel build(final Map<String, dynamic> data) => HierarchyPropertyModel.fromMap(data);
// }

class HierarchyPropertyModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<HierarchyPropertyModel> {
  HierarchyPropertyModelServiceFutureListDynSerch() : super(HierarchyPropertyModel.staticNameCollection());
  HierarchyPropertyModel build(final Map<String, dynamic> data) => HierarchyPropertyModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class HierarchyPropertyModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<HierarchyPropertyModel> {
  HierarchyPropertyModelServiceFutureListDynNextPrev() : super(HierarchyPropertyModel.staticNameCollection());
  HierarchyPropertyModel build(final Map<String, dynamic> data) => HierarchyPropertyModel.fromMap(data);
}
class MyVehicleModelServiceFutureList extends BaseServiceFutureList<MyVehicleModel> {
  MyVehicleModelServiceFutureList() : super(MyVehicleModel.staticNameCollection());
  MyVehicleModel build(final Map<String, dynamic> data) => MyVehicleModel.fromMap(data);
}

class MyVehicleModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<MyVehicleModel> {
  MyVehicleModelServiceFutureOnceByHisID() : super(MyVehicleModel.staticNameCollection());
  MyVehicleModel build(final Map<String, dynamic> data) => MyVehicleModel.fromMap(data);
}

// class MyVehicleModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<MyVehicleModel> {
//   MyVehicleModelServiceFutureListByIdParent() : super(MyVehicleModel.staticNameCollection());
//   MyVehicleModel build(final Map<String, dynamic> data) => MyVehicleModel.fromMap(data);
// }

class MyVehicleModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<MyVehicleModel> {
  MyVehicleModelServiceFutureListDynSerch() : super(MyVehicleModel.staticNameCollection());
  MyVehicleModel build(final Map<String, dynamic> data) => MyVehicleModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class MyVehicleModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<MyVehicleModel> {
  MyVehicleModelServiceFutureListDynNextPrev() : super(MyVehicleModel.staticNameCollection());
  MyVehicleModel build(final Map<String, dynamic> data) => MyVehicleModel.fromMap(data);
}

//abstrac
//ATitlePropertyForAllAppModelServiceStreamerList
//ATitlePropertyForAllAppModelServiceStreamerOnceByHisID
//ATitlePropertyForAllAppModelServiceFutureList
//ATitlePropertyForAllAppModelServiceFutureListByHisID
//ATitlePropertyForAllAppModelServiceStreamerListByIdParent
//ATitlePropertyForAllAppModelServiceFutureListByIdParent




class ATitlePropertyForAllAppModelServiceFutureList extends BaseServiceFutureList<ATitlePropertyForAllAppModel> {
  ATitlePropertyForAllAppModelServiceFutureList() : super(ATitlePropertyForAllAppModel.staticNameCollection());
  ATitlePropertyForAllAppModel build(final Map<String, dynamic> data) => ATitlePropertyForAllAppModel.fromMap(data);
}

class ATitlePropertyForAllAppModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<ATitlePropertyForAllAppModel> {
  ATitlePropertyForAllAppModelServiceFutureOnceByHisID() : super(ATitlePropertyForAllAppModel.staticNameCollection());
  ATitlePropertyForAllAppModel build(final Map<String, dynamic> data) => ATitlePropertyForAllAppModel.fromMap(data);
}

// class ATitlePropertyForAllAppModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<ATitlePropertyForAllAppModel> {
//   ATitlePropertyForAllAppModelServiceFutureListByIdParent() : super(ATitlePropertyForAllAppModel.staticNameCollection());
//   ATitlePropertyForAllAppModel build(final Map<String, dynamic> data) => ATitlePropertyForAllAppModel.fromMap(data);
// }

class ATitlePropertyForAllAppModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<ATitlePropertyForAllAppModel> {
  ATitlePropertyForAllAppModelServiceFutureListDynSerch() : super(ATitlePropertyForAllAppModel.staticNameCollection());
  ATitlePropertyForAllAppModel build(final Map<String, dynamic> data) => ATitlePropertyForAllAppModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class ATitlePropertyForAllAppModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<ATitlePropertyForAllAppModel> {
  ATitlePropertyForAllAppModelServiceFutureListDynNextPrev() : super(ATitlePropertyForAllAppModel.staticNameCollection());
  ATitlePropertyForAllAppModel build(final Map<String, dynamic> data) => ATitlePropertyForAllAppModel.fromMap(data);
}



//  import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';


//abstrac
//AValuePropertyForAllAppModelServiceStreamerList
//AValuePropertyForAllAppModelServiceStreamerOnceByHisID
//AValuePropertyForAllAppModelServiceFutureList
//AValuePropertyForAllAppModelServiceFutureListByHisID
//AValuePropertyForAllAppModelServiceStreamerListByIdParent
//AValuePropertyForAllAppModelServiceFutureListByIdParent




class AValuePropertyForAllAppModelServiceFutureList extends BaseServiceFutureList<AValuePropertyForAllAppModel> {
  AValuePropertyForAllAppModelServiceFutureList() : super(AValuePropertyForAllAppModel.staticNameCollection());
  AValuePropertyForAllAppModel build(final Map<String, dynamic> data) => AValuePropertyForAllAppModel.fromMap(data);
}

class AValuePropertyForAllAppModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<AValuePropertyForAllAppModel> {
  AValuePropertyForAllAppModelServiceFutureOnceByHisID() : super(AValuePropertyForAllAppModel.staticNameCollection());
  AValuePropertyForAllAppModel build(final Map<String, dynamic> data) => AValuePropertyForAllAppModel.fromMap(data);
}

// class AValuePropertyForAllAppModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<AValuePropertyForAllAppModel> {
//   AValuePropertyForAllAppModelServiceFutureListByIdParent() : super(AValuePropertyForAllAppModel.staticNameCollection());
//   AValuePropertyForAllAppModel build(final Map<String, dynamic> data) => AValuePropertyForAllAppModel.fromMap(data);
// }

class AValuePropertyForAllAppModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<AValuePropertyForAllAppModel> {
  AValuePropertyForAllAppModelServiceFutureListDynSerch() : super(AValuePropertyForAllAppModel.staticNameCollection());
  AValuePropertyForAllAppModel build(final Map<String, dynamic> data) => AValuePropertyForAllAppModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class AValuePropertyForAllAppModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<AValuePropertyForAllAppModel> {
  AValuePropertyForAllAppModelServiceFutureListDynNextPrev() : super(AValuePropertyForAllAppModel.staticNameCollection());
  AValuePropertyForAllAppModel build(final Map<String, dynamic> data) => AValuePropertyForAllAppModel.fromMap(data);
}



//abstrac
//TestDModelServiceStreamerList
//TestDModelServiceStreamerOnceByHisID
//TestDModelServiceFutureList
//TestDModelServiceFutureListByHisID
//TestDModelServiceStreamerListByIdParent
//TestDModelServiceFutureListByIdParent




class TestDModelServiceFutureList extends BaseServiceFutureList<TestDModel> {
  TestDModelServiceFutureList() : super(TestDModel.staticNameCollection());
  TestDModel build(final Map<String, dynamic> data) => TestDModel.fromMap(data);
}

class TestDModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<TestDModel> {
  TestDModelServiceFutureOnceByHisID() : super(TestDModel.staticNameCollection());
  TestDModel build(final Map<String, dynamic> data) => TestDModel.fromMap(data);
}

// class TestDModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<TestDModel> {
//   TestDModelServiceFutureListByIdParent() : super(TestDModel.staticNameCollection());
//   TestDModel build(final Map<String, dynamic> data) => TestDModel.fromMap(data);
// }



class TestDModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<TestDModel> {
  TestDModelServiceFutureListDynSerch() : super(TestDModel.staticNameCollection());
  TestDModel build(final Map<String, dynamic> data) => TestDModel.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class TestDModelServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<TestDModel> {
  TestDModelServiceFutureListDynNextPrev() : super(TestDModel.staticNameCollection());
  TestDModel build(final Map<String, dynamic> data) => TestDModel.fromMap(data);
}

//abstrac
//HisStoreItemsModelServiceStreamerList
//HisStoreItemsModelServiceStreamerOnceByHisID
//HisStoreItemsModelServiceFutureList
//HisStoreItemsModelServiceFutureListByHisID
//HisStoreItemsModelServiceStreamerListByIdParent
//HisStoreItemsModelServiceFutureListByIdParent

class UserAppServiceListFuture extends BaseServiceFutureList<UserApp> {
  UserAppServiceListFuture() : super(UserApp.staticNameCollection());

  UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
}












class OrganizationModelServiceFutureList extends BaseServiceFutureList<OrganizationModel> {
  OrganizationModelServiceFutureList() : super(OrganizationModel.staticNameCollection());
  OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
}

class OrganizationModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<OrganizationModel> {
  OrganizationModelServiceFutureOnceByHisID() : super(OrganizationModel.staticNameCollection());
  OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
}

// class OrganizationModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<OrganizationModel> {
//   OrganizationModelServiceStreamerListByIdParent() : super(OrganizationModel.staticNameCollection());
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }

class OrganizationModelServiceFutureListByIdParent extends BaseServiceFutureList<OrganizationModel> {
  OrganizationModelServiceFutureListByIdParent() : super(OrganizationModel.staticNameCollection());
  OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
}


























/*
Stream<UserApp> companies = BaseServiceByID().find();
Stream<List<Company>> companies = CompanyService().find(String token,BuildContext context,);
Stream<List<Employee>> employees = EmployeeService().find(String token,BuildContext context,);
https://stackoverflow.com/questions/60311976/flutter-return-parsing-dynamic-object-from-service
 */
// class UserAppByIDService extends BaseServiceStreamerOnceByHisID<UserApp> {
//   UserAppByIDService() : super('usersapp');
//
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }

// class UserAppListService extends BaseServiceStreamerList<UserApp> {
//   UserAppListService() : super(OrganizationModel.staticNameCollection());
//
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }


// class OrganizationModelIDService extends BaseServiceStreamerOnceByHisID<OrganizationModel> {
//   OrganizationModelIDService() : super(OrganizationModel.staticNameCollection());
//
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }

class OrganizationModelServiceObjectList extends BaseServiceFutureList<OrganizationModel> {
  OrganizationModelServiceObjectList() : super(OrganizationModel.staticNameCollection());

  OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
}


// //User Abstarc
// class UserAppServiceList extends BaseServiceStreamerList<UserApp> {
//   UserAppServiceList() : super(UserApp.staticNameCollection());
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }

class UserAppServiceObjectList extends BaseServiceFutureList<UserApp> {
  UserAppServiceObjectList() : super(UserApp.staticNameCollection());

  UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
}
// class UserAppServiceObjectListForGCES extends BaseServiceFutureListUserGCES<UserApp> {
//   UserAppServiceObjectListForGCES() : super(UserApp.staticNameCollection());
//
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }
// class UserAppOnceIDService extends BaseServiceStreamerOnceByHisID<UserApp> {
//   UserAppOnceIDService() : super(UserApp.staticNameCollection());
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }

//Media Info Model Abstrac
// class MediaInfoModelServiceList extends BaseServiceStreamerList<MediaInfoModel> {
//   MediaInfoModelServiceList() : super(MediaInfoModel.staticNameCollection());
//   MediaInfoModel build(final Map<String, dynamic> data) => MediaInfoModel.fromMap(data);
// }
// class MediaInfoModelOnceIDService extends BaseServiceStreamerOnceByHisID<MediaInfoModel> {
//   MediaInfoModelOnceIDService() : super(MediaInfoModel.staticNameCollection());
//   MediaInfoModel build(final Map<String, dynamic> data) => MediaInfoModel.fromMap(data);
// }







/*





class Section2ServiceListCMBIDService extends BaseServiceStreamerListByIdParent<Section2> {
  Section2ServiceListCMBIDService() : super(Section2.staticNameCollection());
  Section2 build(final Map<String, dynamic> data) => Section2.fromMap(data);
}


class GenerateModListFuture extends BaseServiceFutureList<GenerateMod> {
  GenerateModListFuture() : super(GenerateMod.staticNameCollection());

  GenerateMod build(final Map<String, dynamic> data) => GenerateMod.fromMap(data);
}

 */

// //MainTableModel
// class MainTableModelServiceListStreem extends BaseServiceStreamerList<MainTableModel> {
//   MainTableModelServiceListStreem() : super(MainTableModel.staticNameCollection());
//   MainTableModel build(final Map<String, dynamic> data) => MainTableModel.fromMap(data);
// }
class MainTableModelServiceListFuture extends BaseServiceFutureList<MainTableModel> {
  MainTableModelServiceListFuture() : super(MainTableModel.staticNameCollection());

  MainTableModel build(final Map<String, dynamic> data) => MainTableModel.fromMap(data);
}
class MainTableModelServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<MainTableModel> {
  MainTableModelServiceFutureListDynSerch() : super(MainTableModel.staticNameCollection());
  MainTableModel build(final Map<String, dynamic> data) => MainTableModel.fromMap(data);
}
//GenerateMod
class GenerateModListFuture extends BaseServiceFutureList<GenerateMod> {
  GenerateModListFuture() : super(GenerateMod.staticNameCollection());

  GenerateMod build(final Map<String, dynamic> data) => GenerateMod.fromMap(data);
}
//GenerateModServiceFutureListDynSerch
class GenerateModServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<GenerateMod> {
  GenerateModServiceFutureListDynSerch() : super(GenerateMod.staticNameCollection());
  GenerateMod build(final Map<String, dynamic> data) => GenerateMod.fromMap(data);
}
 

abstract class BaseServiceFutureList<T> {
  final String collection;
  late String collectionRef;
  BaseServiceFutureList(this.collection) {
    collectionRef = collection;
  }

  T build(final Map<String, dynamic> data);

 Future<List<T>?> find(
     String token,
     int page,
     int limit,
     String sort,
     Map<String,dynamic>? filter
     ) async {

 
     http.Response res =
     await http.post(
         Uri.parse(getAnydocsDynNextPrev),//getDocs
         headers: {
       'Content-Type': 'application/json; charset=UTF-8',
       'x-auth-token':  token,
                 },
                                                                                           //{'Index':{ '\$gt': 1 }}
       body: jsonEncode({'collection':collectionRef,'page':page,'limit':limit,'sort':sort,'filter':filter}),
     );
         if(res.statusCode==200){
           // //print(resBody['resDocs']);
           List<T> lt=[];
           final resBody =  jsonDecode(res.body);
           // //print(resBody['resDocs']);
           final lju = resBody['resDocs'];

           // var tmpdox;
           try{
             lju.forEach((doc) {
               // //print(doc);
               // tmpdox =doc;
               lt.add(build(doc)) ;
             });
           }catch(exp){
             //print(exp);
           }

           return lt;
         }else{
           //print('else');
           // //print(jsonDecode(res.body));
           return null;
         }
         
    
      

  }
} 
abstract class BaseServiceFutureOnceByHisID<T> {
 
  final String collection;
  late String collectionRef;
  BaseServiceFutureOnceByHisID(this.collection) {
    collectionRef = collection;
  }

  T build(final Map<String, dynamic> data);

  Future<T?> find(String token,
      // BuildContext context,
      String id) async {
    //print('BaseServiceFutureOnceByHisID');
    //print(collectionRef);
    //print(id);

    http.Response res =
    await http.post(
      Uri.parse(getDoc),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: jsonEncode({'collection': collectionRef, 'id': id}),
    );


    if (res.statusCode==200) {


      T t = build(jsonDecode(res.body)['objDoc']);

      return t ;
    } else {
      return null;
    }

     /*
       if(res.statusCode==200){
           //print(collectionRef);
           List<T> lt=[];
           final lju =  jsonDecode(res.body);

           lju.forEach((doc) {
             //print(doc);
             lt.add(build(doc)) ;
           });
           return lt;
         }else{
           //print('else');
           //print(jsonDecode(res.body));
           return null;
         }
      */
  }
}


abstract class BaseServiceFutureListDynSerch<T> {
  final String collection;
  late String collectionRef;
  BaseServiceFutureListDynSerch(this.collection) {
    collectionRef = collection;
  }

  T build(final Map<String, dynamic> data);

  Future<Map<String,dynamic>> find(String sort,int page ,int limite,String searchText,List<SearchDynModel>? searchExpr,String token) async {

    //print('ok3');
    http.Response res =
    await http.post(
      Uri.parse(getAnydocsDynInit),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token':  token,
      },
      //{'Index':{ '\$gt': 1 }}
      body: jsonEncode(
          {"collection":collectionRef,"page":page*limite,"limit":limite,"sort":sort,"searchText":searchText,"searchExpr":searchExpr}
      ),
    );
    //print('ok4 ${collectionRef}');
    //print(res.statusCode);
    if(res.statusCode==200){
      //print('ok5');
      int countDocs=0;
      final resObj = jsonDecode(res.body);
      //print('try66 ${collectionRef}');
      // //print(resObj["resCountDocs"]);
      countDocs = int.parse(resObj["resCountDocs"]??"0")  ;

      List<T> lt=[];
      //print('try77 ${collectionRef}');
      //print(resObj["resDocs"]);
      final lju =  resObj["resDocs"];

      // //print('lju length = ${lju.length}');
      lju.forEach((doc) {
        // if(collectionRef=='StoresModel') {
        //   //print(doc);
        // }
        //print('try88');
        //print(doc);
        lt.add(build(doc)) ;
        //print('try99');
      });
      return {"countDocs":countDocs,"lu":lt};
      // return lt;
    }else{
      //print('else');
      // //print(jsonDecode(res.body));
      return {"countDocs":0,"lu":[]};
      // return null;
    }




  }
}

//getAnydocsDynNextPrev
abstract class BaseServiceFutureListDynNextPrev<T> {
  final String collection;
  late String collectionRef;
  BaseServiceFutureListDynNextPrev(this.collection) {
    collectionRef = collection;
  }

  T build(final Map<String, dynamic> data);

  Future<Map<String,dynamic>> find( String sort,int offset ,int limite,String searchText,List<SearchDynModel>? searchExpr,String token,[  List<SearchDynModel>? listElementForSearch=const [],String AndORSearchDyn='And']) async {

    //print('ok3');
    http.Response res =
    await http.post(
      Uri.parse(getAnydocsDynNextPrev),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token':  token,
      },
      //{'Index':{ '\$gt': 1 }}
      body: jsonEncode(
          {"collection":collectionRef,"page":offset*limite,"limit":offset>0?20:limite,"sort":sort,"searchText":searchText,"searchExpr":searchExpr,'listElementForSearch':listElementForSearch,'AndORSearchDyn':AndORSearchDyn}
      ),
    );
    //print('ok4');
    if(res.statusCode==200){
      //print('ok5');
      int countDocs=0;
      final resObj = jsonDecode(res.body);
      // print(resObj);

      countDocs =  resObj["resCountDocs"] ;

      List<T> lt=[];
      final lju =  resObj["resDocs"];
      print(lju.length);
      lju.forEach((doc) {

        lt.add(build(doc)) ;
      });
      return {"countDocs":countDocs,"lu":lt};
      // return lt;
    }else{
      // //print('else');
      // //print(jsonDecode(res.body));
      return {"countDocs":0,"lu":[]};
      // return null;
    }




  }

}


//getAnydocsDynNextPrev
abstract class BaseServiceFutureCountDynNextPrev<T> {
  final String collection;
  late String collectionRef;
  BaseServiceFutureCountDynNextPrev(this.collection) {
    collectionRef = collection;
  }

  T build(final Map<String, dynamic> data);

  Future<int> find( String sort,int offset ,int limite,String searchText,List<SearchDynModel>? searchExpr,String token,[  List<SearchDynModel>? listElementForSearch=const [],String AndORSearchDyn='And']) async {

    //print('ok3');
    http.Response res =
    await http.post(
      Uri.parse(getCountDyinAnyCol),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token':  token,
      },
      //{'Index':{ '\$gt': 1 }}
      body: jsonEncode(
          {"collection":collectionRef,"page":offset*limite,"limit":limite,"sort":sort,"searchText":searchText,"searchExpr":searchExpr,'listElementForSearch':listElementForSearch,'AndORSearchDyn':AndORSearchDyn}
      ),
    );
    //print('ok4');
    if(res.statusCode==200){
      //print('ok5');
      int countDocs=0;
      final resObj = jsonDecode(res.body);
      countDocs = int.parse(resObj["resCountDocs"])  ;


      return countDocs;
      // return lt;
    }else{
      // //print('else');
      // //print(jsonDecode(res.body));
      return 0;
      // return null;
    }




  }
}





