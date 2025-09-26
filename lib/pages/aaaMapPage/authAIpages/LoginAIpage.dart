import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_number_field/intl_phone_number_field.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/pages/SkipSpace/SkipSplashintro.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

import 'OptAIWithBlackCard.dart';

class LoginAIPage extends StatefulWidget {
  @override
  _LoginAIPageState createState() => _LoginAIPageState();
}

class _LoginAIPageState extends State<LoginAIPage> {
  final FocusNode phoneFocusNode = FocusNode();
  String selectedCountryCode = '+964';
  final TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      phoneFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    phoneFocusNode.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              ImageLinksConstant.logoforlogin,
              height: 75,
            ),
            SizedBox(height: 24),
            Text(
              'للوصول إلى حسابك، يرجى إدخال رقم هاتفك وسنرسل لك رمز تأكيد سريع.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 32),
            Text(
              'يرجى إدخال رقم جوالك',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Focus(
              focusNode: phoneFocusNode,
              child: InternationalPhoneNumberInput(
                controller: phoneController,
                onInputChanged: (phone) {
                  print(phone.rawFullNumber);
                  selectedCountryCode = phone.dial_code;
                },
                initCountry: CountryCodeModel(
                    name: "Iraq", dial_code: "+964", code: "IQ"),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'ملاحظة: نضمن أمان معلوماتك الشخصية وخصوصيتك.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => beginReg == false ? signupAI(context) : null,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
                backgroundColor: Colors.blue,
              ),
              child: beginReg == true
                  ? CircularProgressIndicator()
                  : Text(
                      'التالي',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
            ),
            SizedBox(height: 16),
            // ElevatedButton(
            //   onPressed: () =>gotoSkip() ,
            //
            //   style: ElevatedButton.styleFrom(
            //     minimumSize: Size(double.infinity, 48),
            //     backgroundColor: Colors.green,
            //   ),
            //   child:
            //   beginReg==true?
            //   CircularProgressIndicator()
            //       :
            //   Text(
            //     'Skip',
            //     style: TextStyle(
            //       fontSize: 18,
            //       color: Colors.white,
            //     ),
            //   ),
            // ),
            GestureDetector(
              onTap: () => gotoSkip(),
              child: Container(
                child: beginReg == true
                    ? SizedBox.shrink()
                    : Text(
                        'تخطي',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.blue,
                        ),
                      ),
              ),
            )
          ],
        ),
      ),
    );
  }

  bool beginReg = false;
  Future<void> signupAI(BuildContext context) async {
    setState(() {
      beginReg = true;
    });
    String phoneNumbertmp = phoneController.text;
    String phoneNumber = replaceHindiToArabicNumber(phoneNumbertmp);
    if (phoneNumber.startsWith('0')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('لا يبدا بصفر'),
        ),
      );
      setState(() {
        beginReg = false;
      });
      return;
    }
    if (selectedCountryCode == '+964' && phoneNumber.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('الرجاء إدخال رقم هاتف صالح'),
        ),
      );
      setState(() {
        beginReg = false;
      });
      return;
    }

    print('Phone Number: $selectedCountryCode$phoneNumber');
    // Handle the next button action here

    if (phoneNumber.length < 7 || phoneNumber.length > 12) {
      print('Error: Phone number must be between 7 and 12 digits');
      setState(() {
        beginReg = false;
      });
      return;
    }
    print('Phone Number: $selectedCountryCode$phoneNumber');
    String _token = 'anything'; // await GRecaptchaV3.execute('submit') ?? '';
    AuthService loginStore = new AuthService();
    String num = selectedCountryCode +
        phoneNumber; //replaceHindiToArabicNumber(phoneNumber);

    String last4Digits = num.substring(num.length - 4);
    try {
      String idR = await loginStore.signUpUser(
        context: context,
        MobNum: num,
        name: 'user_${last4Digits}',
        email: num,
        password: num,
      );
      if (idR.isNotEmpty) {
        setState(() {
          beginReg = false;
        });
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => OptAIWithBlackCard(MobNum: num, id: idR),
        ));
      }
    } catch (exp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(exp.toString()),
        ),
      );
    }
  }

  gotoSkip() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => SkipSplashIntro()),
    );
    // Navigator.of(context).pushNamedAndRemoveUntil('/SkipHomeScreenPage', (route) => false);
    //SkipHomeScreenPage
    //Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }
}
