import 'dart:async';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/convertNumberToArabic.dart';
import 'package:juhacar/theme.dart';
import 'package:numeric_keyboard/numeric_keyboard.dart';
class LMaClass{
  LMaClass([
    this.totalAmountOfLma,
    this.suggestToStartSel,
    this.suggestToStartDate,
    this.durationMonth,
    this.durationDate,
    this.amountMonthly,
    this. methodJoinForGroupSel,
    this.methodJoinForGroupStr,
  ]);
  int? totalAmountOfLma;
  int? suggestToStartSel;
  DateTime? suggestToStartDate;
  int? durationMonth;
  DateTime? durationDate;
  double? amountMonthly;
  int?  methodJoinForGroupSel;
  String?  methodJoinForGroupStr;



}
class MyKeyboardWid extends StatefulWidget {
  const MyKeyboardWid({Key? key}) : super(key: key);

  @override
  State<MyKeyboardWid> createState() => _MyKeyboardWidState();
}

class _MyKeyboardWidState extends State<MyKeyboardWid> {

  String StringNumer='2000000';
  int ValueNumber= 2000000;
  int foucseIndex=0;
  final List<String> items = [
    '3',
    '4',
    '5',
    '6',

    '7',
    '8',
    '9',
    '10',

    '11',
    '12'
  ];
  String? selectedValue='3';

  final List<String> itemsLmaType = [
    'تسلسل حسب الانضمام',
    'تسلسل حسب القرعة',
    'شراء تسلسل للثلث الأول والباقي  قرعة',
    'شراء تسلسل الثلث الأول والباقي حسب الانضمام',

  ];
  String? selectedValueLmaType='تسلسل حسب الانضمام';

  final List<String> itemsStartLma = [
    'نهاية الشهر الحالي',
    'بعد شهرين',
    'بعد ثلاث اشهر',

  ];
  String? selectedStartLma='نهاية الشهر الحالي';

  bool isSelected=false;
  bool isCreated=false;


  int itextEdit=1;
  late LMaClass  lMaClass;
  @override
  void initState() {
    super.initState();
    lMaClass = LMaClass(
      0,
      0,
      DateTime.now(),
      0,
      DateTime.now(),
      0,
      0,
      'select',
    );
    UpdateISStop();
  }


  @override
  void dispose() {

    super.dispose();
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('AlertDialog Title'),
          content: SingleChildScrollView(
            child: ListBody(
              children: const <Widget>[
                Text('This is a demo alert dialog.'),
                Text('Would you like to approve of this message?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Approve'),
              onPressed: () {
                setState(() {
                  isCreated=true;
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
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
      lMaClass.totalAmountOfLma = ValueNumber;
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
      lMaClass.totalAmountOfLma = ValueNumber;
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
                                // otpNumberWidget(4),
                                // otpNumberWidget(5),
                              ],
                            ),
                          )),
                    ),
                    // Padding(
                    //   padding: const EdgeInsets.all(4.0),
                    //   child: Center(child: Text(FunFun.convertNumberToArabic(StringNumer))),
                    // ),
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

                    // Padding(
                    //   padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),
                    //
                    //   child:
                    //   Container(
                    //       height: 56,
                    //       width:  MediaQuery.of(context).size.width,
                    //       decoration: BoxDecoration(
                    //         borderRadius:  BorderRadius.circular(9),
                    //         color:  isSelected ? Colors.blue : Color(0XFFF6F6F7),
                    //       ),
                    //       child:
                    //       Row(
                    //         mainAxisAlignment: MainAxisAlignment.start,
                    //         children: [
                    //           Padding(
                    //             padding: const EdgeInsets.only(top: 4.0,right: 16.0),
                    //             child: Column(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               crossAxisAlignment: CrossAxisAlignment.center,
                    //               children: [
                    //                 Text('تبداء',style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),),
                    //                 // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                    //               ],),
                    //           ),
                    //           Padding(
                    //             padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    //             child: DropdownButtonHideUnderline(
                    //               child: DropdownButton2(
                    //                 hint: Text(
                    //                   'وقت البدء',
                    //                   style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),
                    //                 ),
                    //                 items: itemsStartLma
                    //                     .map((item) =>
                    //                     DropdownMenuItem<String>(
                    //                       value: item,
                    //                       child: Text(
                    //                         item,
                    //                         style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),
                    //                       ),
                    //                     ))
                    //                     .toList(),
                    //                 value: selectedStartLma,
                    //                 onChanged: (value) {
                    //                   setState(() {
                    //                     selectedStartLma = value as String;
                    //                     print(selectedStartLma);
                    //                     // lMaClass.suggestToStartDate= ;
                    //                     //lMaClass.suggestToStartSel=selectedStartLma;
                    //                   });
                    //                 },
                    //                 buttonHeight: 40,
                    //                 // // buttonWidth: 100,
                    //                 itemHeight: 40,
                    //               ),
                    //             ),
                    //           ),
                    //           Padding(
                    //             padding: const EdgeInsets.only(top: 4.0,right: 16.0),
                    //             child: Column(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               crossAxisAlignment: CrossAxisAlignment.center,
                    //               children: [
                    //                 Text('01/02/2023',style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),),
                    //                 // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                    //               ],),
                    //           ),
                    //         ],)
                    //
                    //
                    //   ),
                    // ),
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),
                    //
                    //   child: Container(
                    //       height: 56,
                    //       width:  MediaQuery.of(context).size.width,
                    //       decoration: BoxDecoration(
                    //         borderRadius:  BorderRadius.circular(9),
                    //         color:  isSelected ? Colors.blue : Color(0XFFF6F6F7),
                    //       ),
                    //       child:
                    //       Row(
                    //         mainAxisAlignment: MainAxisAlignment.start,
                    //         children: [
                    //           Padding(
                    //             padding: const EdgeInsets.only(top: 4.0,right: 16.0),
                    //             child: Column(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               crossAxisAlignment: CrossAxisAlignment.center,
                    //               children: [
                    //                 Text('عدد الاشهر',style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),),
                    //                 // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                    //               ],),
                    //           ),
                    //           Padding(
                    //             padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    //             child: DropdownButtonHideUnderline(
                    //               child: DropdownButton2(
                    //                 isExpanded: true,
                    //                 hint: Text(
                    //                   'عدد الاشهر',style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),
                    //                 ),
                    //                 items: items
                    //                     .map((item) =>
                    //                     DropdownMenuItem<String>(
                    //                       value: item,
                    //                       child: Center(
                    //                         child: Text(
                    //                           item,style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),
                    //                         ),
                    //                       ),
                    //                     ))
                    //                     .toList(),
                    //                 value: selectedValue,
                    //                 onChanged: (value) {
                    //                   setState(() {
                    //                     selectedValue = value as String;
                    //                   });
                    //                 },
                    //                 buttonHeight: 40,
                    //                 buttonWidth: 100,
                    //                 itemHeight: 40,
                    //               ),
                    //             ),
                    //           ),
                    //           Padding(
                    //             padding: const EdgeInsets.only(top: 4.0,right: 16.0),
                    //             child: Column(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               crossAxisAlignment: CrossAxisAlignment.center,
                    //               children: [
                    //                 Text('01/06/2023',style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),),
                    //                 // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                    //               ],),
                    //           ),
                    //         ],)
                    //
                    //
                    //   ),
                    // ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),

                      child: Container(
                          height: 80,
                          width:  MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius:  BorderRadius.circular(9),
                            color:  isSelected ? Colors.blue : Color(0XFFF6F6F7),
                          ),
                          child:
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              //   // child: SizedBox(width: 30,child: Icon(Icons.circle,color: Colors.grey,),),
                              // ),

                              Padding(
                                padding: const EdgeInsets.only(top: 16.0,right: 16.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('مقدار الدفع الشهري',style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),),
                                    // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                                  ],),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                child:Text('350,000'),
                              )
                            ],)


                      ),
                    ),
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),
                    //
                    //   child: Container(
                    //       height: 80,
                    //       width:  MediaQuery.of(context).size.width,
                    //       decoration: BoxDecoration(
                    //         borderRadius:  BorderRadius.circular(9),
                    //         color:  isSelected ? Colors.blue : Color(0XFFF6F6F7),
                    //       ),
                    //       child:
                    //       Row(
                    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //         children: [
                    //           // Padding(
                    //           //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    //           //   // child: SizedBox(width: 30,child: Icon(Icons.circle,color: Colors.grey,),),
                    //           // ),
                    //
                    //           Padding(
                    //             padding: const EdgeInsets.only(top: 16.0,right: 16.0),
                    //             child: Column(
                    //               mainAxisAlignment: MainAxisAlignment.start,
                    //               crossAxisAlignment: CrossAxisAlignment.start,
                    //               children: [
                    //                 Text('نظام السلفة',style: TextStyle(fontSize: 14,fontFamily: 'Cairo',color:  Colors.black87    ),),
                    //                 // Text('منذ 1 يوم',style: TextStyle(fontSize: 12,fontFamily: 'Cairo',color:  Colors.black87    ),)
                    //               ],),
                    //           ),
                    //           Padding(
                    //             padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    //             child: DropdownButtonHideUnderline(
                    //               child: DropdownButton2(
                    //                 hint: Text(
                    //                   'نظام السلفة',
                    //                   style: TextStyle(
                    //                     fontSize: 14,
                    //                     color: Theme
                    //                         .of(context)
                    //                         .hintColor,
                    //                   ),
                    //                 ),
                    //                 items: itemsLmaType
                    //                     .map((item) =>
                    //                     DropdownMenuItem<String>(
                    //                       value: item,
                    //                       child: Text(
                    //                         item,
                    //                         style: const TextStyle(
                    //                           fontSize: 12,
                    //                         ),
                    //                       ),
                    //                     ))
                    //                     .toList(),
                    //                 value: selectedValueLmaType,
                    //                 onChanged: (value) {
                    //                   setState(() {
                    //                     selectedValueLmaType = value as String;
                    //                   });
                    //                 },
                    //
                    //                 buttonHeight: 40,
                    //                 // buttonWidth: 200,
                    //                 itemHeight: 40,
                    //               ),
                    //             ),
                    //           )
                    //         ],)
                    //
                    //
                    //   ),
                    // ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8),

                      child: Container(
                          height: 80,
                          width:  MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius:  BorderRadius.circular(9),
                            color:  isSelected ? Colors.blue : Color(0XFFF6F6F7),
                          ),
                          child:
                          Row(children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4.0),
                              child: SizedBox(width: 30,child: Image.asset('assets/tool/warning2.png'),),
                            ),

                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),

                                child: Text('ملاحظة : سوف يتم تدمير هذا السلفة ذاتياً بعد شهر من الان أن لم تحصل على مشتركين',style: TextStyle(fontSize: 12,fontFamily: 'CairoBold',color:  Colors.black    ),softWrap: true,maxLines: 2,),
                              ),
                            ),

                          ],)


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
                          _showMyDialog();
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
