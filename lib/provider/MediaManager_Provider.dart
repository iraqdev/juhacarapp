import 'package:juhacar/model/MediaModel.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class MediaManagerAddEditBuffer_Provider extends ChangeNotifier {

  int _viewMainAddEdit =0;
  int get viewMainAddEdit => _viewMainAddEdit;

  int _gridListView=1;
  int get gridListView => _gridListView;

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

  setGridListView(int gridListView){
    this._gridListView=gridListView;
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
    notifyListeners();
  }
  getNodeMediaInfoModel(MediaInfoModel mediaInfoModel,bool isBusyForDelete) async{
    this._MediaInfoModel=mediaInfoModel;
    this._MediaInfoModel.isBusyForDelete=isBusyForDelete;
    notifyListeners();

  }
}