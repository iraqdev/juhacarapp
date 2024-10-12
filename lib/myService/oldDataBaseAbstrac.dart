//
// import 'package:bolmar23/model/MediaModel.dart';
// import 'package:bolmar23/model/bollmar/BranchModel.dart';
// import 'package:bolmar23/model/bollmar/CodingItemsModel.dart';
// import 'package:bolmar23/model/bollmar/CodingMeasruingUnitModel.dart';
// import 'package:bolmar23/model/bollmar/CodingStatusModel.dart';
// import 'package:bolmar23/model/bollmar/InstitutionsModel.dart';
// import 'package:bolmar23/model/bollmar/MinistryModel.dart';
// import 'package:bolmar23/model/bollmar/StoreItemsModel.dart';
// import 'package:bolmar23/model/generateMOd/MainTableModel.dart';
// import 'package:bolmar23/model/generateMOd/generateMOd.dart';
// import 'package:bolmar23/model/OrganizationModel.dart';
// import 'package:bolmar23/model/userapp.dart';
// import 'package:bolmar23/provider/ManageUsersApp_Provider.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:provider/provider.dart';
//
//
//
//   import 'package:bolmar23/model/bollmar/MainStockItems.dart';
//
//
//
//  import 'package:bolmar23/model/bollmar/HisStoreItemsModel.dart';
//
//
// //abstrac
// //HisStoreItemsModelServiceStreamerList
// //HisStoreItemsModelServiceStreamerOnceByHisID
// //HisStoreItemsModelServiceFutureList
// //HisStoreItemsModelServiceFutureListByHisID
// //HisStoreItemsModelServiceStreamerListByIdParent
// //HisStoreItemsModelServiceFutureListByIdParent
//
//
// class HisStoreItemsModelServiceStreamerList extends BaseServiceStreamerList<HisStoreItemsModel> {
//   HisStoreItemsModelServiceStreamerList() : super(HisStoreItemsModel.staticNameCollection());
//   HisStoreItemsModel build(final Map<String, dynamic> data) => HisStoreItemsModel.fromMap(data);
// }
// class HisStoreItemsModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<HisStoreItemsModel> {
//   HisStoreItemsModelServiceStreamerOnceByHisID() : super(HisStoreItemsModel.staticNameCollection());
//   HisStoreItemsModel build(final Map<String, dynamic> data) => HisStoreItemsModel.fromMap(data);
// }
//
// class HisStoreItemsModelServiceFutureList extends BaseServiceFutureList<HisStoreItemsModel> {
//   HisStoreItemsModelServiceFutureList() : super(HisStoreItemsModel.staticNameCollection());
//   HisStoreItemsModel build(final Map<String, dynamic> data) => HisStoreItemsModel.fromMap(data);
// }
//
// class HisStoreItemsModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<HisStoreItemsModel> {
//   HisStoreItemsModelServiceFutureOnceByHisID() : super(HisStoreItemsModel.staticNameCollection());
//   HisStoreItemsModel build(final Map<String, dynamic> data) => HisStoreItemsModel.fromMap(data);
// }
//
// class HisStoreItemsModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<HisStoreItemsModel> {
//   HisStoreItemsModelServiceStreamerListByIdParent() : super(HisStoreItemsModel.staticNameCollection());
//   HisStoreItemsModel build(final Map<String, dynamic> data) => HisStoreItemsModel.fromMap(data);
// }
//
// class HisStoreItemsModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<HisStoreItemsModel> {
//   HisStoreItemsModelServiceFutureListByIdParent() : super(HisStoreItemsModel.staticNameCollection());
//   HisStoreItemsModel build(final Map<String, dynamic> data) => HisStoreItemsModel.fromMap(data);
// }
//
//
//
// //abstrac
// //MainStockItemsServiceStreamerList
// //MainStockItemsServiceStreamerOnceByHisID
// //MainStockItemsServiceFutureList
// //MainStockItemsServiceFutureListByHisID
// //MainStockItemsServiceStreamerListByIdParent
// //MainStockItemsServiceFutureListByIdParent
//
//
// class MainStockItemsServiceStreamerList extends BaseServiceStreamerList<MainStockItems> {
//   MainStockItemsServiceStreamerList() : super(MainStockItems.staticNameCollection());
//   MainStockItems build(final Map<String, dynamic> data) => MainStockItems.fromMap(data);
// }
// class MainStockItemsServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<MainStockItems> {
//   MainStockItemsServiceStreamerOnceByHisID() : super(MainStockItems.staticNameCollection());
//   MainStockItems build(final Map<String, dynamic> data) => MainStockItems.fromMap(data);
// }
//
// class MainStockItemsServiceFutureList extends BaseServiceFutureList<MainStockItems> {
//   MainStockItemsServiceFutureList() : super(MainStockItems.staticNameCollection());
//   MainStockItems build(final Map<String, dynamic> data) => MainStockItems.fromMap(data);
// }
//
// class MainStockItemsServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<MainStockItems> {
//   MainStockItemsServiceFutureOnceByHisID() : super(MainStockItems.staticNameCollection());
//   MainStockItems build(final Map<String, dynamic> data) => MainStockItems.fromMap(data);
// }
//
// class MainStockItemsServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<MainStockItems> {
//   MainStockItemsServiceStreamerListByIdParent() : super(MainStockItems.staticNameCollection());
//   MainStockItems build(final Map<String, dynamic> data) => MainStockItems.fromMap(data);
// }
//
// class MainStockItemsServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<MainStockItems> {
//   MainStockItemsServiceFutureListByIdParent() : super(MainStockItems.staticNameCollection());
//   MainStockItems build(final Map<String, dynamic> data) => MainStockItems.fromMap(data);
// }
//
//
// //  import 'package:bolmar23/model/bollmar/StoreItemsModel.dart';
//
//
// //abstrac
// //StoreItemsModelServiceStreamerList
// //StoreItemsModelServiceStreamerOnceByHisID
// //StoreItemsModelServiceFutureList
// //StoreItemsModelServiceFutureListByHisID
// //StoreItemsModelServiceStreamerListByIdParent
// //StoreItemsModelServiceFutureListByIdParent
//
//
// class StoreItemsModelServiceStreamerList extends BaseServiceStreamerList<StoreItemsModel> {
//   StoreItemsModelServiceStreamerList() : super(StoreItemsModel.staticNameCollection());
//   StoreItemsModel build(final Map<String, dynamic> data) => StoreItemsModel.fromMap(data);
// }
// class StoreItemsModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<StoreItemsModel> {
//   StoreItemsModelServiceStreamerOnceByHisID() : super(StoreItemsModel.staticNameCollection());
//   StoreItemsModel build(final Map<String, dynamic> data) => StoreItemsModel.fromMap(data);
// }
//
// class StoreItemsModelServiceFutureList extends BaseServiceFutureList<StoreItemsModel> {
//   StoreItemsModelServiceFutureList() : super(StoreItemsModel.staticNameCollection());
//   StoreItemsModel build(final Map<String, dynamic> data) => StoreItemsModel.fromMap(data);
// }
//
// class StoreItemsModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<StoreItemsModel> {
//   StoreItemsModelServiceFutureOnceByHisID() : super(StoreItemsModel.staticNameCollection());
//   StoreItemsModel build(final Map<String, dynamic> data) => StoreItemsModel.fromMap(data);
// }
//
// class StoreItemsModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<StoreItemsModel> {
//   StoreItemsModelServiceStreamerListByIdParent() : super(StoreItemsModel.staticNameCollection());
//   StoreItemsModel build(final Map<String, dynamic> data) => StoreItemsModel.fromMap(data);
// }
//
// class StoreItemsModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<StoreItemsModel> {
//   StoreItemsModelServiceFutureListByIdParent() : super(StoreItemsModel.staticNameCollection());
//   StoreItemsModel build(final Map<String, dynamic> data) => StoreItemsModel.fromMap(data);
// }
//
//
//
// //  import 'package:bolmar23/model/bollmar/BranchModel.dart';
//
//
// //abstrac
// //BranchModelServiceStreamerList
// //BranchModelServiceStreamerOnceByHisID
// //BranchModelServiceFutureList
// //BranchModelServiceFutureListByHisID
// //BranchModelServiceStreamerListByIdParent
// //BranchModelServiceFutureListByIdParent
//
//
// class BranchModelServiceStreamerList extends BaseServiceStreamerList<BranchModel> {
//   BranchModelServiceStreamerList() : super(BranchModel.staticNameCollection());
//   BranchModel build(final Map<String, dynamic> data) => BranchModel.fromMap(data);
// }
// class BranchModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<BranchModel> {
//   BranchModelServiceStreamerOnceByHisID() : super(BranchModel.staticNameCollection());
//   BranchModel build(final Map<String, dynamic> data) => BranchModel.fromMap(data);
// }
//
// class BranchModelServiceFutureList extends BaseServiceFutureList<BranchModel> {
//   BranchModelServiceFutureList() : super(BranchModel.staticNameCollection());
//   BranchModel build(final Map<String, dynamic> data) => BranchModel.fromMap(data);
// }
//
// class BranchModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<BranchModel> {
//   BranchModelServiceFutureOnceByHisID() : super(BranchModel.staticNameCollection());
//   BranchModel build(final Map<String, dynamic> data) => BranchModel.fromMap(data);
// }
//
// class BranchModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<BranchModel> {
//   BranchModelServiceStreamerListByIdParent() : super(BranchModel.staticNameCollection());
//   BranchModel build(final Map<String, dynamic> data) => BranchModel.fromMap(data);
// }
//
// class BranchModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<BranchModel> {
//   BranchModelServiceFutureListByIdParent() : super(BranchModel.staticNameCollection());
//   BranchModel build(final Map<String, dynamic> data) => BranchModel.fromMap(data);
// }
//
// //abstrac
// //CodingItemsModelServiceStreamerList
// //CodingItemsModelServiceStreamerOnceByHisID
// //CodingItemsModelServiceFutureList
// //CodingItemsModelServiceFutureListByHisID
// //CodingItemsModelServiceStreamerListByIdParent
// //CodingItemsModelServiceFutureListByIdParent
//
//
// class CodingItemsModelServiceStreamerList extends BaseServiceStreamerList<CodingItemsModel> {
//   CodingItemsModelServiceStreamerList() : super(CodingItemsModel.staticNameCollection());
//   CodingItemsModel build(final Map<String, dynamic> data) => CodingItemsModel.fromMap(data);
// }
// class CodingItemsModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<CodingItemsModel> {
//   CodingItemsModelServiceStreamerOnceByHisID() : super(CodingItemsModel.staticNameCollection());
//   CodingItemsModel build(final Map<String, dynamic> data) => CodingItemsModel.fromMap(data);
// }
//
// class CodingItemsModelServiceFutureList extends BaseServiceFutureList<CodingItemsModel> {
//   CodingItemsModelServiceFutureList() : super(CodingItemsModel.staticNameCollection());
//   CodingItemsModel build(final Map<String, dynamic> data) => CodingItemsModel.fromMap(data);
// }
//
// class CodingItemsModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<CodingItemsModel> {
//   CodingItemsModelServiceFutureOnceByHisID() : super(CodingItemsModel.staticNameCollection());
//   CodingItemsModel build(final Map<String, dynamic> data) => CodingItemsModel.fromMap(data);
// }
//
// class CodingItemsModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<CodingItemsModel> {
//   CodingItemsModelServiceStreamerListByIdParent() : super(CodingItemsModel.staticNameCollection());
//   CodingItemsModel build(final Map<String, dynamic> data) => CodingItemsModel.fromMap(data);
// }
//
// class CodingItemsModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<CodingItemsModel> {
//   CodingItemsModelServiceFutureListByIdParent() : super(CodingItemsModel.staticNameCollection());
//   CodingItemsModel build(final Map<String, dynamic> data) => CodingItemsModel.fromMap(data);
// }
//
//
//
//
//
// //abstrac
// //CodingMeasruingUnitModelServiceStreamerList
// //CodingMeasruingUnitModelServiceStreamerOnceByHisID
// //CodingMeasruingUnitModelServiceFutureList
// //CodingMeasruingUnitModelServiceFutureListByHisID
// //CodingMeasruingUnitModelServiceStreamerListByIdParent
// //CodingMeasruingUnitModelServiceFutureListByIdParent
//
//
// class CodingMeasruingUnitModelServiceStreamerList extends BaseServiceStreamerList<CodingMeasruingUnitModel> {
//   CodingMeasruingUnitModelServiceStreamerList() : super(CodingMeasruingUnitModel.staticNameCollection());
//   CodingMeasruingUnitModel build(final Map<String, dynamic> data) => CodingMeasruingUnitModel.fromMap(data);
// }
// class CodingMeasruingUnitModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<CodingMeasruingUnitModel> {
//   CodingMeasruingUnitModelServiceStreamerOnceByHisID() : super(CodingMeasruingUnitModel.staticNameCollection());
//   CodingMeasruingUnitModel build(final Map<String, dynamic> data) => CodingMeasruingUnitModel.fromMap(data);
// }
//
// class CodingMeasruingUnitModelServiceFutureList extends BaseServiceFutureList<CodingMeasruingUnitModel> {
//   CodingMeasruingUnitModelServiceFutureList() : super(CodingMeasruingUnitModel.staticNameCollection());
//   CodingMeasruingUnitModel build(final Map<String, dynamic> data) => CodingMeasruingUnitModel.fromMap(data);
// }
//
// class CodingMeasruingUnitModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<CodingMeasruingUnitModel> {
//   CodingMeasruingUnitModelServiceFutureOnceByHisID() : super(CodingMeasruingUnitModel.staticNameCollection());
//   CodingMeasruingUnitModel build(final Map<String, dynamic> data) => CodingMeasruingUnitModel.fromMap(data);
// }
//
// class CodingMeasruingUnitModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<CodingMeasruingUnitModel> {
//   CodingMeasruingUnitModelServiceStreamerListByIdParent() : super(CodingMeasruingUnitModel.staticNameCollection());
//   CodingMeasruingUnitModel build(final Map<String, dynamic> data) => CodingMeasruingUnitModel.fromMap(data);
// }
//
// class CodingMeasruingUnitModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<CodingMeasruingUnitModel> {
//   CodingMeasruingUnitModelServiceFutureListByIdParent() : super(CodingMeasruingUnitModel.staticNameCollection());
//   CodingMeasruingUnitModel build(final Map<String, dynamic> data) => CodingMeasruingUnitModel.fromMap(data);
// }
//
//
//
// //  import 'package:bolmar23/model/bollmar/CodingStatusModel.dart';
//
//
// //abstrac
// //CodingStatusModelServiceStreamerList
// //CodingStatusModelServiceStreamerOnceByHisID
// //CodingStatusModelServiceFutureList
// //CodingStatusModelServiceFutureListByHisID
// //CodingStatusModelServiceStreamerListByIdParent
// //CodingStatusModelServiceFutureListByIdParent
//
//
// class CodingStatusModelServiceStreamerList extends BaseServiceStreamerList<CodingStatusModel> {
//   CodingStatusModelServiceStreamerList() : super(CodingStatusModel.staticNameCollection());
//   CodingStatusModel build(final Map<String, dynamic> data) => CodingStatusModel.fromMap(data);
// }
// class CodingStatusModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<CodingStatusModel> {
//   CodingStatusModelServiceStreamerOnceByHisID() : super(CodingStatusModel.staticNameCollection());
//   CodingStatusModel build(final Map<String, dynamic> data) => CodingStatusModel.fromMap(data);
// }
//
// class CodingStatusModelServiceFutureList extends BaseServiceFutureList<CodingStatusModel> {
//   CodingStatusModelServiceFutureList() : super(CodingStatusModel.staticNameCollection());
//   CodingStatusModel build(final Map<String, dynamic> data) => CodingStatusModel.fromMap(data);
// }
//
// class CodingStatusModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<CodingStatusModel> {
//   CodingStatusModelServiceFutureOnceByHisID() : super(CodingStatusModel.staticNameCollection());
//   CodingStatusModel build(final Map<String, dynamic> data) => CodingStatusModel.fromMap(data);
// }
//
// class CodingStatusModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<CodingStatusModel> {
//   CodingStatusModelServiceStreamerListByIdParent() : super(CodingStatusModel.staticNameCollection());
//   CodingStatusModel build(final Map<String, dynamic> data) => CodingStatusModel.fromMap(data);
// }
//
// class CodingStatusModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<CodingStatusModel> {
//   CodingStatusModelServiceFutureListByIdParent() : super(CodingStatusModel.staticNameCollection());
//   CodingStatusModel build(final Map<String, dynamic> data) => CodingStatusModel.fromMap(data);
// }
//
//
//
// //abstrac
// //MinistryModelServiceStreamerList
// //MinistryModelServiceStreamerOnceByHisID
// //MinistryModelServiceFutureList
// //MinistryModelServiceFutureListByHisID
// //MinistryModelServiceStreamerListByIdParent
// //MinistryModelServiceFutureListByIdParent
//
//
// class MinistryModelServiceStreamerList extends BaseServiceStreamerList<MinistryModel> {
//   MinistryModelServiceStreamerList() : super(MinistryModel.staticNameCollection());
//   MinistryModel build(final Map<String, dynamic> data) => MinistryModel.fromMap(data);
// }
// class MinistryModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<MinistryModel> {
//   MinistryModelServiceStreamerOnceByHisID() : super(MinistryModel.staticNameCollection());
//   MinistryModel build(final Map<String, dynamic> data) => MinistryModel.fromMap(data);
// }
//
// class MinistryModelServiceFutureList extends BaseServiceFutureList<MinistryModel> {
//   MinistryModelServiceFutureList() : super(MinistryModel.staticNameCollection());
//   MinistryModel build(final Map<String, dynamic> data) => MinistryModel.fromMap(data);
// }
//
// class MinistryModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<MinistryModel> {
//   MinistryModelServiceFutureOnceByHisID() : super(MinistryModel.staticNameCollection());
//   MinistryModel build(final Map<String, dynamic> data) => MinistryModel.fromMap(data);
// }
//
// class MinistryModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<MinistryModel> {
//   MinistryModelServiceStreamerListByIdParent() : super(MinistryModel.staticNameCollection());
//   MinistryModel build(final Map<String, dynamic> data) => MinistryModel.fromMap(data);
// }
//
// class MinistryModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<MinistryModel> {
//   MinistryModelServiceFutureListByIdParent() : super(MinistryModel.staticNameCollection());
//   MinistryModel build(final Map<String, dynamic> data) => MinistryModel.fromMap(data);
// }
//
//
// //  import 'package:bolmar23/model/bollmar/InstitutionsModel.dart';
//
//
// //abstrac
// //InstitutionsModelServiceStreamerList
// //InstitutionsModelServiceStreamerOnceByHisID
// //InstitutionsModelServiceFutureList
// //InstitutionsModelServiceFutureListByHisID
// //InstitutionsModelServiceStreamerListByIdParent
// //InstitutionsModelServiceFutureListByIdParent
//
//
// class InstitutionsModelServiceStreamerList extends BaseServiceStreamerList<InstitutionsModel> {
//   InstitutionsModelServiceStreamerList() : super(InstitutionsModel.staticNameCollection());
//   InstitutionsModel build(final Map<String, dynamic> data) => InstitutionsModel.fromMap(data);
// }
// class InstitutionsModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<InstitutionsModel> {
//   InstitutionsModelServiceStreamerOnceByHisID() : super(InstitutionsModel.staticNameCollection());
//   InstitutionsModel build(final Map<String, dynamic> data) => InstitutionsModel.fromMap(data);
// }
//
// class InstitutionsModelServiceFutureList extends BaseServiceFutureList<InstitutionsModel> {
//   InstitutionsModelServiceFutureList() : super(InstitutionsModel.staticNameCollection());
//   InstitutionsModel build(final Map<String, dynamic> data) => InstitutionsModel.fromMap(data);
// }
//
// class InstitutionsModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<InstitutionsModel> {
//   InstitutionsModelServiceFutureOnceByHisID() : super(InstitutionsModel.staticNameCollection());
//   InstitutionsModel build(final Map<String, dynamic> data) => InstitutionsModel.fromMap(data);
// }
//
// class InstitutionsModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<InstitutionsModel> {
//   InstitutionsModelServiceStreamerListByIdParent() : super(InstitutionsModel.staticNameCollection());
//   InstitutionsModel build(final Map<String, dynamic> data) => InstitutionsModel.fromMap(data);
// }
//
// class InstitutionsModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<InstitutionsModel> {
//   InstitutionsModelServiceFutureListByIdParent() : super(InstitutionsModel.staticNameCollection());
//   InstitutionsModel build(final Map<String, dynamic> data) => InstitutionsModel.fromMap(data);
// }
//
// //  import 'package:bolmar23/model/EIMSModel/TrainingLibraryModel.dart';
//
// //abstrac
// //OrganizationModelServiceStreamerList
// //OrganizationModelServiceStreamerOnceByHisID
// //OrganizationModelServiceFutureList
// //OrganizationModelServiceFutureListByHisID
// //OrganizationModelServiceStreamerListByIdParent
// //OrganizationModelServiceFutureListByIdParent
//
//
// class OrganizationModelServiceStreamerList extends BaseServiceStreamerList<OrganizationModel> {
//   OrganizationModelServiceStreamerList() : super(OrganizationModel.staticNameCollection());
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
// class OrganizationModelServiceStreamerOnceByHisID extends BaseServiceStreamerOnceByHisID<OrganizationModel> {
//   OrganizationModelServiceStreamerOnceByHisID() : super(OrganizationModel.staticNameCollection());
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
//
// class OrganizationModelServiceFutureList extends BaseServiceFutureList<OrganizationModel> {
//   OrganizationModelServiceFutureList() : super(OrganizationModel.staticNameCollection());
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
//
// class OrganizationModelServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<OrganizationModel> {
//   OrganizationModelServiceFutureOnceByHisID() : super(OrganizationModel.staticNameCollection());
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
//
// class OrganizationModelServiceStreamerListByIdParent extends BaseServiceStreamerListByIdParent<OrganizationModel> {
//   OrganizationModelServiceStreamerListByIdParent() : super(OrganizationModel.staticNameCollection());
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
//
// class OrganizationModelServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<OrganizationModel> {
//   OrganizationModelServiceFutureListByIdParent() : super(OrganizationModel.staticNameCollection());
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// /*
// Stream<UserApp> companies = BaseServiceByID().find();
// Stream<List<Company>> companies = CompanyService().find();
// Stream<List<Employee>> employees = EmployeeService().find();
// https://stackoverflow.com/questions/60311976/flutter-return-parsing-dynamic-object-from-service
//  */
// class UserAppByIDService extends BaseServiceStreamerOnceByHisID<UserApp> {
//   UserAppByIDService() : super('usersapp');
//
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }
//
// class UserAppListService extends BaseServiceStreamerList<UserApp> {
//   UserAppListService() : super(OrganizationModel.staticNameCollection());
//
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }
//
//
// class OrganizationModelIDService extends BaseServiceStreamerOnceByHisID<OrganizationModel> {
//   OrganizationModelIDService() : super(OrganizationModel.staticNameCollection());
//
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
//
// class OrganizationModelServiceObjectList extends BaseServiceFutureList<OrganizationModel> {
//   OrganizationModelServiceObjectList() : super(OrganizationModel.staticNameCollection());
//
//   OrganizationModel build(final Map<String, dynamic> data) => OrganizationModel.fromMap(data);
// }
//
//
// //User Abstarc
// class UserAppServiceList extends BaseServiceStreamerList<UserApp> {
//   UserAppServiceList() : super(UserApp.staticNameCollection());
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }
//
// class UserAppServiceObjectList extends BaseServiceFutureList<UserApp> {
//   UserAppServiceObjectList() : super(UserApp.staticNameCollection());
//
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }
// class UserAppServiceObjectListForGCES extends BaseServiceFutureListUserGCES<UserApp> {
//   UserAppServiceObjectListForGCES() : super(UserApp.staticNameCollection());
//
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }
// class UserAppOnceIDService extends BaseServiceStreamerOnceByHisID<UserApp> {
//   UserAppOnceIDService() : super(UserApp.staticNameCollection());
//   UserApp build(final Map<String, dynamic> data) => UserApp.fromMap(data);
// }
//
// //Media Info Model Abstrac
// class MediaInfoModelServiceList extends BaseServiceStreamerList<MediaInfoModel> {
//   MediaInfoModelServiceList() : super(MediaInfoModel.staticNameCollection());
//   MediaInfoModel build(final Map<String, dynamic> data) => MediaInfoModel.fromMap(data);
// }
// class MediaInfoModelOnceIDService extends BaseServiceStreamerOnceByHisID<MediaInfoModel> {
//   MediaInfoModelOnceIDService() : super(MediaInfoModel.staticNameCollection());
//   MediaInfoModel build(final Map<String, dynamic> data) => MediaInfoModel.fromMap(data);
// }
//
//
//
//
//
//
//
// /*
//
//
//
//
//
// class Section2ServiceListCMBIDService extends BaseServiceStreamerListByIdParent<Section2> {
//   Section2ServiceListCMBIDService() : super(Section2.staticNameCollection());
//   Section2 build(final Map<String, dynamic> data) => Section2.fromMap(data);
// }
//
//
// class GenerateModListFuture extends BaseServiceFutureListByIdParent<GenerateMod> {
//   GenerateModListFuture() : super(GenerateMod.staticNameCollection());
//
//   GenerateMod build(final Map<String, dynamic> data) => GenerateMod.fromMap(data);
// }
//
//  */
//
// //MainTableModel
// class MainTableModelServiceListStreem extends BaseServiceStreamerList<MainTableModel> {
//   MainTableModelServiceListStreem() : super(MainTableModel.staticNameCollection());
//   MainTableModel build(final Map<String, dynamic> data) => MainTableModel.fromMap(data);
// }
// class MainTableModelServiceListFuture extends BaseServiceFutureList<MainTableModel> {
//   MainTableModelServiceListFuture() : super(MainTableModel.staticNameCollection());
//
//   MainTableModel build(final Map<String, dynamic> data) => MainTableModel.fromMap(data);
// }
//
// //GenerateMod
// class GenerateModListFuture extends BaseServiceFutureListByIdParent<GenerateMod> {
//   GenerateModListFuture() : super(GenerateMod.staticNameCollection());
//
//   GenerateMod build(final Map<String, dynamic> data) => GenerateMod.fromMap(data);
// }
//
//
// abstract class BaseServiceStreamerList<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceStreamerList(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//   Stream<List<T>> find() {
//     return collectionRef.snapshots().map((list) {
//       return list.docs.map((doc) {
//         print(doc);
//         final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//         data['id'] = doc.id;
//
//         return build(data);
//       }).toList();
//     });
//   }
// }
//
// abstract class BaseServiceStreamerOnceByHisID<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceStreamerOnceByHisID(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//   Stream<T> find(String id) {
//     return collectionRef.doc(id).snapshots().map((doc) {
//       final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//       data['id'] = doc.id;
//       return build(data);
//
//     });
//   }
// }
//
// abstract class BaseServiceFutureList<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceFutureList(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//  Future<List<T>> find() async {
//
//    QuerySnapshot<Object?> lt = await collectionRef.get();
//
//
//       return lt.docs.map((doc) {
//         // print(doc.id);
//         final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//         data['id'] = doc.id;
//
//         return build(data);
//       }).toList();
//
//   }
// }
//
//
//
// abstract class BaseServiceFutureOnceByHisID<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceFutureOnceByHisID(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//
//   Future<T> find(String id) async{
//     DocumentSnapshot<Object?> dt = await collectionRef.doc(id.toString()).get();
//     final Map<String, dynamic> data = dt.data() as Map<String,dynamic>;
//     data['id'] = dt.id;
//     return build(data);
//
//   }
// }
//
// abstract class BaseServiceStreamerListByIdParent<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceStreamerListByIdParent(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//
//   Stream<List<T>> find(String idParentName,String idParentValue) {
//     return collectionRef.where(idParentName,isEqualTo: idParentValue).snapshots().map((list) {
//       return list.docs.map((doc) {
//         final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//         data['id'] = doc.id;
//         return build(data);
//       }).toList();
//     });
//   }
// }
//
// abstract class BaseServiceFutureListByIdParent<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceFutureListByIdParent(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//   Future<List<T>> find(String idParentName,String idParentValue) async {
//
//     QuerySnapshot<Object?> lt = await collectionRef.where(idParentName,isEqualTo: idParentValue).get();
//
//
//     return lt.docs.map((doc) {
//       print(doc.id);
//       final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//       data['id'] = doc.id;
//
//       return build(data);
//     }).toList();
//
//   }
// }
// abstract class BaseServiceFutureListByIdParentNumber<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceFutureListByIdParentNumber(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//   Future<List<T>> find(String idParentName,int idParentValue) async {
//
//     QuerySnapshot<Object?> lt = await collectionRef.where(idParentName,isEqualTo: idParentValue).get();
//
//
//     return lt.docs.map((doc) {
//       print(doc.id);
//       final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//       data['id'] = doc.id;
//
//       return build(data);
//     }).toList();
//
//   }
// }
//
// abstract class BaseServiceFutureListUserGCES<T> {
//   final String collection;
//   late CollectionReference collectionRef;
//   BaseServiceFutureListUserGCES(this.collection) {
//     collectionRef = FirebaseFirestore.instance.collection(collection);
//   }
//
//   T build(final Map<String, dynamic> data);
//
//   Future<List<T>> find(DocumentSnapshot<Object?>? obj,context) async {
//     final providerAddEditBufferProvider =
//     Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);
//     if(obj ==null){
//       QuerySnapshot<Object?> lt = await collectionRef
//           .where('role',isEqualTo: 'StoreKeeper')
//       // .where('role',isEqualTo: 'FullAdmin')//developer
//       //  .where('role',isNotEqualTo: 'developer')
//       //  .orderBy('role')
//           .orderBy('created')
//           .limit(3)
//           .get();
//       if(lt !=null && lt.docs.length>0){
//         providerAddEditBufferProvider.setDSO(lt.docs.last);
//       }
//       return lt.docs.map((doc) {
//         print(doc.id);
//         final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//         data['id'] = doc.id;
//
//         return build(data);
//       }).toList();
//     }else{
//       QuerySnapshot<Object?> lt = await collectionRef
//           .where('role',isEqualTo: 'StoreKeeper')
//       // .where('role',isEqualTo: 'FullAdmin')//developer
//       //  .where('role',isNotEqualTo: 'developer')
//       //  .orderBy('role')
//           .orderBy('created')
//           .limit(3)
//           .startAfterDocument(obj)
//           .get();
//       if(lt !=null && lt.docs.length>0){
//         providerAddEditBufferProvider.setDSO(lt.docs.last);
//       }
//       return lt.docs.map((doc) {
//       print(doc.id);
//       final Map<String, dynamic> data = doc.data() as Map<String,dynamic>;
//       data['id'] = doc.id;
//
//       return build(data);
//       }).toList();
//     }
//
//
//
//
//
//
//   }
// }
//
//
//
//
//
//
