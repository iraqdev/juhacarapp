import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:readmore/readmore.dart';




class DescriptionText extends StatelessWidget {
  final CoreMainModel coreMainModel;
  const DescriptionText({Key? key, required this.coreMainModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 15,right: 15),
          alignment: Alignment.centerRight,
          child: Text(
            "الوصف",
            textDirection: TextDirection.rtl,
            style: TextStyle(
                height: 1.0,
                color: ColorsConstant.eerieBlack,
                fontSize: 20,
                fontWeight: FontWeight.w500),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
          child:   ReadMoreText(
            coreMainModel.Description.toString(),
            style: TextStyle(
              color: Color(0xFF9D9D9D),
              fontSize: 16,
            ),
            textDirection: TextDirection.rtl,

            trimLines: 3,
            textAlign: TextAlign.justify,
            colorClickableText: Colors.pink,

            lessStyle: TextStyle(
                fontSize: 16,
                color: Colors.red,

                fontWeight: FontWeight.normal),

            trimMode: TrimMode.Length,

            trimLength: 120,
            trimCollapsedText: ' عرض اكثر ',
            trimExpandedText: '      عرض اقل ',

            textScaler: TextScaler.linear(1),
            moreStyle: TextStyle(
                fontSize: 16,
                decoration: TextDecoration.underline,
                color: Color(0xFF145DA0),
                fontWeight: FontWeight.normal),
          ),
        )
      ],
    );
  }
}
