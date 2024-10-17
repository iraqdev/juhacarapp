import 'dart:async';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/pages/aaaMapPage/authPages/CartBlackEffectPagge.dart';
import 'package:otp_pin_field/otp_pin_field.dart';
class OptAIWithBlackCard extends StatefulWidget {
  final String MobNum;
  final String id;
  const OptAIWithBlackCard({Key? key,
    required this.MobNum,
    required this.id
  }) : super(key: key);

  @override
  State<OptAIWithBlackCard> createState() => _OptAIWithBlackCardState();
}

class _OptAIWithBlackCardState extends State<OptAIWithBlackCard> with WidgetsBindingObserver {

  // final _otpPinFieldController = GlobalKey<OtpPinFieldState>();


  late Timer _timer;
  bool _isLoading = false; // Add loading state
  Key _otpPinFieldController = UniqueKey();





  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // _timer = Timer.periodic(const Duration(seconds: 1), Provider.of<OTPProvider>(context,listen: false).onTimerTick);
    _isLoading = false;
    WidgetsBinding.instance.addObserver(this);
  }


  String otp="";



  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // When app is resumed, force rebuild the OTP field
      setState(() {
        _otpPinFieldController = UniqueKey();
      });
    }
  }

  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        backgroundColor: Colors.white,
        body:Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: Colors.white,
          child:
          SingleChildScrollView(
            child: Column(children: [
              SizedBox(height: 56,),
              Container(
                  width: 394,
                  height: 220,
                  decoration: ShapeDecoration(
                    color: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    shadows: [
                      BoxShadow(
                        color: Color(0x19000000),
                        blurRadius: 24,
                        offset: Offset(1, 6),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child:
                  Stack(
                    children: [
                      CartBlackEffectPage(),
                      Center(child: Image.asset("assets/juhacarimg/whitejuhacar.png"),),
                    ],
                  )


              ),
              SizedBox(height: 8,),
              Form(
                key: _formKey,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height-272,

                  child:
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(height: 32,),
                      Text(
                        'ادخل الرمز المرسل الى الرقم  ',
                        style: TextStyle(
                          color: Color(0xFF282828),
                          fontSize: 20,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w700,
                          height: 1.12,
                        ),
                      ),
                      SizedBox(height: 8,),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child:
                        InkWell(
                          onTap: (){
                            Navigator.of(context).pop();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.MobNum,
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Color(0xFF606060),
                                  fontSize: 20,
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w600,
                                  height: 1.12,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.edit),
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 8,),
                      OtpPinField(
                          key: _otpPinFieldController,   /// to clear the Otp pin Controller
                          onSubmit: (text) {
                            /// return the entered pin
                            otp=text;
                          },
                          onChange: (text) {
                            /// return the entered pin
                          },



                          fieldWidth: 50,
                          fieldHeight: 50,
                          showDefaultKeyboard: true,
                          /// to decorate your Otp_Pin_Field
                          otpPinFieldStyle: const OtpPinFieldStyle(
                              fieldBorderRadius: 20,

                              fieldPadding: 20,
                              // border color for inactive/unfocused Otp_Pin_Field
                              defaultFieldBorderColor:Color(0xFFB2B3B4),
                              // border color for active/focused Otp_Pin_Field
                              activeFieldBorderColor: Color(0xFF0C2D48),

                              /// Background Color for inactive/unfocused Otp_Pin_Field
                              defaultFieldBackgroundColor:  Colors.transparent,
                              activeFieldBackgroundColor: Colors.transparent

                              ,textStyle: TextStyle(color: Color(0xFF0C2D48),fontSize: 24)
                            /// Background Color for active/focused Otp_Pin_Field
                          ),
                          maxLength: 4,

                          /// no of pin field
                          showCursor: true,

                          /// bool to show cursor in pin field or not
                          cursorColor: Colors.transparent,

                          /// to choose cursor color


                          showCustomKeyboard: false,

                          ///bool which manage to show custom keyboard
                          // customKeyboard: Container(),  /// Widget which help you to show your own custom keyboard in place if default custom keyboard
                          // showDefaultKeyboard: true,  ///bool which manage to show default OS keyboard
                          cursorWidth: 3,

                          /// to select cursor width
                          mainAxisAlignment: MainAxisAlignment.center,

                          /// place otp pin field according to yourselft

                          /// predefine decorate of pinField use  OtpPinFieldDecoration.defaultPinBoxDecoration||OtpPinFieldDecoration.underlinedPinBoxDecoration||OtpPinFieldDecoration.roundedPinBoxDecoration
                          ///use OtpPinFieldDecoration.custom  (by using this you can make Otp_Pin_Field according to yourself like you can give fieldBorderRadius,fieldBorderWidth and etc things)
                          otpPinFieldDecoration:
                          OtpPinFieldDecoration.defaultPinBoxDecoration),
                      SizedBox(height: 8,),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child:
                        InkWell(
                          onTap: () async{
                            AuthService loginStore =new AuthService();
                            String idR ='';
                            idR = await  loginStore.signUpUser(
                              context:context,
                              MobNum:widget.MobNum,
                              name:widget.MobNum,
                              email:widget.MobNum,
                              password:widget.MobNum,
                              //    tokencap: _token
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'اعادة ارسال الرمز',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Color(0xFF606060),
                                  fontSize: 20,
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w600,
                                  height: 1.12,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.refresh),
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child:
                        SizedBox(
                          height: 56,


                        ),
                      ),
                      //login button
                      Container(
                          width: 366,
                          height: 48,
                          child:
                          // getDeviceInfo == false
                          //     ?

                          ElevatedButton(
                            // autofocus:true,
                            onPressed:  _isLoading ? null : () => loginPro(context),
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor:Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(15),
                              ),
                            ),
                            child:
                            SizedBox(
                                width: double.infinity,
                                height: 72,
                                child:
                                _isLoading
                                    ? Center(child: SizedBox(width:35, child: CircularProgressIndicator(color: Colors.white)))
                                    :
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                      child: Text(
                                        "تسجيل",
                                        style:TextStyle(fontSize: 24,color: Colors.white,),
                                      ),
                                    ),

                                    Image.asset("assets/toolsbi/personsigin.png",height: 20,width: 20,)
                                  ],
                                )
                            ),
                          )

                        // : CircularProgressIndicator(),
                      ),
                      SizedBox(height: 64,),
                    ],)
                  ,
                ),
              )
            ],),
          ),
        ),
      );
  }


  int isnumberorEmail = 0;
  String? validateEmail(String val) {
    print('valid');

    if (val.trim().isEmpty) {
      return "لم تدخل شياءً";
    }
    if (val.trim().length < 5) {
      return "القيمة غير صالحة";
    }
    isnumberorEmail = 2;
    String tmp = replaceHindiToArabicNumber(val.trim().replaceFirst("+", ""));
    if (isNumeric(tmp)) {
      isnumberorEmail = 1;
      print(tmp);
      if (tmp[0] == "0") {
        // return "صيغة الرقم +9647XXXXXXXXX او 7XXXXXXXXX";
        return "لا تبدأ بالرقم صفر";
      }
      if (tmp.length < 10) {
        // return "صيغة الرقم +9647XXXXXXXXX او 7XXXXXXXXX";
        return "الرقم غير كامل";
      }
      if (tmp.length > 10 && tmp.length != 13) {
        // return "صيغة الرقم +9647XXXXXXXXX او 7XXXXXXXXX";
        return "الرقم غير كامل";
      }
      if (tmp.length > 13) {
        // return "صيغة الرقم +9647XXXXXXXXX او 7XXXXXXXXX";
        return "الرقم غير صحيح";
      }
    } else if (!EmailValidator.validate(val.trim(), true)) {
      return "البريد الالكتروني غير صحيح ";
    }
    return null;
  }
  String? validateMobIraq(String val) {
    print('valid');

    if (val.isEmpty) {
      return "لم تدخل شياءً";
    }
    String tmp = replaceHindiToArabicNumber(val);
    print(tmp);
    if (tmp.length < 10) {
      return "الرقم غير كامل";
    }
    if (tmp.length > 10) {
      return "الرقم غير صحيح";
    }
    if (tmp[0] == "0") {
      return "لا تبدأ بالرقم صفر";
    }
    if (!isNumeric(tmp)) {
      return "يجب ادخال رقم";
    }
    return null;
  }

  bool isNumeric(String? s) {
    if (s == null) {
      return false;
    }
    return int.tryParse(s) != null;
  }


  loginPro(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true; // Start loading
      });

      try {
        AuthService loginStore = AuthService();
        await  loginStore.myverifySignup(
          context: context,
          userId: widget.id.trim(),
          uniqueString: otp.trim(),
          tokencap: "",
        );
      } finally {
        setState(() {
          _isLoading = false; // Stop loading after completion
        });
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.red,
        content: Text(
          'يوجد خطاء بالادخالات',
          style: TextStyle(color: Colors.white),
        ),
      ));
    }
  }
}