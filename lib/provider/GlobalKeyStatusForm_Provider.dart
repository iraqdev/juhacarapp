//GlobalKeyStatusForm_PRovider

import 'package:flutter/material.dart';

class GlobalKeyStatusForm_Provider extends ChangeNotifier {

   bool _formStateValidator = false;
   bool get FormStateValidator =>_formStateValidator;

   setKeyFormStateGK( bool gkeyFormStateValidator){
     this._formStateValidator = gkeyFormStateValidator;
     notifyListeners();
   }




}