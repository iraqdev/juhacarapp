import 'package:flutter/material.dart';
import 'package:juhacar/constants.dart';
class TextFormInputWidCus extends StatelessWidget {
  final Function myontab;
  final String content;
  final String title;
  const TextFormInputWidCus({Key? key, required this.myontab, required this.content, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: (){
          myontab();
          //_displayBottemSheet(context,'VehicleType');
        },
        child:
        Stack(
          children: [
            Container(height:60,),
            Positioned(
              top: 10,
              right: 0,
              left: 0,
              child: Container(

                decoration: BoxDecoration(
                    color: secondaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    border: Border.all(color: Colors.black54)
                ),

                height: 50,child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      content,
                      style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),
                    )
                  ],),
              ),),
            ),
            Positioned(
                right: 10,
                top: -3,
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: secondaryColor,
                    // borderRadius: const BorderRadius.all(Radius.circular(10)),
                    // border: Border.all(color: Colors.black54)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0,left: 16),
                    child: Text(title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                  ),))
          ],
        )
    ) ;
  }
}
