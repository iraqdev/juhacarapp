import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart' ;
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/pages/aaaMapPage/authPages/OptWithBlackCard.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'CartBlackEffectPagge.dart';
import 'package:juhacar/styles.dart';
 class WhatsAppLoginSignup extends StatefulWidget {
   const WhatsAppLoginSignup({Key? key}) : super(key: key);
 
   @override
   State<WhatsAppLoginSignup> createState() => _WhatsAppLoginSignupState();
 }
 
 class _WhatsAppLoginSignupState extends State<WhatsAppLoginSignup> {

   TextEditingController mobController = TextEditingController();
   TextEditingController passwordController = TextEditingController();
   bool obscureTextF = true;
   final FocusNode _nodeText1 = FocusNode();
   final FocusNode _nodeText2 = FocusNode();
   String mobRV="";
   String title=  "تسجيل";
   bool _isLoading=false;
   bool signupOrLogin=false;


   @override
   void initState() {
     super.initState();
     _isLoading=false;
     mobController.addListener(setMobVR );
   }
   void setMobVR(){

     setState(() {
       mobRV = mobController.text;
       // if(mobRV=='772228652' || mobRV=='7722286520' ||mobRV=='+9647722286520' ){
       //   signupOrLogin=true;
       // }else{
         signupOrLogin=false;
       // }
       // if(mobRV=='772228652' || mobRV=='7722286520' ||mobRV=='+9647722286520' ){
       //   title="دخول";
       // }else{
         title="انشاء";
       // }
     });





   }


   @override
   void dispose() {
     super.dispose();
   }

   final _formKey = GlobalKey<FormState>();
   KeyboardActionsConfig _buildConfig(BuildContext context) {
     return KeyboardActionsConfig(
       keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
       keyboardBarColor: Colors.grey[200],
       nextFocus: true,
       actions: [
         KeyboardActionsItem(
           focusNode: _nodeText1,
         ),
         KeyboardActionsItem(focusNode: _nodeText2,
             toolbarButtons: [
               (node) {
             return GestureDetector(
               onTap: () => node.unfocus(),
               child: Padding(
                 padding: EdgeInsets.all(8.0),
                 child: Icon(Icons.close),
               ),
             );
           }
         ]
         ),


       ],
     );
   }

  @override
  Widget build(BuildContext context) {
     return
         Scaffold(
           backgroundColor: Colors.white,
           body:KeyboardActions(
             config: _buildConfig(context),
             child: Container(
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
                           'يرجى ادخال رقم الواتس اب الخاص بك',
                           style: TextStyle(
                             color: Color(0xFF282828),
                             fontSize: 20,
                             fontFamily: 'Cairo',
                             fontWeight: FontWeight.w700,
                             height: 1.12,
                           ),
                         ),
                         SizedBox(height: 32,),
                      //text mob
                        Container(
                               // margin: const EdgeInsets.symmetric(
                               //     horizontal: 20, vertical: 5),
                               // constraints: const BoxConstraints(maxWidth: 400),
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.end,
                                 children: [
                                   const Padding(
                                       padding: EdgeInsets.symmetric(
                                           horizontal: 24,
                                           vertical: 8),
                                       child: Text.rich(
                                         TextSpan(
                                           children: [
                                             TextSpan(
                                               text: 'رقم الهاتف : ',
                                               style: TextStyle(
                                                 color: Colors.black,
                                                 fontSize: 16,
                                                 fontWeight: FontWeight.w500,
                                               ),
                                             ),
                                             TextSpan(
                                               text: '(يجب ان يكون مفعل عليه تطبيق الواتس اب)',
                                               style: TextStyle(
                                                 color: Color(0xFFF90000),
                                                 fontSize: 12,
                                                 fontWeight: FontWeight.w500,
                                               ),
                                             ),
                                           ],
                                         ),
                                         textAlign: TextAlign.right,
                                       )
                                   ),
                                   Padding(
                                     padding: const EdgeInsets.symmetric(
                                         horizontal: 24,
                                         vertical: 0),
                                     child: TextFormField(
                                       focusNode: _nodeText1,
                                       controller: mobController,
                                       inputFormatters: [
                                         FilteringTextInputFormatter
                                             .allow(
                                             RegExp(r'[0-9]|[٠-٩]')),
                                         FilteringTextInputFormatter
                                             .singleLineFormatter,

                                         //RegExp(
                                         //                                                                             r'(7)?[0-9]'
                                         //                                                                         )
                                       ],
                                       // clearButtonMode: OverlayVisibilityMode.editing,
                                       keyboardType: TextInputType.phone,
                                       maxLines: 1,
                                       maxLength: 10,

                                       style: const TextStyle(
                                         fontSize: 20.0,
                                         color: Colors.black,
                                         // fontFamily: 'FntAbbasBold'
                                       ),
                                       onSaved: (String? val) {},
                                       validator: (val) =>
                                           validateMobIraq(val!),
                                       onChanged: (val) {
                                         String tmp =
                                         replaceHindiToArabicNumber(
                                             val);
                                         print(tmp);
                                         //mobController.text=String.fromCharCodes(tmp.runes.toList().reversed);//tmp.toString().;
                                       },
                                       decoration: InputDecoration(
                                         // placeholder: 'yourmail@email.com',
                                         // placeholderStyle: TextStyle(
                                         //   color: Colors.black.withOpacity(0.2),
                                         // ),
                                         prefixText:   "+964",
                                         prefixStyle: TextStyle(
                                             fontSize: 18,
                                             color: Colors.black,
                                             fontWeight:
                                             FontWeight.bold),

                                         suffixIcon: Padding(
                                           padding: const EdgeInsets.all(8.0),
                                           child: Image.asset(
                                             'assets/images/w3.png',
                                             height: 44,
                                             width: 44,
                                           ),
                                         ),
                                         hintText: '7XXXXXXXXX',
                                         hintStyle: TextStyle(
                                             fontSize: 18.0,
                                             color: Colors.grey),
                                         filled: true,

                                         fillColor: Styles.defaultGreyColor
                                             .withOpacity(0.2),
                                         labelStyle: TextStyle(fontSize: 12),
                                         contentPadding:
                                         EdgeInsets.only(left: 30),
                                         enabledBorder: OutlineInputBorder(
                                           borderSide: BorderSide(
                                             color: Colors.grey,
                                           ),
                                           borderRadius:
                                           BorderRadius.circular(15),
                                         ),
                                         focusedBorder: OutlineInputBorder(
                                           borderSide: BorderSide(
                                             color: Colors.grey
                                           ),
                                           borderRadius:
                                           BorderRadius.circular(15),
                                         ),

                                       ),
                                     ),
                                   ),
                                 ],
                               )),
                       //text password login
                       // if(mobRV=='772228652' || mobRV=='7722286520' ||mobRV=='+9647722286520' )
                       //  Container(
                       //
                       //         child: Column(
                       //           crossAxisAlignment: CrossAxisAlignment.end,
                       //           children: [
                       //             const Padding(
                       //               padding: EdgeInsets.symmetric(
                       //                   horizontal: 24,
                       //                   vertical: 8),
                       //               child: Padding(
                       //                 padding: EdgeInsets.symmetric(vertical: 8.0),
                       //                 child: Text(
                       //                   'كلمة المرور',
                       //                   textAlign: TextAlign.right,
                       //                   style: TextStyle(
                       //                     color: Colors.black,
                       //                     fontSize: 16,
                       //                     fontWeight: FontWeight.w500,
                       //                   ),
                       //                 ),
                       //               ),
                       //             ),
                       //             Padding(
                       //               padding: const EdgeInsets.symmetric(
                       //                   horizontal: 24,
                       //                   vertical: 0),
                       //               child: TextFormField(
                       //                 controller: passwordController,
                       //                 // clearButtonMode: OverlayVisibilityMode.editing,
                       //                 keyboardType:
                       //                 TextInputType.visiblePassword,
                       //                 obscureText: obscureTextF,
                       //                 textInputAction: TextInputAction.done,
                       //                 validator: (val) =>  validatePassword(val!),
                       //                 onFieldSubmitted: (String? val) {
                       //                   loginPro(context);
                       //                 },
                       //                 style: TextStyle(
                       //                   fontSize: 20.0,
                       //                   color: Colors.black,
                       //                   // fontFamily: 'FntAbbasBold'),
                       //                 ),
                       //                 maxLines: 1,
                       //                 decoration: InputDecoration(
                       //                   hintText: 'كلمة السر',
                       //                   hintStyle: TextStyle(
                       //                       fontSize: 18.0,
                       //                       color: Colors.grey),
                       //                   suffixIcon: InkWell(
                       //                     onTap: () => {
                       //                       setState(() {
                       //                         obscureTextF = !obscureTextF;
                       //                       })
                       //                     },
                       //                     child: Padding(
                       //                       padding: const EdgeInsets.all(8.0),
                       //                       child: Icon(
                       //                         obscureTextF == true
                       //                             ? Icons
                       //                             .visibility_off_outlined
                       //                             : Icons.visibility_outlined,
                       //                         color:
                       //                         MyColors.primaryColorLight,
                       //                         size: 50,
                       //                       ),
                       //                     ),
                       //                   ),
                       //                   filled: true,
                       //                   fillColor: Styles.defaultGreyColor
                       //                       .withOpacity(0.2),
                       //                   labelStyle: TextStyle(fontSize: 12),
                       //                   contentPadding:
                       //                   EdgeInsets.only(left: 30),
                       //                   enabledBorder: OutlineInputBorder(
                       //                     borderSide: BorderSide(
                       //                       color: Colors.grey,
                       //                     ),
                       //                     borderRadius:
                       //                     BorderRadius.circular(15),
                       //                   ),
                       //                   focusedBorder: OutlineInputBorder(
                       //                     borderSide: BorderSide(
                       //                         color: Colors.grey
                       //                     ),
                       //                     borderRadius:
                       //                     BorderRadius.circular(15),
                       //                   ),
                       //                 ),
                       //               ),
                       //             ),
                       //             Padding(
                       //               padding: const EdgeInsets.symmetric(
                       //                   horizontal: 24+15,vertical: 10),
                       //               child: Row(
                       //                 mainAxisAlignment: MainAxisAlignment.start,
                       //                 children: [
                       //                   InkWell(
                       //                     onTap: (){
                       //                       // pageController.animateToPage(2,
                       //                       //     duration: Duration(seconds: 1),
                       //                       //     curve: Curves.easeIn);
                       //                       // setState(() {
                       //                       //   page = 2;
                       //                       // });
                       //                     },
                       //                     child:  SizedBox(
                       //                       width: 150,
                       //                       height: 45,
                       //                       child:
                       //                       Text(
                       //                         'نسيت كلمة المرور؟',
                       //                         style: TextStyle(
                       //                           color: Styles.defaultDarktGreyColor,
                       //                           fontSize: 14,
                       //                           //fontWeight: FontWeight.,
                       //                         ),
                       //                       ),
                       //                     ),
                       //                   ),
                       //                 ],),
                       //             )
                       //           ],
                       //         )),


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
                                 focusNode: _nodeText2,
                                 // autofocus:true,
                                 onPressed: _isLoading
                                     ? null // Disable button while loading
                                     : () {
                                   siginupPro(context);
                                 },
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
                                     child:_isLoading // Show loader or text
                                         ? CircularProgressIndicator(
                                       color: Colors.white,
                                     )
                                         :Row(
                                       mainAxisAlignment: MainAxisAlignment.center,
                                       children: [
                                         Padding(
                                           padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                           child: Text(
                                             title
                                            ,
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
   String? validatePassword(String val) {
     print('valid');
     if (val.isEmpty) {
       return "لم تكتب كلمة السر";
     }
     if (val.length < 6) {
       return "يجب ان لا يقل طولها عن ٦";
     }

     return null;
   }

   loginPro(BuildContext context) async {
     print('login');
     if (_formKey.currentState!.validate()) {

       print(mobController.text[0]);
       print(mobController.text[mobController.text.trim().length-1]);

       // mobController.text = mobController.text.trim()[0]=="0"?mobController.text.trim().substring(1,mobController.text.trim().length-1):mobController.text.trim();
       //
       // print( mobController.text);
       //   if (isnumberorEmail == 1 && mobController.text.trim().length == 10) {
           mobController.text =  "+964" + replaceHindiToArabicNumber(mobController.text.trim());
         // }
         print( mobController.text);
         String _token = 'anything';//await GRecaptchaV3.execute('submit') ?? '';

       // Navigator.of(context).push(MaterialPageRoute(builder: (context) {
       //   return LoginOtpScreen(MobNum: mobController.text);
       // }));

         AuthService loginStore = AuthService();
         loginStore.signInUser(
             context: context,
             email: mobController.text.trim(),
             password: passwordController.text.trim(),
             tokencap: _token);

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

   siginupPro(BuildContext context) async {
     // print('maskFormatter.getUnmaskedText()');
     // // print(maskFormatter.getUnmaskedText());
     print('signup');
     // String num =  replaceHindiToArabicNumber(mobController.text.trim());
     // print(num);
     if ( _formKey.currentState!.validate() ) {
       print('_formKey');
       setState(() {
         _isLoading = true; // Show loader
       });
       // bool _isNotABot = await RecaptchaService.isNotABot();
       //
       // if (_isNotABot) {
       // _registrationFormKey.currentState!.save();

       // return await showDialog(
       //     barrierDismissible: true,
       //     context: context,
       //     builder: (context) => const InfoDialog(
       //       title: 'Congratulations!',
       //       message: 'You are a human.',
       //     ));
       String _token = 'anything';// await GRecaptchaV3.execute('submit') ?? '';
       AuthService loginStore =new AuthService();
       String num = "+964" + replaceHindiToArabicNumber(mobController.text.trim());
       print(num);
       // if(mounted){}
       try {
         String idR = await loginStore.signUpUser(
           context: context,
           MobNum: num,
           name: num,
           email: num,
           password: num,
         );
         if (idR.isNotEmpty) {
           Navigator.of(context).push(MaterialPageRoute(
             builder: (context) => LoginOtpScreen(MobNum: num, id: idR),
           ));
         }
       } finally {
         setState(() {
           _isLoading = false; // Hide loader after completion
         });
       }


     } else {
       //loginStore.loginScaffoldKey.currentState!.showSnackBar(SnackBar(
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
         behavior: SnackBarBehavior.floating,
         backgroundColor: Colors.red,
         content: Text(
           'please enter a phone number',//AppLocalizations.of(context)!.pleaseenteraphonenumber,
           style: TextStyle(color: Colors.white),
         ),
       ));
     }
   }
}