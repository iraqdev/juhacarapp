//
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/model/userapp.dart';
// import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
// import 'package:juhacar/responsive.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// class MyUserAppManagertitle extends StatelessWidget {
//   const MyUserAppManagertitle({Key? key,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final providerAddEditBufferProvider =   Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);
//     final Size _size = MediaQuery.of(context).size;
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               " ",
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             ElevatedButton.icon(
//               style: TextButton.styleFrom(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: defaultPadding * 1.5,
//                   vertical:
//                   defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
//                 ),
//               ),
//               onPressed: () async {
//                 providerAddEditBufferProvider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
//                 await new Future.delayed(new Duration(milliseconds: 500), ()
//                 {
//
//                   providerAddEditBufferProvider.setViewMainAddEdit(1,new UserApp.fromMapID('', UserApp.staticToJsonID()));
//
//                 });
//
//               },
//               icon: Icon(Icons.add),
//               label: Text("اضافة جديد",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
//             ),
//           ],
//         ),
//
//       ],
//     );
//   }
// }
//
