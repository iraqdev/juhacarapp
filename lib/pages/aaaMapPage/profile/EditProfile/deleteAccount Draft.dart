// import 'dart:ui';
//
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:juhacar/MyToFromServer/auth_service.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:gradient_borders/box_borders/gradient_box_border.dart';
// import 'package:provider/provider.dart';
//
// class DeleteAccountScreen extends StatefulWidget {
//   const DeleteAccountScreen({Key? key}) : super(key: key);
//
//   @override
//   State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
// }
//
// class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   AuthService authService = AuthService();
//   late MyUsersApp_Provider userBufferProvider;
//
//   @override
//   void initState() {
//     super.initState();
//     userBufferProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         key: _scaffoldKey,
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           leading: IconButton(onPressed: (){
//             Navigator.of(context).pop();
//           }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
//           elevation: 0,
//           centerTitle: true,
//           backgroundColor: const Color(0xFFBA181B),
//           title: const Text(
//             "حذف الحساب",
//             style: TextStyle(
//                 color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24),
//           ),
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
//           child: Column(
//             children: [
//               RichText(
//                 textAlign: TextAlign.center,
//                 textDirection: TextDirection.rtl,
//                 text: const TextSpan(
//                   style: TextStyle(color: Colors.black87, fontSize: 16),
//                   children: [
//                     TextSpan(
//                       text: "سيتم ",
//                     ),
//                     TextSpan(
//                       text: "حذف الحساب",
//                       style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red),
//                     ),
//                     TextSpan(
//                       text: " نهائياً، مع حذف ",
//                     ),
//                     TextSpan(
//                       text: "المنشورات، ",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     TextSpan(
//                       text: "الصور، ",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     TextSpan(
//                       text: "مقاطع الفيديو، ",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     TextSpan(
//                       text: "الإشعارات، ",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     TextSpan(
//                       text: "التعليقات، ",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     TextSpan(
//                       text: "والتفاعلات.",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 30),
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 20),
//                 child: TextButton(
//                   style: ButtonStyle(
//                     shape: WidgetStateProperty.all<RoundedRectangleBorder>(
//                       RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10.0),
//                         side: const BorderSide(color: Color(0xFFBA181B)),
//                       ),
//                     ),
//                     backgroundColor: WidgetStateProperty.all<Color>(
//                         const Color(0xFFBA181B)),
//                     padding: WidgetStateProperty.all<EdgeInsets>(
//                       const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
//                     ),
//                   ),
//                   onPressed: () => showMyDialog(),
//                   child: const Text(
//                     "حذف الحساب",
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700),
//                   ),
//                 ),
//               ),
//
//
//               const SizedBox(height: 20),
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
//                 padding: const EdgeInsets.all(15),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: Colors.grey, width: 1),
//                   color: Colors.white,
//                 ),
//                 child: RichText(
//                   textAlign: TextAlign.right,
//                   textDirection: TextDirection.rtl,
//                   text: TextSpan(
//                     style: const TextStyle(color: Colors.black54, fontSize: 14),
//                     children: [
//                       const TextSpan(
//                         text: "بعد تأكيد عملية حذف الحساب، سيتم حذف جميع بياناتك من قواعد بيانات النظام، مع الاحتفاظ بسجل محدود لبعض بيانات النشاط داخل التطبيق. ",
//                       ),
//                       const TextSpan(
//                         text: "\nالبيانات المحفوظة:\n",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       const TextSpan(
//                         text: "- معرف المستخدم\n- آخر رقمين من الهاتف\n- الأحرف الأخيرة من الاسم\n",
//                       ),
//                       const TextSpan(
//                         text: "الغرض:\n",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       const TextSpan(
//                         text:
//                         "لأغراض قانونية فقط. هذه البيانات لا تُستخدم لأي أغراض تجارية أو تسويقية.\n",
//                       ),
//                       const TextSpan(
//                         text: "مدة الحفظ:\n",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       const TextSpan(
//                         text: "تتم حماية البيانات بتشفير قوي، وتحذف تلقائيًا بعد مرور شهر من تاريخ الحذف الأساسي. ",
//                       ),
//                       const TextSpan(
//                         text:
//                         "يمكن للمستخدمين طلب حذف هذه البيانات إذا لم تعد ضرورية قبل انتهاء هذه المدة.",
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               RichText(
//                 textAlign: TextAlign.center,
//                 textDirection: TextDirection.rtl,
//                 text:   TextSpan(
//                   style: TextStyle(color: Colors.black87, fontSize: 16),
//                   children: [
//                     TextSpan(
//                       text: "اذا كنت تواجه مشكلة بحذف الحساب فتواصل مع ",
//                     ),
//                     TextSpan(
//                       text: "\nفريق الدعم ",
//                       style: TextStyle(fontWeight: FontWeight.bold,color: Colors.green),
//                       recognizer: TapGestureRecognizer()
//                         ..onTap = () {
//                           // Add your onTap functionality here
//                           print("فريق الدعم was tapped!");
//                         },
//                     ),
//
//
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   showMyDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return Dialog(
//           elevation: 0,
//           backgroundColor: Colors.transparent,
//           shape:
//           RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(20.0),
//                 border: GradientBoxBorder(
//                   gradient: LinearGradient(
//                     colors: [
//                       const Color(0xFFB2B2B2).withOpacity(0.5),
//                       const Color(0xFFBA181B),
//                     ],
//                   ),
//                   width: 1.0,
//                 ),
//               ),
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "هل انت متاكد؟",
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     "سيؤدي هذا الإجراء إلى حذف حسابك نهائيًا ولن تتمكن من التراجع عنه.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(color: Colors.white70, fontSize: 14),
//                   ),
//                   const SizedBox(height: 30),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: TextButton(
//                           style: ButtonStyle(
//                             backgroundColor: WidgetStateProperty.all<Color>(
//                                 const Color(0xFF4D5154)),
//                             padding: WidgetStateProperty.all<EdgeInsets>(
//                               const EdgeInsets.symmetric(vertical: 12),
//                             ),
//                             shape: WidgetStateProperty.all<
//                                 RoundedRectangleBorder>(
//                               RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10.0),
//                               ),
//                             ),
//                           ),
//                           onPressed: () => Navigator.pop(context),
//                           child: const Text(
//                             "الغاء",
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: TextButton(
//                           style: ButtonStyle(
//                             backgroundColor: WidgetStateProperty.all<Color>(
//                                 const Color(0xFFBA181B)),
//                             padding: WidgetStateProperty.all<EdgeInsets>(
//                               const EdgeInsets.symmetric(vertical: 12),
//                             ),
//                             shape: WidgetStateProperty.all<
//                                 RoundedRectangleBorder>(
//                               RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10.0),
//                               ),
//                             ),
//                           ),
//                           onPressed: () async {
//                             String id =
//                             userBufferProvider.userApp.id.toString();
//                             String token =
//                             userBufferProvider.userApp.token.toString();
//
//                             bool resB = await authService.DeleteUser(
//                                 id, token, context);
//                             if (resB == true) {
//                               authService.logOut(context, true);
//                             }
//                             Navigator.pop(context);
//                           },
//                           child: const Text(
//                             "نعم، احذف الحساب",
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
