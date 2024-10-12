import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';



class AllSearchScreen extends StatefulWidget {
  const AllSearchScreen({Key? key}) : super(key: key);

  @override
  State<AllSearchScreen> createState() => _AllSearchScreenState();
}

class _AllSearchScreenState extends State<AllSearchScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0.3,
        backgroundColor: Colors.white,
        leadingWidth: 100,
        leading:  Container(
          margin: const EdgeInsets.only(top: 18,left: 10,right: 10),
          child: Text("حذف الكل",style: TextStyle(fontSize: 15,color: ColorsConstant.appRed),),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(top: 8),

              child: const Text("البحوث السابقة",style: TextStyle(fontSize: 25,color: Colors.black,fontWeight: FontWeight.bold),)
          ),
      Container(
          margin: const EdgeInsets.only(top: 5),
        child:     IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_forward,
              color: ColorsConstant.eerieBlack,
              size: 40,
            )),
      )

        ],
      ),

      body: Column(
        children: [
          Container(height: 36,
          margin: const EdgeInsets.only(top: 8),
          child: ListView(reverse: true, scrollDirection: Axis.horizontal
            ,children: [

                MyScrollTextContainer(isSelected: true,text: 'الكل',width: MediaQuery.of(context).size.width*0.16),
                MyScrollTextContainer(isSelected: false,text: 'البحوث',width: MediaQuery.of(context).size.width*0.34),
                MyScrollTextContainer(isSelected: false,text: 'تمت زيارتها',width: MediaQuery.of(context).size.width*0.4),
              ]),),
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
        ],
      ),
    );

  }


}
class MyScrollTextContainer extends StatelessWidget {
  final double width;
  final String text;
  final bool isSelected;
  const MyScrollTextContainer({Key? key,required this.width,required this.text,required this.isSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return       Container(
      alignment: Alignment.center,
      width: width,
      margin: const EdgeInsets.only(right:8 ),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: (isSelected)?ColorsConstant.blue:ColorsConstant.whiteWithGray
      ),
      child: Text(text,style:   TextStyle(fontSize: 16,color:(isSelected)?Colors.white: Colors.black),),
    );
  }
}



