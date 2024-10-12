import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';



class ShearNow extends StatelessWidget {
  const ShearNow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(left: 15,right: 15,top: 15),
          alignment: Alignment.centerRight,
          child: Text(
            "شارك الإعلان",
            textDirection: TextDirection.rtl,
            style: TextStyle(
                height: 1.0,
                color: ColorsConstant.eerieBlack,
                fontSize: 20,
                fontWeight: FontWeight.w500),
          ),
        ),
        SizedBox( height: 70,child:    ListView.builder(reverse: true,itemCount: 6,scrollDirection: Axis.horizontal,shrinkWrap: false,itemBuilder: (context, index) {

          return Container(
            margin: const EdgeInsets.all(4),
            child: const CircleAvatar(
              radius: 20,
            ),
          );
        },)),
      ],
    );
  }
}