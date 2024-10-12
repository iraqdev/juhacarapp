// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:juhacar/model/ISOStandardAndRequirementsModel.dart';
//
// class ViewEditAnyPage extends ChangeNotifier {
//
//
//   int _viewMainAddEdit =-1;
//   int get viewMainAddEdit => _viewMainAddEdit;
//
//   int _gridListView=1;
//   int get gridListView => _gridListView;
//
//   ISOStandardAndRequirementsModel _ISOStandardAndRequirementsModel = new ISOStandardAndRequirementsModel.fromMapID('', ISOStandardAndRequirementsModel.staticToJsonID());
//   ISOStandardAndRequirementsModel get iSOStandardAndRequirementsModel => _ISOStandardAndRequirementsModel;
//
//   setViewMainAddEdit(int v,ISOStandardAndRequirementsModel mediaInfoModel){
//     this._viewMainAddEdit=v;
//     this._ISOStandardAndRequirementsModel=mediaInfoModel;
//     notifyListeners();
//   }
//
//   setISOStandardAndRequirementsModel(ISOStandardAndRequirementsModel mediaInfoModel){
//     this._ISOStandardAndRequirementsModel=mediaInfoModel;
//     notifyListeners();
//   }
//
//   setGridListView(int gridListView){
//     this._gridListView=gridListView;
//     notifyListeners();
//   }
//
//
//
//
//   deleteiSOStandardAndRequirementsModel(ISOStandardAndRequirementsModel prodMod) async{
//
//     this._ISOStandardAndRequirementsModel=prodMod;
//     this._ISOStandardAndRequirementsModel.isBusyForDelete=true;
//     notifyListeners();
//
//
//     //await FirebaseStorage.instance.refFromURL(prodMod.logoOrganization.toString()).delete();
//
//     await FirebaseFirestore.instance
//         .collection(ISOStandardAndRequirementsModel.staticNameCollection())
//         .doc(prodMod.id)
//         .delete();
//
//     this._ISOStandardAndRequirementsModel= new ISOStandardAndRequirementsModel.fromMapID('', ISOStandardAndRequirementsModel.staticToJsonID());
//     notifyListeners();
//   }
//   getNodeISOStandardAndRequirementsModel(ISOStandardAndRequirementsModel mediaInfoModel,bool isBusyForDelete) async{
//     this._ISOStandardAndRequirementsModel=mediaInfoModel;
//     this._ISOStandardAndRequirementsModel.isBusyForDelete=isBusyForDelete;
//     notifyListeners();
//
//   }
// }