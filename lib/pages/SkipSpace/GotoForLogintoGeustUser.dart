

import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemInConversationsRoom/chat_screen.dart';
import 'package:juhacar/provider/GAChatListenerAndRoomId.dart';
import 'package:provider/provider.dart';

void navigateGeustUserToLoginOrCreateAccount(BuildContext context ) {


  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('تنبيه', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text('يرجى تسجيل حسابك للاستمتاع بتجربة احترافية. هل ترغب بالتسجيل الآن؟'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('إلغاء', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12), // Adjust vertical padding
                backgroundColor: Colors.green, // Set background color to white
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                // Navigate to the registration page or perform the registration action
                Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
              },
              child: Text('تسجيل',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 14),),
            ),
          ],
        ),
      );
    },
  );



}
