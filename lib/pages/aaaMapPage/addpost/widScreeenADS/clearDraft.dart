/*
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
    // restartableTimer.cancel();
    UpdateISStop();

    PriceValFromCore = coreMainModelFormData.PriceVal!.toInt().toString();
    PriceValFromCore +=value;
    coreMainModelFormData.PriceVal =double.parse( int.parse(PriceValFromCore).toString());
    _CorePrice.text = coreMainModelFormData.PriceVal.toString();
    setState(() {

      if(PriceValFromCore.length<9){
        int lenSZ = PriceValFromCore.length;
        int c = 9-lenSZ;
        PriceValFromCore  = FunFun.repeateInsertCharAt("", c, "0")+PriceValFromCore;
        print(PriceValFromCore);
      } else{
        PriceValFromCore=PriceValFromCore;
      }
    });


  }


  void _showBotomPrice() {
    showModalBottomSheet(
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      context: context,
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.8,
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 5),
                width: 30,
                height: 5,
                decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width:
                    MediaQuery.of(context).size.width * 0.10,
                  ),
                  const Text(
                    "السعر",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon:
                      const Icon(Icons.arrow_forward_rounded))
                ],
              ),
              const Divider(
                thickness: 1,
              ),
              const SizedBox(
                height: 32,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children:<Widget>[Padding(
                  padding: const EdgeInsets.all(8.0),
                  child:
                  Column(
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
                         // Center(child: Text(FunFun.convertNumberToArabic(PriceValFromCore), key: ValueKey<String>(FunFun.convertNumberToArabic(PriceValFromCore)),))
              Center(
                child:
                isType==true?
                AnimatedTextKit(
                  animatedTexts: [
                    TypewriterAnimatedText(
                      FunFun.convertNumberToArabic(PriceValFromCore),
                      textStyle: const TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                      ),
                      speed: const Duration(milliseconds: 100),
                    ),
                  ],


                  repeatForever: true,
                  pause: const Duration(milliseconds: 200),
                  displayFullTextOnTap: true,
                  stopPauseOnTap: false,
                ):
                Text(
                  FunFun.convertNumberToArabic(PriceValFromCore),
                  style: const TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                  ),
                )
                ,
              )

                      ),

                      Directionality(
                          textDirection: TextDirection.ltr,
                          child: NumericKeyboard(
                            onKeyboardTap: _onKeyboardTap,
                            textColor: MyColors.primaryColorLight,

                            rightIcon: const Icon(Icons.arrow_circle_right,color: MyColors.primaryColorLight,size: 32,),

                            rightButtonFn: () {

                              PriceValFromCore = coreMainModelFormData.PriceVal!.toInt().toString();
                              String modifiedString = '';
                              print(PriceValFromCore);
                              if (PriceValFromCore.isNotEmpty) {
                                modifiedString = PriceValFromCore.substring(0,PriceValFromCore.length-1);
                              }
                              print(modifiedString);
                              PriceValFromCore = modifiedString;
                              coreMainModelFormData.PriceVal =double.parse( int.parse(PriceValFromCore).toString());
                              _CorePrice.text = coreMainModelFormData.PriceVal.toString();
                              setState(() {

                                if(PriceValFromCore.length<9){
                                  int lenSZ = PriceValFromCore.length;
                                  int c = 9-lenSZ;
                                  PriceValFromCore = FunFun.repeateInsertCharAt("", c, "0") + PriceValFromCore;
                                  print(PriceValFromCore);
                                } else{
                                  PriceValFromCore=PriceValFromCore;
                                }
                              });
                            },
                          )),
                      ElevatedButton(

                        onPressed: (){
                          setState(() {});
                          Navigator.pop(context);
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
                )] ,
              ),
              Container(
                height: MediaQuery.of(context).size.height * 0.4,
              ),
            ],
          ),
        );
      },
      isScrollControlled: true,
    );
  }
 */