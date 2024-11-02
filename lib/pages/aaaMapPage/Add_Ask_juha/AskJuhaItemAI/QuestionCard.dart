import 'package:flutter/material.dart';

import 'ExpandableText.dart';

class QuestionCard extends StatelessWidget {

  List<String> lString = [
    "1. هل هناك صوت غير طبيعي؟ كصوت طرق أو ضوضاء غريبة.",
    "2. هل توجد مشاكل في التشغيل؟ مثل تأخر التشغيل أو عدم التشغيل.",
    "3. لون الدخان، هل هو أبيض، أسود، أو أزرق؟",
    "4. هل تضئ أي إشارات تحذيرية على لوحة القيادة؟",
  ];




  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Card(
        color: Color(0xFFF7F7F7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: EdgeInsets.symmetric(vertical: 10),
        elevation: 0.5,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                margin: EdgeInsets.symmetric(vertical: 5),
                elevation: 0.5,
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    children: [

                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage('assets/juhacarimg/icon128.png'),
                            radius: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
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
                          ),
                          Icon(Icons.more_vert),
                        ],
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(right: 16.0,left: 16),
                        child:
                        ExpandableText(text:
                            "احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي"
                          ,),

                      ),
                      SizedBox(height: 10),
                      ImageCarousel(),


                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric( horizontal: 8),
                child: Text(
                  "اخر الردود:",
                  style: TextStyle(fontSize: 12),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 8),
                child:
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
                  child: Text(
                    lString.join("\n"), // Joins each item with a new line
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ),
              ),
              Divider(),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Your function here
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black, // Background color
                        foregroundColor: Colors.white, // Text and icon color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.reply),
                          SizedBox(width: 5),
                          Text("رد"),
                        ],
                      ),
                    ),
                  ),
                ],
              )


            ],
          ),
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
            child: Image.asset('assets/images/Marketing.png', fit: BoxFit.cover),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset('assets/juhacarimg/icon512juha.png', fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}