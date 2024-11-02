import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: JuhaCarScreen(),
    );
  }
}

class JuhaCarScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.settings, color: Colors.black),
          onPressed: () {},
        ),
        title: Image.asset(
          'assets/logo.png',
          height: 40,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الاحصائيات",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Icon(Icons.bar_chart, color: Colors.black),
              ],
            ),
            SizedBox(height: 5),
            Text(
              "قمت بطرح 4 أسئلة هذا الشهر",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "استنتاجك",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "الأسئلة الموجهة لك",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(width: 5),
                        Icon(Icons.circle, color: Colors.blue, size: 10),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            QuestionCard(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: Text(
          "+ أسال",
          style: TextStyle(fontSize: 18),
        ),
        backgroundColor: Colors.pink,
      ),
    );
  }
}

class QuestionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: EdgeInsets.symmetric(vertical: 10),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/user_image.png'),
                  radius: 20,
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "كرار الحسناوي",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "منذ 3 أيام",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.more_vert),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "احتاج الى مساعدة في اصلاح سيارتي",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            ImageCarousel(),
            SizedBox(height: 10),
            Text(
              "سأحتاج إلى تفاصيل أكثر حول المشكلة لأتمكن من مساعدتك.\nعلى سبيل المثال:",
              style: TextStyle(fontSize: 14),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                "1. هل هناك صوت غير طبيعي؟ كصوت طرق أو ضوضاء غريبة.\n"
                    "2. هل توجد مشاكل في التشغيل؟ مثل تأخر التشغيل أو عدم التشغيل.\n"
                    "3. لون الدخان، هل هو أبيض، أسود، أو أزرق؟\n"
                    "4. هل تضئ أي إشارات تحذيرية على لوحة القيادة؟",
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.reply, color: Colors.grey),
                SizedBox(width: 5),
                Text("رد", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ImageCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      child: PageView(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset('assets/car1.png', fit: BoxFit.cover),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset('assets/car2.png', fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
