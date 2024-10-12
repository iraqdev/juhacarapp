import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
class EmptyListASK extends StatelessWidget {
  const EmptyListASK({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          height: 82,
        ),
        Image.asset(
          ImageLinksConstant.thoughtFulManIcon,
          height: 200,
        ),
        const Text(
          "لا توجد أسئلة",
          style: TextStyle(color: Colors.grey, height: 2, fontSize: 20),
        ),
        TextButton(
            onPressed: () {
              CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
              coreMainModel.CoreOrAsk='ask';
              // AddADSFunServicesG(context,1,coreMainModel,false);
              AddASKFunServicesG(context,1,coreMainModel,false,'select','select','');
            },
            child: const Text(
              "أنشئ سؤالا",
            )),
      ],
    );
  }
}
