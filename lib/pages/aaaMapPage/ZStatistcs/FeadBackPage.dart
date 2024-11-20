import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';

class FeedBack extends StatefulWidget {

  final CoreMainModel coreMainModel;

  const FeedBack({Key? key, required this.coreMainModel})
      : super(key: key);
  @override
  _FeedBackState createState() => _FeedBackState();
}

class _FeedBackState extends State<FeedBack> {
  String? selectedReason;
  TextEditingController noteController = TextEditingController();

  List<String> reasons = [
    "محتوى غير لائق",
    "محتوى مكرر",
    "انتهاك حقوق الطبع والنشر",
    "معلومات مضللة",
    "أخرى"
  ];

  void sendReport() {
    if (selectedReason == null && noteController.text.isEmpty) {
      // تحقق من أن المستخدم قام بتحديد سبب أو كتابة ملاحظة
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('يرجى اختيار سبب الإبلاغ أو كتابة ملاحظة'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // إرسال البيانات
    print("الإبلاغ عن المحتوى: ${widget.coreMainModel.Title.toString()}");
    print("السبب: $selectedReason");
    print("ملاحظة: ${noteController.text}");

    // عرض رسالة تأكيد
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Directionality(
            textDirection:TextDirection.rtl,
            child: Text('تم إرسال الإبلاغ بنجاح')),
        backgroundColor: Colors.green,
      ),
    );

    // إعادة تعيين الحقول
    setState(() {
      selectedReason = null;
      noteController.clear();
    });

    // غلق الصفحة بعد الإبلاغ
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('إبلاغ عن المحتوى'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الإبلاغ عن: ${widget.coreMainModel.Title.toString()}',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                'الرجاء اختيار سبب الإبلاغ:',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 8),
              Column(
                children: reasons.map((reason) {
                  return RadioListTile<String>(
                    title: Text(reason),
                    value: reason,
                    groupValue: selectedReason,
                    onChanged: (value) {
                      setState(() {
                        selectedReason = value;
                      });
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: 16),
              TextField(
                controller: noteController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'إضافة ملاحظة (اختياري)',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: sendReport,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12), // Adjust vertical padding
                      ),
                      child: Text(
                        'إرسال',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
