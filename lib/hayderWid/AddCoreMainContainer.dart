import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/ask_user/ask_user_chat_screen.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
class AddCoreMainContainer extends StatelessWidget {

  const AddCoreMainContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){



        CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
        AddADSFunServicesG(context,1,coreMainModel,false);
      },
      child: Container(
        alignment: Alignment.center,
        height: 32,
        width: (MediaQuery.of(context).size.width/2)-10,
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
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Text(
              "اضف اعلانك",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo-bold',
                  fontSize: 16,
                  color: Colors.white),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SvgPicture.asset(
                ImageLinksConstant.adsIcon,
                color: Colors.white,
              ),
            )

          ],
        ),
      ),
    );
  }
}

