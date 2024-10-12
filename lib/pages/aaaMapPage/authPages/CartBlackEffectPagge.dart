import 'package:flutter/material.dart';
import 'dart:math' as math;
class CartBlackEffectPage extends StatefulWidget {
  const CartBlackEffectPage({Key? key}) : super(key: key);

  @override
  State<CartBlackEffectPage> createState() => _CartBlackEffectPageState();
}

class _CartBlackEffectPageState extends State<CartBlackEffectPage>  with SingleTickerProviderStateMixin{
  final Duration duration = const Duration(milliseconds: 300);
  late Animation<double> _animation;
  late  AnimationController _controller;

  double hp=10;
  int numberSpreate=3;
  double heightWid=220;//MediaQuery.of(context).size.height
  List<double> lh=[];
  List<double> ll=[];

  @override
  void initState() {
    super.initState();


    _controller = AnimationController(vsync: this, duration: duration);
    _animation = Tween<double>(begin: 0, end: 2 *  math.pi).animate(_controller)
    //السرعة بتغير القيم الي هنا
      ..addListener(() {
        // hp++;

        // lh.forEach((element) {
        //   element++;
        // });
        for(int i=0;i<numberSpreate;++i){
          // lh[i]++;
          // if( lh[i]>heightWid+(hp+60)){
          //   lh[i] =-70;
          // }
          lh[i]--;
          if( lh[i]<-((hp+60))){
            lh[i] =heightWid+(hp+60);
          }
        }

        setState(() {});
      });

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 394,
        height: heightWid,

        child: Stack(
          children: listPos(),
        ),
      ),
    );
  }

  List<Widget> listPos(){
    List<Widget> lw=[];

    for(int i=0;i<numberSpreate;i++){
      ll.add(30);//(MediaQuery.of(context).size.width/10)+5);
      // lh.add(hp+(i*-120));
      lh.add(hp+(i*120));
      lw.add(Positioned(

        left: ll[i] ,
        top: lh[i] ,
        child: Container(width: 10,height: 60,color: Colors.white.withOpacity(0.3),),
      ));
    }

    return lw;
  }
}
