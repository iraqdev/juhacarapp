//LastReplayMessage
import 'package:flutter/material.dart';

import 'ExpandableText.dart';
class LastReplayMessage extends StatelessWidget {
  final String howSay;
  final String lastReplayText;
    LastReplayMessage({super.key, required this.lastReplayText,required this.howSay});
  // List<String> lString = [
  //   // "1. هل هناك صوت غير طبيعي؟ كصوت طرق أو ضوضاء غريبة.",
  //   // "2. هل توجد مشاكل في التشغيل؟ مثل تأخر التشغيل أو عدم التشغيل.",
  //   // "3. لون الدخان، هل هو أبيض، أسود، أو أزرق؟",
  //   // "4. هل تضئ أي إشارات تحذيرية على لوحة القيادة؟",
  // ];

  @override
  Widget build(BuildContext context) {
    return lastReplayText.isEmpty?
    SizedBox.shrink()
    :
    Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric( horizontal: 8),
          child: Text(
            "اخر الردود:"
            +
            '\n'
            +
                howSay
            ,
            style: TextStyle(fontSize: 12),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 8),
          child:
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
            child: ExpandableText(
              text: lastReplayText//  lString.join("\n"), // Joins each item with a new line

            ),
          ),
        ),

      ],
    );
  }
}
