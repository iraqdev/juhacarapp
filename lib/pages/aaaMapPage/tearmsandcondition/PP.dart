import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text('سياسة الخصوصية'),
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'سياسة الخصوصية لتطبيق',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'تاريخ آخر تحديث: ${DateTime.now().toIso8601String()}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20,width: 20,),
                Text(
                  'مقدمة:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'نحن نفهم أهمية الخصوصية الشخصية للمستخدمين لدينا ونلتزم بحمايتها بأقصى درجة ممكنة. تهدف سياسة الخصوصية هذه إلى توضيح كيفية جمع واستخدام وحماية المعلومات التي نقوم بجمعها من خلال تطبيقنا المختص بأدوات السيارات.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '1. المعلومات التي نقوم بجمعها',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'نقوم بجمع المعلومات التي تقدمها لنا عند تسجيل الدخول إلى التطبيق أو عند استخدام خدماتنا. هذه المعلومات يمكن أن تشمل ما يلي:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'معلومات شخصية: مثل الاسم وعنوان البريد الإلكتروني ورقم الهاتف.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'معلومات السيارة: مثل العلامة التجارية والموديل ورقم اللوحة وسنة الصنع',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'معلومات عن استخدامك للتطبيق: مثل سجل الأنشطة والتفاعل مع الميزات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '2. كيفية استخدام المعلومات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'نستخدم المعلومات التي نجمعها لأغراض محددة، منها',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'تقديم الخدمات: نستخدم معلوماتك لتوفير الأدوات والخدمات المطلوبة لصيانة وإصلاح السيارات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'تحسين الخدمات: نستخدم المعلومات لتحسين تجربتك كمستخدم وجودة الخدمات التي نقدمها',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'التواصل معك: نستخدم معلومات الاتصال الخاصة بك للتواصل معك بشكل فعال، مثل إرسال تنبيهات وتحديثات هامة',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'الامتثال للقوانين: نحتفظ ببعض المعلومات للامتثال للقوانين واللوائح المعمول بها.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '3. مشاركة المعلومات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'نحن لا نشارك معلوماتك الشخصية مع أطراف ثالثة دون موافقتك الصريحة، إلا إذا كان ذلك ضروريًا لتقديم الخدمات أو الامتثال للقوانين',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '4. الأمان وحماية البيانات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'نحن نتخذ إجراءات أمان مناسبة لحماية معلوماتك الشخصية من الوصول غير المصرح به أو الاستخدام غير المسموح به أو الكشف عنه. ومع ذلك، يجب على المستخدمين أيضًا اتخاذ الإجراءات اللازمة للحفاظ على خصوصيتهم، مثل عدم مشاركة معلومات تسجيل الدخول مع الآخرين.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '5. التعديلات على سياسة الخصوصية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'نحتفظ بالحق في تحديث أو تعديل سياسة الخصوصية هذه في أي وقت. سيتم نشر أي تغييرات على هذه الصفحة، لذا يُفضل مراجعتها بشكل دوري.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '6.اتصال بنا:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '                إذا كان لديك أسئلة أو استفسارات حول سياسة الخصوصية هذه أو كيفية تعاملنا مع المعلومات الشخصية، يمكنك التواصل معنا عبر البريد الإلكتروني على [عنوان البريد الإلكتروني].',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),


                SizedBox(height: 8),
                Text(
                  'يجب على المستخدمين الامتثال للقوانين واللوائح المحلية والدولية المعمول بها.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),


                SizedBox(height: 16),
                Text(
                  'تاريخ النشر:  ${DateTime.now().year.toString()}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}







