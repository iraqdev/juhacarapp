import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EditUserInfoPage extends StatefulWidget {
  @override
  _EditUserInfoPageState createState() => _EditUserInfoPageState();
}

class _EditUserInfoPageState extends State<EditUserInfoPage> {
  final TextEditingController nameController = TextEditingController();
  String? selectedGovernorate = 'بغداد';

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تعديل معلوماتك الشخصية'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 24),
              GestureDetector(
                onTap: () {
                  // Handle image picking here
                },
                child: CircleAvatar(
                  radius: 72,
                  backgroundColor: Colors.grey[300],
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_a_photo,
                          size: 40, color: Colors.grey[600]),
                      Text(
                        'انقر لاضافة صورة',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 32),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'الاسم الكامل',
                  hintText: 'مثال: محمد احمد',
                  border: UnderlineInputBorder(),
                ),
                onEditingComplete: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                },
              ),
              SizedBox(height: 24),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'المحافظة',
                ),
                items: [
                  DropdownMenuItem(
                      child: Text(
                        'اختيار محافظة',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.w100),
                      ),
                      value: 'اختيار محافظة',
                      enabled: false,
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'بغداد',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'بغداد',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'البصرة',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'البصرة',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'نينوى',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'نينوى',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'أربيل',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'أربيل',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'السليمانية',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'السليمانية',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'دهوك',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'دهوك',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'كركوك',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'كركوك',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'صلاح الدين',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'صلاح الدين',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'ديالى',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'ديالى',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'الأنبار',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'الأنبار',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'بابل',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'بابل',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'كربلاء',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'كربلاء',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'النجف',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'النجف',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'القادسية',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'القادسية',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'المثنى',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'المثنى',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'ذي قار',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'ذي قار',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'ميسان',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'ميسان',
                      alignment: Alignment.centerRight),
                  DropdownMenuItem(
                      child: Text(
                        'واسط',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      value: 'واسط',
                      alignment: Alignment.centerRight),
                ],
                initialValue: selectedGovernorate,
                onChanged: (value) {
                  setState(() {
                    selectedGovernorate = value;
                  });
                },
              ),
              Spacer(),
              ElevatedButton(
                onPressed: () {
                  // Handle save button press
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 48),
                  backgroundColor: Colors.blue,
                ),
                child: Text(
                  'حفظ',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
