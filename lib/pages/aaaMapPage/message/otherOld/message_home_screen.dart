// import 'package:flutter/material.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
//
// import 'chat_screen.dart';
// import 'widget/search_chat_massage_widget.dart';
// class MassageHomeScreen extends StatefulWidget {
//   const MassageHomeScreen({Key? key}) : super(key: key);
//
//   @override
//   State<MassageHomeScreen> createState() => _MassageHomeScreenState();
// }
//
// class _MassageHomeScreenState extends State<MassageHomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return   Scaffold(
//       backgroundColor: ColorsConstant.background,
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//           backgroundColor: ColorsConstant.background,
//           elevation: 0.5,
//           actions: [
//             const Text(
//               "المحادثات",
//               style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 26,
//                   fontWeight: FontWeight.bold),
//             ),
//             IconButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//               icon: const Icon(
//                 Icons.arrow_forward,
//                 size: 30,
//               ),
//               color: Colors.black,
//             ),
//           ],
//      ),
//       body: Column(
//         children:  const [
//           SearchChatWidget(),
//           (true)?Expanded(child: ChatRoomListView()):NoMoreRoomMassage()
//         ],
//       ),
//     );
//   }
// }
//
//
// class NoMoreRoomMassage extends StatelessWidget {
//   const NoMoreRoomMassage({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           margin: EdgeInsets.only(top: MediaQuery.of(context).size.height/5),
//           padding: const EdgeInsets.all(5),
//           width: 139,
//           height: 250,
//           child: Image.asset(ImageLinksConstant.mailboxIcon,
//
//           ),
//         ),
//         Container(
//           margin: const EdgeInsets.only(top: 30),
//           alignment: Alignment.center,
//           child: const Text(
//             "لا توجد محادثات",
//             style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 26,
//                 fontWeight: FontWeight.w500),
//           ),
//         )
//       ],
//     );
//   }
// }
//
// class ChatRoomListView extends StatelessWidget {
//   const ChatRoomListView({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemBuilder: (context, index) {
//         return InkWell(
//           onTap: (){
//
//             Navigator.of(context).push(
//                 MaterialPageRoute(builder: (context) {
//                   return ChatScreenJuha();
//                 })
//             );
//           },
//
//           child: Container(
//             height: 73,
//
//             margin: const EdgeInsets.symmetric(horizontal: 20),
//             decoration:   BoxDecoration(
//               color:  Colors.white,
//               border: Border(
//                 bottom: BorderSide(width: 1, color: ColorsConstant.graniteGray2,
//               ),
//             ),),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//             Text(
//               "19 مايو",textDirection: TextDirection.rtl,style: TextStyle(color: ColorsConstant.graniteGray2),),
//                 Container(
//                   alignment: Alignment.centerRight,
//
//                   width: MediaQuery.of(context).size.width*0.60,
//                   child:    Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     mainAxisSize: MainAxisSize.min,
//
//                     children: const [
//                       Text(
//                         "بورش للبيع",textDirection: TextDirection.rtl,style:  TextStyle(color: Colors.black,height:1.3,fontWeight: FontWeight.bold,fontSize: 16),),
//                       Text(
//                         "احمد عبد الغزيز",textDirection: TextDirection.rtl,style: TextStyle( height:1.3 )),
//                       Text("سلام عليكمً",textDirection: TextDirection.rtl,style: TextStyle( height:1.3)),
//                     ],
//                   ),
//                 ),
//                 const CircleAvatar(
//                   backgroundColor: Colors.black,
//                   backgroundImage: NetworkImage(
//                       "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1"),
//                   radius: 28,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
// }