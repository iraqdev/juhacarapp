//.E&y'_YcNx(n

import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/userapp.dart';

class checkOwner{
  static bool checkOwnerByIDForCore(UserApp userApp,CoreMainModel coreMainModel){
    
    String role=userApp.role.toString();
    String idUser=userApp.id.toString();
    String idStore=userApp.StoreID.toString();
    String CoreIdUser=coreMainModel.UserId.toString();
    String CoreIdStore =coreMainModel.StoreId.toString();

    if(role=='developer'||role=='FullAdmin')
      {
        return true;
      }
    if(role=='store'){
      if(idStore==CoreIdStore){
        return true;
      }
    }
    if(role=='user'){
      if(idUser==CoreIdUser){
        return true;
      }
    }
    return false;
  }
}