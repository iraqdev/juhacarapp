
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/model/generateMOd/MainTableModel.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';

class ManageGenerateMod_Provider extends ChangeNotifier {

  clearAllValueGenerateMod(){


    this._GenerateMod = new GenerateMod();
    this._ListGenerateMod = [];
    this._viewMainAddEdit = 0;
    this._nameClass = '';
    this._nameClassForAdd='';
    this._mainTableModel = new MainTableModel.fromMapID('select', MainTableModel.staticToJsonID());
    notifyListeners();
  }


  String _nameClassForAdd='';
  String get NameClasssForAdd => _nameClassForAdd;

  setNameClasssForAdd(String nameClasssForAdd){
    this._nameClassForAdd =nameClasssForAdd.length>0? nameClasssForAdd.replaceFirst(nameClasssForAdd[0], nameClasssForAdd[0].toUpperCase()):nameClasssForAdd;
    notifyListeners();
  }

  clearForAdd(){
    this._nameClassForAdd='';
    notifyListeners();
  }
  MainTableModel _mainTableModel = new MainTableModel.fromMapID('select', MainTableModel.staticToJsonID());
  MainTableModel get mainTableModel => _mainTableModel;

  setMainTabModle(MainTableModel mainTableModel)
  {
    this._mainTableModel = mainTableModel;
    notifyListeners();
  }
 
  String _nameClass='';
  String get NameClass => _nameClass;

  setNameClass(String nameClass){
    this._nameClass =nameClass.length>0? nameClass.replaceFirst(nameClass[0], nameClass[0].toUpperCase()):nameClass;
    notifyListeners();
  }


 

  int _viewMainAddEdit =0;
  int get viewMainAddEdit => _viewMainAddEdit;

  GenerateMod _CopyGenerateMod = new GenerateMod();
  GenerateMod get CopyGenerateMod => _CopyGenerateMod;

  copyItemToOther(GenerateMod copGenerateMod){
   this._CopyGenerateMod = copGenerateMod;
    notifyListeners();
  }


  GenerateMod _GenerateMod = new GenerateMod();
  GenerateMod get generateMod => _GenerateMod;

  List<GenerateMod> _ListGenerateMod = [];
  List<GenerateMod>  get ListgenerateMod => _ListGenerateMod;



  ReorderListGer(int oldIndex,int newIndex){

    if(newIndex<oldIndex){
      final GenerateMod item = this._ListGenerateMod.removeAt(oldIndex);
      item.Level = newIndex;
      this._ListGenerateMod.insert(newIndex, item);
      for (int i = newIndex+1  ; i < this._ListGenerateMod.length; ++i) {
        this._ListGenerateMod[i].Level = i;
      }
    }else{

            newIndex -= 1;

      final GenerateMod item = this._ListGenerateMod.removeAt(oldIndex);
      item.Level = newIndex;
      this._ListGenerateMod.insert(newIndex, item);
      for (int i = newIndex-1  ; i >= oldIndex; --i) {
        this._ListGenerateMod[i].Level = i;
      }
    }


    this._ListGenerateMod.sort((a, b) {
      return a.Level!.compareTo(b.Level!);
    });
    this._ListGenerateMod.forEach((element) async {
      await UpdateDataBaseGenerateModByAllField(element);
    });
    notifyListeners();
  }


  UpdateListGenerateModByAddEdit(GenerateMod generateMod) {
    final ind = this._ListGenerateMod.indexWhere((element) =>
    element.id == generateMod.id);
    this._ListGenerateMod[ind].AddEdit=!this._ListGenerateMod[ind].AddEdit!;
    notifyListeners();
  }


  fetchFromDataBaseToListGenerateMod(GenerateMod generateMod){
    this._ListGenerateMod.add(generateMod);
    notifyListeners();
  }



  AddItemListGenerateModType(GenerateMod prodMod) async{




    this._ListGenerateMod.add(prodMod);
    notifyListeners();
  }


  UpdateListGenerateModByAllField(String field,GenerateMod generateMod) {
    final ind = this._ListGenerateMod.indexWhere((element) =>
    element.id == generateMod.id);
    this._ListGenerateMod[ind].setDynVal(field, generateMod.getDynVal(field));
    this._ListGenerateMod[ind].hasChange=true;
    notifyListeners();
  }

  UpdateDataBaseGenerateModByAllField(GenerateMod generateMod) async {
    final ind = this._ListGenerateMod.indexWhere((element) =>
    element.id == generateMod.id);
    // final indGenerateMod = this._ListGenerateMod.firstWhere((element) =>
    // element.id == generateMod.id);
    //
    // // await FirebaseFirestore.instance
    // //     .collection(GenerateMod.staticNameCollection())
    // //     .doc(indGenerateMod.id)
    // //     .update(indGenerateMod.toJson());
    this._ListGenerateMod[ind].hasChange=false;
    notifyListeners();
  }
  
  deleteItemListGenerateModType(GenerateMod generateMod) async{
    print('delete');
    // await FirebaseFirestore.instance
    //     .collection(GenerateMod.staticNameCollection())
    //     .doc(generateMod.id)
    //     .delete();

    print(generateMod.id);
    final ind =  this._ListGenerateMod.indexWhere((element) => element.id==generateMod.id);
    this._ListGenerateMod.removeAt(ind);
    print(generateMod.id);
    this._GenerateMod= new  GenerateMod.fromMapID('', GenerateMod.staticToJsonID());
    notifyListeners();
  }
  pasteItemListGenerateModType(int ind ,GenerateMod gg) async{

    if(ind!=(this._ListGenerateMod.length-1)){
      this._ListGenerateMod.insert(ind+1,gg);
      this._ListGenerateMod[ind].hasChange=false;
      this._ListGenerateMod[ind+1].hasChange=false;
    }else{
      this._ListGenerateMod.add(gg);
      this._ListGenerateMod[ind].hasChange=false;
      this._ListGenerateMod[ind+1].hasChange=false;
    }

    notifyListeners();
  }



}