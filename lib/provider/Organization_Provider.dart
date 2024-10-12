
import 'package:juhacar/model/OrganizationModel.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';


class OrganizationModelAddEditBuffer_Provider extends ChangeNotifier {
  int _viewMainAddEdit =0;
  int get viewMainAddEdit => _viewMainAddEdit;
  OrganizationModel _OrganizationModel = new OrganizationModel.fromMapID('', OrganizationModel.staticToJsonID());
  OrganizationModel get organizationModel => _OrganizationModel;

  setViewMainAddEdit(int v,OrganizationModel prodMod){
    this._viewMainAddEdit=v;
    this._OrganizationModel=prodMod;
    notifyListeners();
  }

  setOrganizationModel(OrganizationModel prodMod){
    this._OrganizationModel=prodMod;
    notifyListeners();
  }


  deleOrganization(OrganizationModel prodMod) async{

    this._OrganizationModel=prodMod;
    this._OrganizationModel.isBusyForDelete=true;
    notifyListeners();
    print("begin file!");

   //  await FirebaseStorage.instance.refFromURL(prodMod.logoOrganization.toString()).delete();
   //  print("success file!");
   //  print("begin doc!");
   // await FirebaseFirestore.instance
   //      .collection("organizationModel")
   //      .doc(prodMod.id)
   //      .delete();
    print("success! doc");
    this._OrganizationModel= new OrganizationModel.fromMapID('', OrganizationModel.staticToJsonID());
    notifyListeners();
  }
}