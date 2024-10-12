//
//
//
//
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
// import 'package:juhacar/responsive.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
//
//
// class SettingDepartmentModelManagertitle extends StatelessWidget {
//   SettingDepartmentModelManagertitle({Key? key,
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
//               "All SettingDepartmentModel",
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
//                 // providerAddEditBufferProvider.setViewSettingDepartmentModelAddEdit(0,new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID()));
//                 // await new Future.delayed(new Duration(milliseconds: 500), ()
//                 // {
//
//
//                 final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
//                 final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);
//
//                 SettingDepartmentModel settingDepartmentModel= new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID());
//                 settingDepartmentModel.Index = providerAddEditBufferProvider.Max_SettingDepartmentModel;
//                 settingDepartmentModel.idOrganization = providerUser.userApp.OrganizationID;
//                 providerAddEditBufferProvider.setViewSettingDepartmentModelAddEdit(1,settingDepartmentModel);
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
