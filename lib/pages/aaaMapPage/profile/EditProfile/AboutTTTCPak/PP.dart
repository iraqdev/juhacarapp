// import 'package:flutter/material.dart';
//
// class PrivacyPolicyScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('سياسة الخصوصية'),
//         elevation: 0,
//       ),
//       body: Directionality(
//         textDirection: TextDirection.rtl,
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'سياسة الخصوصية لتطبيق أدوات السيارات',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'نحن نقدر مخاوفك واهتمامك بشأن خصوصية بياناتك على شبكة الإنترنت. لقد تم إعداد هذه السياسة لمساعدتك في تفهم طبيعة البيانات التي نقوم بتجميعها منك عند استخدام تطبيقنا، وكيف سنستخدم هذه البيانات الشخصية.',
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'أنواع البيانات التي نجمعها',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'نقوم بتجميع البيانات التالية منك عند استخدام تطبيقنا:',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 '1- بيانات التعريف: مثل اسمك وعنوان بريدك الإلكتروني وعنوانك ورقم هاتفك.',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 '2- بيانات الاستخدام: مثل المعلومات حول كيفية استخدامك للتطبيق، مثل الصفحات التي تزورها والإجراءات التي تقوم بها.',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 '3- بيانات الموقع: مثل موقع جهازك عندما تستخدم التطبيق.',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 '4- بيانات الجهاز: مثل نوع جهازك ونظام التشغيل الخاص به.',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'كيفية استخدامنا لبياناتك',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 'نستخدم بياناتك الشخصية لأغراض مختلفة، بما في ذلك:',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 16),
//               Text(
//                 '1- لتقديم خدماتنا: نستخدم بياناتك الشخصية لتقديم الخدمات التي تطلبها منا، مثل تزويدك بالمعلومات والأدوات التي تحتاجها للعناية بسيارتك.',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 '2- تحسين خدماتنا: نستخدم بياناتك الشخصية لتحسين جودة خدماتنا، مثل فهم كيفية استخدام الأشخاص للتطبيق وتطوير ميزات جديدة.',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 '3- أغراض تسويقية: نستخدم بياناتك الشخصية لأغراض تسويقية، مثل إرسالك رسائل إخبارية أو عروض ترويجية.',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'مشاركة بياناتك',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'قد نقوم بمشاركة بياناتك الشخصية مع أطراف ثالثة في الحالات التالية:',
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'مع الشركات التابعة لنا: قد نشارك بياناتك الشخصية مع الشركات التابعة لنا، مثل الشركات التي تقدم خدمات الدعم الفني أو التسويق لنا.',
//               ),
//               Text(
//                 'مع مقدمي الخدمات: قد نشارك بياناتك الشخصية مع مقدمي الخدمات الذين يساعدوننا في تقديم خدماتنا، مثل شركات التحليلات أو الشركات التي تقدم خدمات الإعلان.',
//               ),
//               Text(
//                 'مع الجهات الحكومية: قد نشارك بياناتك الشخصية مع الجهات الحكومية إذا كان ذلك مطلوبًا بموجب القانون.',
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'حقوقك',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'لديك الحق في الوصول إلى بياناتك الشخصية وتعديلها أو حذفها. يمكنك أيضًا إلغاء الاشتراك من تلقي رسائل البريد الإلكتروني التسويقية منا.',
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'Children\'s Privacy',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'Our app is not intended for children under the age of 13. We do not knowingly collect personal information from children. If you are a parent or guardian and believe that your child has provided us with personal information, please contact us, and we will promptly delete the information from our records.',
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'التغييرات في سياسة الخصوصية',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'نحن نحتفظ بالحق في تعديل بنود وشروط سياسة الخصوصية هذه إن لزم الأمر ومتى كان ذلك ملائماً. سيتم تنفيذ التعديلات هنا وسيتم بصفة مستمرة إخطارك بالبيانات التي حصلنا عليها، وكيف سنستخدمها والجهة التي سنقوم بتزويدها بهذه البيانات.',
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'كيفية الاتصال بنا',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'إذا كان لديك أي أسئلة أو مخاوف بشأن سياسة الخصوصية الخاصة بنا، فيرجى الاتصال بنا على:',
//               ),
//               Text(
//                 'ceo@juhacar.com',
//               ),
//               SizedBox(height: 16),
//               Text(
//                 'خاتمة',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'نقدر ثقتك بنا في جمع واستخدام بياناتك الشخصية. نحن ملتزمون بحماية خصوصيتك وسنبذل قصارى جهدنا لحماية بياناتك الشخصية.',
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//
//
//
//
//
