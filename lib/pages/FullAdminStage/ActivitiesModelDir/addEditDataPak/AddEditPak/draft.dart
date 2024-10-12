//
//
//
//
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
// import 'package:juhacar/responsive.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
//
//
// class SettingActivitiesModelManagertitle extends StatelessWidget {
//   SettingActivitiesModelManagertitle({Key? key,
//   }) : super(key: key);
//
//
//
//   @override
//   Widget build(BuildContext context) {
// //    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
//     final Size _size = MediaQuery.of(context).size;
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               "All SettingActivitiesModel",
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
//                 // providerAddEditBufferProvider.setViewSettingActivitiesModelAddEdit(0,new SettingActivitiesModel.fromMapID('', SettingActivitiesModel.staticToJsonID()));
//                 // await new Future.delayed(new Duration(milliseconds: 500), ()
//                 // {
//
//
//                 final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
//                 final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);
//
//                 SettingActivitiesModel settingActivitiesModel= new SettingActivitiesModel.fromMapID('', SettingActivitiesModel.staticToJsonID());
//                 settingActivitiesModel.Index = providerAddEditBufferProvider.Max_SettingActivitiesModel;
//                 settingActivitiesModel.idOrganization = providerUser.userApp.OrganizationID;
//                 providerAddEditBufferProvider.setViewSettingActivitiesModelAddEdit(1,settingActivitiesModel);
//
//
//
//
//                 // });
//
//               },
//               icon: Icon(Icons.add),
//               label: Text("اضافة جديد"),
//             ),
//           ],
//         ),
//
//       ],
//     );
//   }
// }
//
//
//
//
//
//
