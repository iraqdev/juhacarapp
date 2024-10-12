//EIMSDefine_Provider


import 'package:flutter/material.dart';
import 'package:juhacar/model/MediaModel.dart';

class EIMSDefine_Provider extends ChangeNotifier {

   int _topButton=0;

   int get TopButton=>_topButton;


   setTopButton(int topButton){

     this._topButton = topButton;
     notifyListeners();
   }
   int _gridListView=1;
   int get gridListView => _gridListView;

   setGridListView(int gridListView){
     this._gridListView=gridListView;
     notifyListeners();
   }

   int _viewMainAddEdit =-1;
   int get viewMainAddEdit => _viewMainAddEdit;

   MediaInfoModel _MediaInfoModel = new MediaInfoModel.fromMapID('', MediaInfoModel.staticToJsonID());
   MediaInfoModel get mediaInfoModel => _MediaInfoModel;

   setViewMainAddEdit(int v,MediaInfoModel mediaInfoModel){
     this._viewMainAddEdit=v;
     this._MediaInfoModel=mediaInfoModel;
     notifyListeners();
   }

   setMediaInfoModel(MediaInfoModel mediaInfoModel){
     this._MediaInfoModel=mediaInfoModel;
     notifyListeners();
   }





   deleteMediaInfoModel(MediaInfoModel prodMod) async{

     this._MediaInfoModel=prodMod;
     this._MediaInfoModel.isBusyForDelete=true;
     notifyListeners();


     // await FirebaseStorage.instance.refFromURL(prodMod.logoOrganization.toString()).delete();
     //
     // await FirebaseFirestore.instance
     //     .collection(MediaInfoModel.staticNameCollection())
     //     .doc(prodMod.id)
     //     .delete();

     this._MediaInfoModel= new MediaInfoModel.fromMapID('', MediaInfoModel.staticToJsonID());
     this._MediaInfoModel.isBusyForDelete=false;
     notifyListeners();
   }
   getNodeMediaInfoModel(MediaInfoModel mediaInfoModel,bool isBusyForDelete) async{
     this._MediaInfoModel=mediaInfoModel;
     this._MediaInfoModel.isBusyForDelete=isBusyForDelete;
     notifyListeners();

   }

}