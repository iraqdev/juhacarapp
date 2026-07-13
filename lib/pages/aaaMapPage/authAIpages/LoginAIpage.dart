import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl_phone_number_field/intl_phone_number_field.dart';
import 'package:juhacar/FunServices/ConvertHindiFarsiToArabic.dart';
import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/pages/SkipSpace/SkipSplashintro.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/app_theme/app_design_tokens.dart';
import 'package:juhacar/widgets/shared_widgets/app_text_field.dart';
import 'package:juhacar/widgets/shared_widgets/note_text.dart';
import 'package:juhacar/widgets/shared_widgets/primary_button.dart';

class LoginAIPage extends StatefulWidget {
  @override
  _LoginAIPageState createState() => _LoginAIPageState();
}

class _LoginAIPageState extends State<LoginAIPage> {
  final FocusNode phoneFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  String selectedCountryCode = '+964';
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscurePassword = true;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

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
    passwordFocusNode.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppDesignTokens.pagePadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              ImageLinksConstant.logoforlogin,
              height: 75,
            ),
            const SizedBox(height: AppDesignTokens.spaceLg),
            Text(
              'ادخل رقم الهاتف وكلمة السر لتسجيل الدخول او إنشاء الحساب مباشرة.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: AppDesignTokens.textMd,
              ),
            ),
            const SizedBox(height: AppDesignTokens.spaceXl),
            const Text(
              'يرجى إدخال رقم جوالك',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: AppDesignTokens.textSm,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDesignTokens.spaceMd),
            Container(
              decoration: AppDesignTokens.glassSurface(context),
              padding: const EdgeInsets.all(AppDesignTokens.spaceMd),
              child: Column(
                children: [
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
                  const SizedBox(height: AppDesignTokens.spaceMd),
                  AppTextField(
                    focusNode: passwordFocusNode,
                    controller: passwordController,
                    labelText: 'كلمة السر',
                    obscureText: obscurePassword,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDesignTokens.spaceMd),
            const NoteText(
              text: 'ملاحظة: نضمن أمان معلوماتك الشخصية وخصوصيتك.',
            ),
            const SizedBox(height: AppDesignTokens.spaceXl),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _openForgotPasswordFlow,
                child: const Text(
                  'نسيت كلمة المرور؟',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: AppDesignTokens.spaceSm),
            PrimaryButton(
              title: 'التالي',
              loading: beginReg,
              onPressed: () => signupAI(context),
            ),
            const SizedBox(height: AppDesignTokens.spaceMd),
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
                          fontSize: AppDesignTokens.textLg,
                          color: Theme.of(context).colorScheme.primary,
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
    if (passwordController.text.trim().length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('كلمة السر يجب ان تكون 6 احرف او اكثر'),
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

    try {
      await loginStore.signInUser(
        context: context,
        email: num,
        password: passwordController.text.trim(),
        tokencap: _token,
      );
      setState(() {
        beginReg = false;
      });
    } catch (exp) {
      setState(() {
        beginReg = false;
      });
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

  Future<void> _openForgotPasswordFlow() async {
    final phoneCtrl = TextEditingController();
    final otpCtrl = TextEditingController();
    final newPassCtrl = TextEditingController();
    final confirmPassCtrl = TextEditingController();
    int step = 1;
    bool loading = false;
    String verificationId = '';
    String phoneE164 = '';
    int? resendToken;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setLocalState) {
            Future<void> sendOtp() async {
              final raw = replaceHindiToArabicNumber(phoneCtrl.text.trim());
              if (raw.length != 10 || raw.startsWith('0')) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ادخل رقم عراقي صحيح بصيغة 7XXXXXXXXX')),
                );
                return;
              }
              phoneE164 = '+964$raw';
              setLocalState(() => loading = true);
              await _firebaseAuth.verifyPhoneNumber(
                phoneNumber: phoneE164,
                timeout: const Duration(seconds: 90),
                forceResendingToken: resendToken,
                verificationCompleted: (PhoneAuthCredential credential) async {},
                verificationFailed: (FirebaseAuthException e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.message ?? 'فشل ارسال الرمز')),
                  );
                  setLocalState(() => loading = false);
                },
                codeSent: (String vid, int? token) {
                  verificationId = vid;
                  resendToken = token;
                  setLocalState(() {
                    step = 2;
                    loading = false;
                  });
                },
                codeAutoRetrievalTimeout: (String vid) {
                  verificationId = vid;
                },
              );
            }

            Future<void> verifyOtp() async {
              if (verificationId.isEmpty || otpCtrl.text.trim().length < 6) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ادخل رمز OTP صحيح')),
                );
                return;
              }
              setLocalState(() => loading = true);
              try {
                final credential = PhoneAuthProvider.credential(
                  verificationId: verificationId,
                  smsCode: otpCtrl.text.trim(),
                );
                final userCred = await _firebaseAuth.signInWithCredential(credential);
                final idToken = await userCred.user?.getIdToken(true) ?? '';
                if (idToken.isEmpty) {
                  throw Exception('فشل التحقق');
                }
                setLocalState(() {
                  step = 3;
                  loading = false;
                });
              } catch (e) {
                setLocalState(() => loading = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('الرمز غير صحيح: $e')),
                );
              }
            }

            Future<void> saveNewPassword() async {
              final p1 = newPassCtrl.text.trim();
              final p2 = confirmPassCtrl.text.trim();
              if (p1.length < 6) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('كلمة السر يجب ان تكون 6 احرف او اكثر')),
                );
                return;
              }
              if (p1 != p2) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تأكيد كلمة السر غير مطابق')),
                );
                return;
              }
              setLocalState(() => loading = true);
              try {
                final token = await _firebaseAuth.currentUser?.getIdToken(true) ?? '';
                final ok = await AuthService().resetPasswordByVerifiedPhoneToken(
                  context: context,
                  phoneIdToken: token,
                  newPassword: p1,
                );
                if (ok) {
                  await _firebaseAuth.signOut();
                  if (mounted) Navigator.of(ctx).pop();
                } else {
                  setLocalState(() => loading = false);
                }
              } catch (e) {
                setLocalState(() => loading = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.toString())),
                );
              }
            }

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'استرجاع كلمة المرور',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  if (step == 1) ...[
                    const Text('ادخل رقم الهاتف بدون صفر: 7XXXXXXXXX'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        prefixText: '+964 ',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: loading ? null : sendOtp,
                      child: loading
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('ارسال OTP'),
                    ),
                  ],
                  if (step == 2) ...[
                    Text('تم ارسال الرمز الى $phoneE164'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: otpCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintText: 'ادخل OTP',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: loading ? null : verifyOtp,
                      child: loading
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('تحقق من الرمز'),
                    ),
                  ],
                  if (step == 3) ...[
                    const Text('ادخل كلمة السر الجديدة'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: newPassCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(
                        hintText: 'كلمة السر الجديدة',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: confirmPassCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(
                        hintText: 'تأكيد كلمة السر',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: loading ? null : saveNewPassword,
                      child: loading
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('حفظ'),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}
