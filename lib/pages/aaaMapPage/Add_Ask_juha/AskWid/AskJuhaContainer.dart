import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
class AskJuhaContainer extends StatelessWidget {

  const AskJuhaContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){

        CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
        coreMainModel.CoreOrAsk='ask';
        // AddADSFunServicesG(context,1,coreMainModel,false);
        AddASKFunServicesG(context,1,coreMainModel,false,'select','select','','AskStage');
        // Navigator.of(context).pushNamed('/AskJJuhaAddQuestionScreen');
      },
      child: Container(
        alignment: Alignment.center,
        height: 44,
        width: 135,
        margin: const EdgeInsets.all(5),
        // margin: const EdgeInsets.only(left: 18, right: 18, top: 24, bottom: 29),
        decoration: BoxDecoration(
          // boxShadow: [
          //   BoxShadow(
          //       color: const Color(0xFFDF0C7A).withOpacity(0.35),
          //       offset: const Offset(0, 14),
          //       blurRadius: 10),
          // ],
          gradient: const LinearGradient(
              colors: [
                Color(0xFFDF0C7A),
                Color(0xFFFE6267),
              ],
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 0.0),
              stops: [0.0, 1.0],
              tileMode: TileMode.clamp),
          borderRadius: BorderRadius.circular(8),
          color: Colors.red,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: SvgPicture.asset(
                ImageLinksConstant.askJuhaIcon,
              ),
            ),
            const Text(
              "+ استشارة ",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo-bold',
                  fontSize: 16,
                  color: Colors.white),
            )
          ],
        ),
      ),
    );
  }
}

class AskJuhaContainerOld extends StatelessWidget {

  const AskJuhaContainerOld({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){

        CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
        coreMainModel.CoreOrAsk='ask';
        // AddADSFunServicesG(context,1,coreMainModel,false);
        AddASKFunServicesG(context,1,coreMainModel,false,'select','select','','AskStage');
        // Navigator.of(context).pushNamed('/AskJJuhaAddQuestionScreen');
      },
      child: Container(
        alignment: Alignment.center,
        height: 120,
        width: double.infinity,
        margin: const EdgeInsets.only(left: 18, right: 18, top: 24, bottom: 29),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: const Color(0xFFDF0C7A).withOpacity(0.35),
                offset: const Offset(0, 14),
                blurRadius: 10),
          ],
          gradient: const LinearGradient(
              colors: [
                Color(0xFFDF0C7A),
                Color(0xFFFE6267),
              ],
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 0.0),
              stops: [0.0, 1.0],
              tileMode: TileMode.clamp),
          borderRadius: BorderRadius.circular(20),
          color: Colors.red,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              ImageLinksConstant.askJuhaIcon,
            ),
            const Text(
              "اسأل جحا",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo-bold',
                  fontSize: 20,
                  color: Colors.white),
            )
          ],
        ),
      ),
    );
  }
}
