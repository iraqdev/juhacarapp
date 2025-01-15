import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/MainTableFeedback.dart';
import 'package:juhacar/model/juhacarModels/UserFeedbackOnCore.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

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

  int  processIndex(int index) {
    // Convert the number to a string
    String indexString = index.toString();

    // Get the length of the string
    int length = indexString.length;

    // Split the string into two halves
    String secondHalf = indexString.substring(length ~/ 2);

    // Convert the second half to an integer
    int result = int.parse(secondHalf);

    print(result); // Output the result
    return result;
  }
  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
  bool saveData = false;
  Future<void> sendReport(BuildContext context) async {
    MyUsersApp_Provider userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    if(userProvider.userApp.id.toString().isEmpty){
      navigateGeustUserToLoginOrCreateAccount(context);
    }else{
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

      setState(() {
        saveData=true;
      });
      // إرسال البيانات
      try{
        print("الإبلاغ عن المحتوى: ${widget.coreMainModel.Title.toString()}");
        print("السبب: $selectedReason");
        print("ملاحظة: ${noteController.text}");

        MainTableFeedback mainTableFeedback = new MainTableFeedback.fromMap(MainTableFeedback.staticToJsonID());

        mainTableFeedback.ID_Core_Feeded = widget.coreMainModel.id;
        mainTableFeedback.Index =  widget.coreMainModel.Index;
        mainTableFeedback.TotalFeedbackCount =0;

        UserFeedbackOnCore userFeedbackOnCore = new UserFeedbackOnCore.fromMap(UserFeedbackOnCore.staticToJsonID());

        userFeedbackOnCore.ID_Core_Feeded = widget.coreMainModel.id;
        userFeedbackOnCore.Index = processIndex(widget.coreMainModel.Index!);
        userFeedbackOnCore.DateFeedback = DateTime.now();
        userFeedbackOnCore.FeedbackText = widget.coreMainModel.id;



        await basicInfo.addAnyDocForFeadBackFun(MainTableFeedback.staticNameCollection(),mainTableFeedback.toJsonID(),myUsersApp_Provider.userApp.token.toString(),[],context);
        await basicInfo.addAnyDocFun(UserFeedbackOnCore.staticNameCollection(),userFeedbackOnCore.toJsonID(),myUsersApp_Provider.userApp.token.toString(),[],context,2);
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


      }catch(exp){

      }finally
      {
        setState(() {
          saveData=false;
        });
        // غلق الصفحة بعد الإبلاغ
        Navigator.pop(context);
      }
    }


  }

  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('إبلاغ عن المحتوى'),
          backgroundColor: Colors.white,
          elevation: 0,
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
                      onPressed:()=> sendReport(context),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12), // Adjust vertical padding
                        backgroundColor: Colors.red, // Set background color to white
                      ),
                      child:
                      saveData==true?
                          SizedBox(width: 50,child: CircularProgressIndicator(),)
                      :
                      Text(
                        'إرسال',
                        style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold),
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
