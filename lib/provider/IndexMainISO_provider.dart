//IndexMainISO_provider

import 'package:flutter/material.dart';

class IndexMainISO_provider extends ChangeNotifier {
  int _index_MenuISO=-1;
  int _index_SubMenuISO=-1;
  int _index_StageMenuISO=-1;
  int _index_SubStageMenuISO=-1;
  int _index_ActionMenuISO=-1;

  Map<String, dynamic> _anyobject=new Map<String, dynamic>();

  Map<String, dynamic> get Anyobject => _anyobject;

  int get index_MenuISO => _index_MenuISO;//9001,14001

  int get index_SubMenuISO => _index_SubMenuISO;// MainStandardAndRequirements(),MainStrategicPlanning(),StaffProfilesAndCompetencies()

  int get Index_StageMenuISO => _index_StageMenuISO;// 'Staff General Information' 'Assessment centre' 'Performance evaluation' 'career development and Succession planning'

  int get Index_SubStageMenuISO => _index_SubStageMenuISO;

  int get Index_ActionMenuISO => _index_ActionMenuISO;


  void setIndexMenuISO(int index_MenuISO) {
    this._index_MenuISO = index_MenuISO;
    this._index_SubMenuISO=-1;
    this._index_StageMenuISO = -1;
    this._index_SubStageMenuISO =-1;
    this._index_ActionMenuISO = -1;
    notifyListeners();
  }
  void setIndexSubMenuISO(int index_subMenuISO) {
    this._index_SubMenuISO = index_subMenuISO;
    this._index_StageMenuISO = -1;
    this._index_SubStageMenuISO =-1;
    this._index_ActionMenuISO = -1;
    notifyListeners();
  }
  void setIndexStageMenuISO(int index_StageMenuISO) {
    this._index_StageMenuISO = index_StageMenuISO;
    this._index_SubStageMenuISO =-1;
    this._index_ActionMenuISO = -1;
    notifyListeners();
  }

  void setIndexSubStageMenuISO(int index_SubStageMenuISO) {
    this._index_SubStageMenuISO = index_SubStageMenuISO;
    this._index_ActionMenuISO = -1;
    notifyListeners();
  }


  void setIndexActionMenuISO(int index_ActionMenuISO) {
    this._index_ActionMenuISO = index_ActionMenuISO;
    notifyListeners();
  }

  void setIndexActionMenuISOWithObject(int index_ActionMenuISO,Map<String, dynamic> anyobject) {
    this._index_ActionMenuISO = index_ActionMenuISO;
    this._anyobject = anyobject;
    notifyListeners();
  }

  void sethObjectToAction(Map<String, dynamic> anyobject) {
    this._anyobject = anyobject;
    notifyListeners();
  }




  void clearIndexMenuISO() {
    this._index_MenuISO = -1;
    notifyListeners();
  }

  void clearIndexSubMenuISO() {
    this._index_SubMenuISO = -1;
    notifyListeners();
  }

  void clearIndexAllMenuISO() {
      this._index_MenuISO=-1;
      this._index_SubMenuISO=-1;
      this._index_StageMenuISO=-1;
      this._index_SubStageMenuISO=-1;
      this._index_ActionMenuISO=0;
      this.idDelete='';
      _anyobject=new Map<String, dynamic>();
    notifyListeners();
  }


  String idDelete='';
  String get IDDelete =>  idDelete;
  deleAnyobject(String Coll,String idDelete,List<String> urlForDelete) async{

    this.idDelete=idDelete;

    notifyListeners();
    print("begin file!");

    // urlForDelete.forEach((element) async {
    //   await FirebaseStorage.instance.refFromURL(element.toString()).delete();
    // });

    print("success file!");
    print("begin doc!");
    // await FirebaseFirestore.instance
    //     .collection(Coll)
    //     .doc(idDelete)
    //     .delete();
    print("success! doc");

    this.idDelete='';
    this. _anyobject=new Map<String, dynamic>();
    notifyListeners();
  }



}