// import 'package:juhacar/model/userapp.dart';
// import 'package:juhacar/provider/dataBaseProvider.dart';
// import 'package:flutter/material.dart';
//
// class stageViewInfo extends StatelessWidget {
//   const stageViewInfo({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 300,
//       width: 320,
//       child: StreamBuilder<UserApp>(
//           stream: dataBaseProvider().beginMoniterUser(),
//           builder: (BuildContext context, AsyncSnapshot<UserApp> snapshot) {
//             return snapshot.hasData == true
//                 ? ListView(
//                     children: ListTile.divideTiles(
//                         //          <-- ListTile.divideTiles
//                         context: context,
//                         tiles: [
//                           ListTile(
//                             title: Text(snapshot.data!.NameUser.toString(),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             leading: IconButton(
//                               icon: Icon(Icons.edit),
//                               onPressed: () {
//                                 print('hay hau');
//                               },
//                             ),
//                           ),
//                           ListTile(
//                             title: Text(snapshot.data!.MobileUser.toString(),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             leading: IconButton(
//                               icon: Icon(Icons.edit),
//                               onPressed: () {
//                                 print('hay hau');
//                               },
//                             ),
//                           ),
//                           ListTile(
//                             title: Text(snapshot.data!.EmailUser.toString(),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             leading: IconButton(
//                               icon: Icon(Icons.edit),
//                               onPressed: () {
//                                 print('hay hau');
//                               },
//                             ),
//                           ),
//                           ListTile(
//                             title: Text(snapshot.data!.SearchToken.toString(),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             leading: IconButton(
//                               icon: Icon(Icons.edit),
//                               onPressed: () {
//                                 print('hay hau');
//                               },
//                             ),
//                           ),
//                           ListTile(
//                             title: Text(snapshot.data!.CivilIdentityNumber.toString()),
//                             leading: IconButton(
//                               icon: Icon(Icons.edit),
//                               onPressed: () {
//                                 print('hay hau');
//                               },
//                             ),
//                           ),
//                         ]).toList(),
//                   )
//                 : CircularProgressIndicator();
//           }),
//     );
//   }
// }
