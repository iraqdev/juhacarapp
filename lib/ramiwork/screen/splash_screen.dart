import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/fontsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return     Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: const[
          ImageLogoShow(),
           SplashBody(),

        ],
      ),
    );
  }
}

class ImageLogoShow extends StatelessWidget {
  const ImageLogoShow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [

        Container(

          margin: const EdgeInsets.only(right: 64,top: 131),
          child:   SvgPicture.asset(ImageLinksConstant.juhaCarHidText,fit: BoxFit.fitWidth) ,
        ),
        Positioned(
            top: 180,left:100,child:  Container(

          margin: const EdgeInsets.only(right: 64,top: 131),
          child:   SvgPicture.asset(ImageLinksConstant.appLogo,fit: BoxFit.fitWidth) ,
        ))
      ],
    );
  }
}


class SplashBody extends StatelessWidget {
  const SplashBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(margin: const EdgeInsets.only(top: 95),child:  Column(
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const [


            SplashContainerWithText(text: 'اشتري'),
            SplashContainerWithText(text: 'ابحث'),
            SplashContainerWithText(text: 'تواصل'),


          ],
        ),
          Text("اوجد كل ما تحتاجه لسيارتك و من افضل المناشئ العالمية",textAlign: TextAlign.right,style:  TextStyle(fontFamily:FontsConstant.cairoBold,fontSize: 32,color: Colors.white),),
          Text("انشئ حسابك الخاص و تواصل داخل التطبيق لضمان سلامتك",textAlign: TextAlign.right,style:  TextStyle(fontFamily:FontsConstant.cairoRegular,fontSize: 16,color:   ColorsConstant.graniteGray),),

      ],
    ),)
    ;
  }
}



class SplashContainerWithText extends StatelessWidget {
  final String text;
  const SplashContainerWithText({Key? key,required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return   Container(
      width: 93,
      height: 32,
      margin: const EdgeInsets.all(8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color:  ColorsConstant.eerieBlack,
          borderRadius: BorderRadius.circular(4)
      ),
      child:
      Text(text,style:  TextStyle(fontFamily: FontsConstant.cairoMedium,fontSize: 16,color: Colors.white),),
    );
  }
}



