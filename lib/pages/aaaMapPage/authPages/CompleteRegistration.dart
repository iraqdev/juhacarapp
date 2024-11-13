// import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditInfoMid/EditMyInfo.dart';
// import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditInfoMid/EditimageProfileScreen.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// class CompleteRegistrationPage extends StatefulWidget {
//   const CompleteRegistrationPage({Key? key}) : super(key: key);
//
//   @override
//   State<CompleteRegistrationPage> createState() =>
//       _CompleteRegistrationPageState();
// }
//
// class _CompleteRegistrationPageState extends State<CompleteRegistrationPage> {
//   bool itsMostEditInfo = false; // Track if user needs to edit info
//
//   // Check if user info is complete
//   checkInfo(BuildContext context) {
//     MyUsersApp_Provider myUsersApp_Provider =
//     Provider.of<MyUsersApp_Provider>(context, listen: false);
//
//     Map<String, dynamic>? urlImageAvatar =
//         myUsersApp_Provider.userApp.urlImageAvatar;
//     String? NameUser = myUsersApp_Provider.userApp.NameUser;
//     String? RegionCode = myUsersApp_Provider.userApp.RegionCode;
//
//     itsMostEditInfo = false; // Reset the flag
//
//     // Check if any of the required fields is missing
//     if (urlImageAvatar == null || urlImageAvatar['filename'].toString().isEmpty) {
//       itsMostEditInfo = true;
//     }
//     if (NameUser == null || NameUser.isEmpty) {
//       itsMostEditInfo = true;
//     }
//     if (RegionCode == null || RegionCode.isEmpty) {
//       itsMostEditInfo = true;
//     }
//
//     setState(() {
//       // Update the UI
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     checkInfo(context); // Check info when the page loads
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           centerTitle: true,
//           title: const Text(
//             "البيانات الشخصية",
//             style: TextStyle(
//                 color: Colors.black, fontWeight: FontWeight.bold, fontSize: 22),
//           ),
//         ),
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 24),
//                 GestureDetector(
//                   onTap: () {
//                     // Handle image picking here
//                   },
//                   child: CircleAvatar(
//                     radius: 72,
//                     backgroundColor: Colors.grey[300],
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.add_a_photo, size: 40, color: Colors.grey[600]),
//                         Text(
//                           'انقر لاضافة صورة',
//                           style: TextStyle(color: Colors.grey[600]),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 32),
//                 Consumer<MyUsersApp_Provider>(
//                   builder: (context, cart, child) {
//                     return Column(
//                       children: [
//                         TextField(
//                           controller: TextEditingController(text: cart.userApp.NameUser),
//                           decoration: InputDecoration(
//                             labelText: 'الاسم الكامل',
//                             hintText: 'مثال: محمد احمد',
//                             border: UnderlineInputBorder(),
//                           ),
//                           onEditingComplete: () {
//                             FocusScope.of(context).requestFocus(FocusNode());
//                           },
//                         ),
//                         SizedBox(height: 24),
//                         DropdownButtonFormField<String>(
//                           decoration: InputDecoration(
//                             labelText: 'المحافظة',
//                           ),
//                           items: [
//                             DropdownMenuItem(child: Text('اختيار محافظة', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.w100),), value: 'اختيار محافظة', enabled: false, alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('بغداد', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'بغداد', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('البصرة', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'البصرة', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('نينوى', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'نينوى', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('أربيل', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'أربيل', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('السليمانية', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'السليمانية', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('دهوك', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'دهوك', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('كركوك', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'كركوك', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('صلاح الدين', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'صلاح الدين', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('ديالى', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'ديالى', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('الأنبار', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'الأنبار', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('بابل', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'بابل', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('كربلاء', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'كربلاء', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('النجف', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'النجف', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('القادسية', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'القادسية', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('المثنى', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'المثنى', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('ذي قار', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'ذي قار', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('ميسان', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'ميسان', alignment: Alignment.centerRight),
//                             DropdownMenuItem(child: Text('واسط', textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold),), value: 'واسط', alignment: Alignment.centerRight),
//                           ],
//                           value: cart.userApp.RegionCode,
//                           onChanged: (value) {
//                             setState(() {
//                               cart.userApp.RegionCode = value;
//                             });
//                           },
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//                 Spacer(),
//                 ElevatedButton(
//                   onPressed: () {
//                     checkInfo(context);
//                     if (itsMostEditInfo) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('البيانات غير مكتملة')),
//                       );
//                     } else {
//                       Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: Size(double.infinity, 48),
//                     backgroundColor: Colors.blue,
//                   ),
//                   child: Text(
//                     itsMostEditInfo ? 'الرجاء إكمال المعلومات الشخصية' : 'تم إكمال التسجيل',
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 24),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget textAndTitle({title, subTitle, onPress}) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.start,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Container(
//               margin: const EdgeInsets.symmetric(horizontal: 25),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(color: Colors.black, fontSize: 14),
//                   ),
//                   const SizedBox(height: 2,),
//                   Text(
//                     subTitle,
//                     style: const TextStyle(color: Colors.black, fontSize: 14),
//                   ),
//                 ],
//               ),
//             ),
//
//             IconButton(
//                 onPressed: onPress,
//                 icon: Icon(Icons.edit))
//           ],
//         ),
//         const Divider(
//           thickness: 2,
//           color: Color(0xFF333533),
//         ),
//       ],
//     );
//   }
// }
