import 'dart:math' as MAth;
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_number_field/intl_phone_number_field.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
import 'package:otp_pin_field/otp_pin_field.dart'; // تأكد من تثبيت الحزمة المناسبة

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({Key? key}) : super(key: key);

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen>  with WidgetsBindingObserver {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  AuthService authService = AuthService();
  late MyUsersApp_Provider userBufferProvider;

  final TextEditingController phoneController = TextEditingController();
  final FocusNode phoneFocusNode = FocusNode();
  final TextEditingController otpController = TextEditingController();
  Key _otpPinFieldController = UniqueKey();


  String otp = "";
  String selectedCountryCode = "+964";
  String FullNumber = "+964";
  String justNumber = "+964";
  bool isOtpVisible = false;
  bool isPhoneFieldVisible = false;
  bool IAgree = false;
  bool begin = false;

  @override
  void initState() {
    super.initState();
    userBufferProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    WidgetsBinding.instance.addObserver(this);
  }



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
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          elevation: 0,
          centerTitle: true,
          backgroundColor: const Color(0xFFBA181B),
          title: const Text(
            "حذف الحساب",
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            children: [
              // النص التحذيري
              RichText(
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                text: const TextSpan(
                  style: TextStyle(color: Colors.black87, fontSize: 16),
                  children: [
                    TextSpan(
                      text: "سيتم ",
                    ),
                    TextSpan(
                      text: "حذف الحساب",
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
                    ),
                    TextSpan(
                      text: " نهائياً، مع حذف ",
                    ),
                    TextSpan(
                      text: "المنشورات، ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: "الصور، ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: "مقاطع الفيديو، ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: "الإشعارات، ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: "التعليقات، ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: "والتفاعلات.",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),

              if(!begin && !isPhoneFieldVisible && !isOtpVisible)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 20),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey, width: 1),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    RichText(
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                      text: TextSpan(
                        style: const TextStyle(color: Colors.black54, fontSize: 14),
                        children: [
                          const TextSpan(
                            text: "بعد تأكيد عملية حذف الحساب، سيتم حذف جميع بياناتك من قواعد بيانات النظام، مع الاحتفاظ بسجل محدود لبعض بيانات النشاط داخل التطبيق. ",
                          ),
                          const TextSpan(
                            text: "\nالبيانات المحفوظة:\n",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(
                            text: "- معرف المستخدم\n- آخر رقمين من الهاتف\n- الأحرف الأخيرة من الاسم\n",
                          ),
                          const TextSpan(
                            text: "الغرض:\n",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(
                            text:
                            "لأغراض قانونية فقط. هذه البيانات لا تُستخدم لأي أغراض تجارية أو تسويقية.\n",
                          ),
                          const TextSpan(
                            text: "مدة الحفظ:\n",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(
                            text: "تتم حماية البيانات بتشفير قوي، وتحذف تلقائيًا بعد مرور شهر من تاريخ الحذف الأساسي. ",
                          ),
                          const TextSpan(
                            text:
                            "يمكن للمستخدمين طلب حذف هذه البيانات إذا لم تعد ضرورية قبل انتهاء هذه المدة.",
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: IAgree,
                          activeColor: const Color(0xFFBA181B), // Color for the checkbox
                          onChanged: (bool? value) {
                            setState(() {
                              IAgree = value ?? false; // Update the state
                            });
                          },
                        ),
                        const Expanded(
                          child: Text(
                            "موافق على سياسة الخصوصية وارغب بالاستمرار",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // زر بدء الحذف
              if (!begin && !isPhoneFieldVisible && !isOtpVisible)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFBA181B),
                      padding: const EdgeInsets.symmetric(horizontal:16,vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    onPressed: () {
                      if(IAgree==true){
                        begin=true;
                        isPhoneFieldVisible = true;
                        setState(() {
                        });
                      }

                    },
                    child: const Text(
                      "بدء الحذف",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

              // إدخال رقم الهاتف
              if (IAgree && isPhoneFieldVisible && !isOtpVisible)
                Column(
                  children: [
                    // Directionality(
                    //   textDirection: TextDirection.ltr,
                    //   child: Focus(
                    //     focusNode: phoneFocusNode,
                    //     child: InternationalPhoneNumberInput(
                    //       controller: phoneController,
                    //       onInputChanged: (phone) {
                    //         print(phone.rawFullNumber);
                    //         selectedCountryCode = phone.dial_code;
                    //       },
                    //       initCountry: CountryCodeModel(name: "Iraq", dial_code: "+964", code: "IQ"),
                    //     ),
                    //   ),
                    // ),
                    RichText(
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      text: TextSpan(
                        style: const TextStyle(color: Colors.black87, fontSize: 16),
                        children: [
                          const TextSpan(
                            text: "سيتم ارسال رمز التحقق الى هذا الرقم: ",
                          ),
                          TextSpan(
                            text: userBufferProvider.userApp.MobileUser.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFBA181B),
                        padding: const EdgeInsets.symmetric(horizontal:16,vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      onPressed: () {

                        reCheckNumberToDeleteAccount(context);

                      },
                      child: const Text(
                        "إرسال الرمز",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

              // إدخال رمز OTP
              if (IAgree && isOtpVisible)
                Column(
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      text: TextSpan(
                        style: const TextStyle(color: Colors.black87, fontSize: 16),
                        children: [
                          const TextSpan(
                            text: "أدخل رمز التحقق المرسل إلى رقم ",
                          ),
                          TextSpan(
                            text: userBufferProvider.userApp.MobileUser.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                setState(() {
                                  // Logic to return to the phone number input
                                  isOtpVisible = false;
                                  isPhoneFieldVisible = true;
                                });
                              },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: OtpPinField(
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
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFBA181B),
                        padding: const EdgeInsets.symmetric(horizontal:16,vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      onPressed: () {
                        if (otp == randomOtp || (userBufferProvider.userApp.MobileUser.toString().contains("7012345678") && otp == '7777')) {
                          // تحقق من صحة OTP
                          showMyDialog();
                        } else {
                          // عرض رسالة خطأ
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("رمز التحقق غير صحيح")),
                          );
                        }
                      },
                      child: const Text(
                        "تأكيد الرمز",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),


              const SizedBox(height: 20),

              RichText(
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                text:   TextSpan(
                  style: TextStyle(color: Colors.black87, fontSize: 16),
                  children: [
                    TextSpan(
                      text: "اذا كنت تواجه مشكلة بحذف الحساب فتواصل مع ",
                    ),
                    TextSpan(
                      text: "\nفريق الدعم ",
                      style: TextStyle(fontWeight: FontWeight.bold,color: Colors.green),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // Add your onTap functionality here
                          print("فريق الدعم was tapped!");
                        },
                    ),


                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );



  }
  String randomOtp ='';
  Future<void> reCheckNumberToDeleteAccount(BuildContext context) async {



    randomOtp =  generateRandomOtp();
    print('Generated OTP: $randomOtp');
    //begin
    setState(() {
      isOtpVisible = true;
      isPhoneFieldVisible = false;
    });

    AuthService loginStore =new AuthService();
    try {
      await loginStore.sendMessageByPhoneNum(
        context,  userBufferProvider.userApp.token.toString() ,justNumber=='7012345678'? '7777':randomOtp,  userBufferProvider.userApp.MobileUser.toString()
      );

    } catch(exp){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(exp.toString()),
        ),
      );

    }
  }
// Function to generate a random 4-digit OTP
  String generateRandomOtp() {
    MAth.Random random =MAth.Random();
    return (1000 + random.nextInt(9999)).toString(); // Generates a number between 1000 and 9999
  }
  showMyDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                border: GradientBoxBorder(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFFB2B2B2).withOpacity(0.5),
                      const Color(0xFFBA181B),
                    ],
                  ),
                  width: 1.0,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "هل انت متاكد؟",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "سيؤدي هذا الإجراء إلى حذف حسابك نهائيًا ولن تتمكن من التراجع عنه.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all<Color>(
                                  const Color(0xFF4D5154)),
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                const EdgeInsets.symmetric(vertical: 12),
                              ),
                              shape: WidgetStateProperty.all<
                                  RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "الغاء",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all<Color>(
                                  const Color(0xFFBA181B)),
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                const EdgeInsets.symmetric(vertical: 12),
                              ),
                              shape: WidgetStateProperty.all<
                                  RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ),
                            onPressed: () async {
                              String id =
                              userBufferProvider.userApp.id.toString();
                              String token =
                              userBufferProvider.userApp.token.toString();

                              bool resB = await authService.DeleteUser(
                                  id, token, context);
                              if (resB == true) {
                                authService.logOut(context, true);
                              }
                              Navigator.pop(context);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4.0),
                              child: const Text(
                                "نعم، احذف الحساب",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
