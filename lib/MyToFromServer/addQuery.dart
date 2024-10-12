

import 'package:juhacar/model/generateMOd/searchDynModel.dart';

SearchDynModel addToTextExpr({
  required String nameF,
  required String typeF,
  required bool haveRange,
  required String opr1,
  required dynamic valueF1,
  required String opr2,
  required dynamic valueF2,
  bool isElement=false,
  String MasterField='',
  bool itsHiden = false, // New optional field with default value as false
}) {

    SearchDynModel sdm =
    SearchDynModel.fromMapID(nameF, SearchDynModel.staticToJsonID());
    sdm.id = nameF;
    sdm.nameF = nameF;
    sdm.typeF = typeF;
    sdm.haveRange = haveRange;
    sdm.opr1 = opr1;
    sdm.valueF1 = valueF1;
    sdm.opr2 = opr2;
    sdm.valueF2 = valueF2;
    sdm.isElement = isElement;
    sdm.MasterField = MasterField;
    sdm.itsHiden = itsHiden;
    String v1 = '';
    String v2 = '';
    if (typeF == 'string' ||
        typeF == 'date' ||
        typeF == 'boolean' ||
        typeF == 'list') {
      v1 = '"$valueF1"';
      v2 = '"$valueF2"';
    } else {
      //'number'
      v1 = '$valueF1';
      v2 = '$valueF2';
    }
    if (haveRange == true) {
      sdm.expr = '{"$nameF":{"$opr1":$v1,"$opr2":$v2}}';
    } else {
      sdm.expr = '{"$nameF":{"$opr1":$v1}}';
    }
   return sdm;
}