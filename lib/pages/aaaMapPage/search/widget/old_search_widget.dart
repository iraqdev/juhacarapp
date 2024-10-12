import 'package:flutter/cupertino.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class OldSearch extends StatelessWidget {
  const OldSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return         Expanded(child: Column(children: [
      Container(
        margin: const EdgeInsets.only(left: 16,right: 16,top: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Text(
              "رؤية الكل",
              style: TextStyle(color: ColorsConstant.blue,fontSize: 16),
            ),
            Text(
              "البحوث السابقة",
              style: TextStyle(color: ColorsConstant.myBlack2,fontWeight: FontWeight.bold,fontSize: 16),
            ),
          ],
        ),
      ),
      Expanded( flex: 1,child:   ListView.builder(padding: EdgeInsets.zero,shrinkWrap: true,itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.all(16),

          height: 30,
          width: 200,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(CupertinoIcons.clear,size: 30,color: ColorsConstant.graniteGray,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "سيارة بي ام دبليو",
                    style: TextStyle(color: ColorsConstant.myBlack2,fontWeight: FontWeight.w500,fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 11, left: 11,top: 5),
                    child: Image.asset(
                      ImageLinksConstant.timeMachineIcon,
                      width: 24,
                      fit: BoxFit.fitHeight,
                    ),
                  ),                      ],
              )
            ],
          ),
        );
      },))
    ],));
  }
}
