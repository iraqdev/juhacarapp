//keyboardPriceWid

import 'dart:async';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/convertNumberToArabic.dart';
import 'package:juhacar/theme.dart';
import 'package:numeric_keyboard/numeric_keyboard.dart';
 
class KeyboardPriceWid extends StatefulWidget {
  const KeyboardPriceWid({Key? key}) : super(key: key);

  @override
  State<KeyboardPriceWid> createState() => _KeyboardPriceWidState();
}

class _KeyboardPriceWidState extends State<KeyboardPriceWid> {

  String StringNumer='00000250';
  int ValueNumber= 00000250;
  int foucseIndex=0;

  String? selectedValue='3';




  bool isSelected=false;
  bool isCreated=false;


  int itextEdit=1; 
  int totalAmountOfLma=0;
  @override
  void initState() {
    super.initState();
  
    UpdateISStop();
  }


  @override
  void dispose() {

    super.dispose();
  }


  bool isType=true;
  void UpdateISStop() {
    setState(() {
      isType=true;
    });
    restartableTimer = Timer(
      Duration(seconds: 12),
          () {
        print('hay');

        setState(() {
          isType=false;
        });
      },
    );

  }
  late Timer restartableTimer;
  void _onKeyboardTap(String value) {
    restartableTimer.cancel();
    UpdateISStop();
    print(value);
    if(foucseIndex==0 && int.parse(value)>5){
      print('error');
      return;
    }
    if(foucseIndex==0 && int.parse(value)==5){
      StringNumer="5000000";
      ValueNumber = int.parse(StringNumer);
      totalAmountOfLma = ValueNumber;
      print(ValueNumber);
      isType=true;
      print('error');
      setState(() {});
      return;
    }
    if(foucseIndex>0 && int.parse(StringNumer[0])==5){
      print('error');
      return;
    }
    //foucseIndex
    setState(() {
      String tmp =StringNumer[foucseIndex];

      String tmpstring =StringNumer;

      StringNumer="";
      for(int i=0;i<tmpstring.length;i++){
        if(i==foucseIndex){
          StringNumer+=value;
        }else{
          StringNumer+=tmpstring[i];
        }

      }
      foucseIndex++;
      if(foucseIndex>3){
        foucseIndex=0;

      }

      isType=true;
      ValueNumber = int.parse(StringNumer);
      totalAmountOfLma = ValueNumber;
      print(ValueNumber);
    });

  }




  Widget otpNumberWidget(int position) {
    try {
      return Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 0),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            color: foucseIndex==position?Colors.grey:Colors.white
        ),
        child: Center(
            child: Text(
              StringNumer[position],
              style: TextStyle(color: Colors.black,fontFamily: 'DS-DIGIB',fontSize: 20,fontWeight: FontWeight.bold),
            )),
      );
    } catch (e) {
      return Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 0),
            borderRadius: const BorderRadius.all(Radius.circular(8))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white ,
            centerTitle: true,
            elevation: 0,
            title: const Text('انشاء لمة',style:   TextStyle(fontSize: 20,fontFamily: 'CairoBold',color:  Colors.black    )),
            leading: Padding(
              padding: const EdgeInsets.only(top: 8.0,right: 16),
              child: IconButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                icon:Icon(Icons.arrow_circle_right_outlined,color: Colors.black,size: 24,),
                //replace with our own icon data.
              ),
            )
        ),
        body:
        isCreated==false?
        Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height,
          width:  MediaQuery.of(context).size.width,
          child:
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Container(
                          constraints:
                          const BoxConstraints(maxWidth: 500),
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Row(
                              mainAxisAlignment:MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: <Widget>[
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(0),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(1),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(2),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(3),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(4),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(5),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(6),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: otpNumberWidget(7),
                                ),
                                // otpNumberWidget(4),
                                // otpNumberWidget(5),
                              ],
                            ),
                          )),
                    ),

                    Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:
//Center(child: Text(FunFun.convertNumberToArabic(StringNumer), key: ValueKey<String>(FunFun.convertNumberToArabic(StringNumer)),))
                        Center(
                          child:
                          isType==true?
                          AnimatedTextKit(
                            animatedTexts: [
                              TypewriterAnimatedText(
                                FunFun.convertNumberToArabic(StringNumer),
                                textStyle: const TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                                speed: const Duration(milliseconds: 100),
                              ),
                            ],


                            repeatForever: true,
                            // totalRepeatCount: 4,
                            pause: const Duration(milliseconds: 200),
                            displayFullTextOnTap: true,
                            stopPauseOnTap: false,
                          ):
                          // AnimatedTextKit(
                          //   animatedTexts: [
                          //     TypewriterAnimatedText(
                          //       FunFun.convertNumberToArabic(StringNumer),
                          //       textStyle: const TextStyle(
                          //         fontSize: 14.0,
                          //         fontWeight: FontWeight.bold,
                          //       ),
                          //       speed: const Duration(milliseconds: 100),
                          //     ),
                          //   ],
                          //
                          //
                          //   repeatForever: false,
                          //   // totalRepeatCount: 4,
                          //   pause: const Duration(milliseconds: 200),
                          //   displayFullTextOnTap: true,
                          //   stopPauseOnTap: true,
                          // )
                          Text(
                            FunFun.convertNumberToArabic(StringNumer),
                            style: const TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                          ,
                        )

                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child:
                      Column(
                        children: [
                          Directionality(
                              textDirection: TextDirection.ltr,
                              child: NumericKeyboard(
                                onKeyboardTap: _onKeyboardTap,
                                textColor: MyColors.primaryColorLight,

                                rightIcon: const Icon(Icons.arrow_circle_right,color: MyColors.primaryColorLight,size: 32,),
                                // const Icon(
                                //   Icons.backspace,
                                //   color: MyColors.primaryColorLight,
                                // ),
                                rightButtonFn: () {
                                  setState(() {
                                    foucseIndex++;
                                    if(foucseIndex>3){
                                      foucseIndex=0;

                                    }
                                  });
                                },
                                leftIcon: const Icon(Icons.arrow_circle_left,color: MyColors.primaryColorLight,size: 32,),
                                leftButtonFn: (){
                                  setState(() {
                                    foucseIndex--;
                                    if(foucseIndex<0){
                                      foucseIndex=3;

                                    }
                                  });
                                },
                              )),
                          ElevatedButton(

                            onPressed: (){
                              print(ValueNumber);
                            },
                            child: const Icon(Icons.done,color: Colors.lightBlueAccent,size: 32,),//Text('تم',style:  TextStyle(fontSize: 24,fontFamily: 'CairoBold',color:  Colors.black    ),),
                            style:  ElevatedButton.styleFrom(
                              fixedSize:Size(240,55),
                              // backgroundColor: MyColors.primaryColor,
                              backgroundColor: Colors.white,
                              padding: EdgeInsets.all(5),
                              textStyle:  TextStyle(fontSize: 24,fontFamily: 'CairoBold',color:  Colors.black    ),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50)),


                            ),

                          )
                        ],
                      ),
                    ),


                  ],
                ),
              ),
              SizedBox(
                height: 80,
                width:  MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24.0),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                        onPressed: (){

                        },
                        style:  ElevatedButton.styleFrom(
                          backgroundColor: MyColors.primaryColor,
                          padding: EdgeInsets.all(5),
                          textStyle:  TextStyle(fontSize: 24,fontFamily: 'CairoBold',color:  Colors.black    ),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50)),


                        ),
                        child:
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Text('انشاء'),

                          ],)
                    ),
                  ),
                ),
              )
            ],
          ),
        )
            :
        Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height,
          width:  MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),

                      child: Container(
                          height: 56,
                          width:  MediaQuery.of(context).size.width,

                          child:
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              //   // child: SizedBox(width: 30,child: Icon(Icons.circle,color: Colors.grey,),),
                              // ),

                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text('لمة ١٠ مليون',style: TextStyle(fontSize:  18,fontFamily: 'CairoBold',color:  Colors.black87    ),),
                                    // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                                  ],),
                              ),

                            ],)


                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),

                      child: Container(
                        height: 300,
                        width: 300,
                        child: Image.asset('assets/tool/Rectangle.png'),



                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),

                      child: Container(
                          height: 56,
                          width:  MediaQuery.of(context).size.width,

                          child:
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              //   // child: SizedBox(width: 30,child: Icon(Icons.circle,color: Colors.grey,),),
                              // ),

                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text('مبروك تم انشاء لمتك',style: TextStyle(fontSize:  18,fontFamily: 'CairoBold',color:  Colors.black87    ),),
                                    // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                                  ],),
                              ),

                            ],)


                      ),
                    ),

                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child:
                SizedBox(
                  height: 80,
                  width:  MediaQuery.of(context).size.width,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                        onPressed: (){
                          setState(() {
                            isCreated=false;
                          });
                        },
                        style:  ElevatedButton.styleFrom(
                          backgroundColor: MyColors.primaryColor,
                          padding: EdgeInsets.all(5),
                          textStyle:  TextStyle(fontSize: 24,fontFamily: 'CairoBold',color:  Colors.black    ),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50)),


                        ),
                        child:
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Text('العودة للقائمة الرئيسية'),

                          ],)
                    ),
                  ),
                ),
              )
            ],
          ),
        )
        ,


      ),
    );
  }
}
