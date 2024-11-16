import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';

class PinkPlusButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
        coreMainModel.CoreOrAsk='ask';
        // AddADSFunServicesG(context,1,coreMainModel,false);
        AddASKFunServicesG(context,1,coreMainModel,false,'select','select','','AskStage');
        // Navigator.of(context).pushNamed('/AskJJuhaAddQuestionScreen');
      },
      child: Container(
        width: 80, // Adjust based on your design needs
        height: 40,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF6FD8), Color(0xFFFF3181)], // Gradient colors
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),
    );
  }
}
