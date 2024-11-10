// import 'package:cimaline/ARResources/shead_data/mycolors.dart';
import 'package:flutter/material.dart';

 
class TermCondition extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text('شروط الخدمة'),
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
                  'شروط الخدمة لتطبيق',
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
                   'يرجى قراءة هذه الشروط بعناية قبل استخدام تطبيق جحا كار. باستخدام التطبيق، فإنك توافق على الالتزام بشروط الخدمة التالية:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '1. الوصف',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'تطبيق جحا كار هو منصة لعرض معلومات عن مراكز صيانة السيارات وقطع الغيار وتبادل المعلومات وعرض منتجات والخدمات المتعلقة بعالم السيارات.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '2. الاستخدام الشخصي',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'يجب استخدام التطبيق لأغراض شخصية فقط ويُمنع استخدامه لأي أغراض تجارية.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '3. التسجيل',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'قد تحتاج إلى إنشاء حساب للوصول إلى بعض الخدمات في التطبيق.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '4. المحتوى المستخدم',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'يمنع نشر أو نشر محتوى غير قانوني أو مسيء أو ضار على التطبيق',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '5. خصوصية المعلومات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'نحترم خصوصية معلومات المستخدمين. يُرجى الاطلاع على سياسة الخصوصية لفهم كيفية جمع واستخدام المعلومات الشخصية.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '6. حقوق الملكية الفكرية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                      'جميع حقوق الملكية الفكرية للمحتوى المنشور على التطبيق تنتمي إلى الشفرة النقية وشركائها. يمنع نسخ أو استخدام المحتوى دون إذن',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '7. المسؤولية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'المستخدمون مسؤولون عن استخدامهم للتطبيق ويجب عليهم الامتناع عن أي نشاط غير قانوني.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '8. إنهاء الحساب',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                 'يمكن للإدارة إنهاء حساب المستخدم إذا تم مخالفة شروط الخدمة',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '9. تغييرات في الشروط:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'نحتفظ بالحق في تغيير شروط الخدمة وسنقوم بإشعار المستخدمين بذلك.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),


                SizedBox(height: 16),
                Text(
                  '10. القوانين المعمول بها:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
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
                  '11. تصريحات التنازل:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'باستخدام التطبيق، فإنك توافق على شروط الخدمة هذه.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),


                SizedBox(height: 16),
                Text(
                  '12. معلومات الاتصال:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'للأسئلة أو الاستفسارات، يُرجى الاتصال بنا عبر البريد الإلكتروني ceo@juhacar.com .',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),

                SizedBox(height: 16),
                Text(
                  '13. المسائل القانونية:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'في حالة حدوث نزاعات قانونية، يجب أن يتم التحكيم وفقًا للقوانين المعمول بها.',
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




