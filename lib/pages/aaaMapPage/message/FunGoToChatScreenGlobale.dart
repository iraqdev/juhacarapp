import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemInConversationsRoom/chat_screen.dart';
bool isChatScreenOpen(BuildContext context) {
  return ModalRoute.of(context)?.settings.name == '/chat';
}
void navigateToChatScreen(BuildContext context) {

  // if (isChatScreenOpen(context)) {
  //   print("ChatScreen is already open");
  //   // Navigator.pop(context);
  // }
  // Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     builder: (context) => ChatScreenJuha(),
  //     settings: RouteSettings(name: '/chat'),
  //   ),
  // );


  Navigator.of(context).pushReplacement(
    MaterialPageRoute(
      builder: (context) => ChatScreenJuha(),
    ),
  );
  // // تحديد الشاشة المفتوحة حاليًا وإغلاقها إذا كانت شاشة المحادثة
  // Navigator.popUntil(context, (route) {
  //   if (route.settings.name == '/chat') {
  //     print('Closed current chat screen');
  //     return false; // استمر في البوب حتى تجد شاشة أخرى
  //   }
  //   return true; // توقف عند أول شاشة ليست محادثة
  // });
  //
  // // افتح شاشة المحادثة الجديدة
  // Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     builder: (context) => ChatScreenJuha(),
  //     settings: RouteSettings(name: '/chat'),
  //   ),
  // );
  // Navigator.pushReplacement(
  //   context,
  //   MaterialPageRoute(
  //     builder: (context) => ChatScreenJuha(),
  //     settings: RouteSettings(name: '/chat'),
  //   ),
  // );
  // // , String conversationId
  // // إذا كنت بالفعل في شاشة المحادثة، أخرجها
  // if (ModalRoute.of(context)?.settings.name == '/chat') {
  //   print('pop chat');
  //   Navigator.pop(context); // اغلق الشاشة الحالية
  // }
  //
  // افتح شاشة المحادثة الجديدة
  // Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     builder: (context) => ChatScreenJuha(),
  //     settings: RouteSettings(name: '/chat'),
  //   ),
  // );
}
