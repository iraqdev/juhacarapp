//
//
//
//
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
// import 'package:juhacar/responsive.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
//
//
// class SettingOperationModelManagertitle extends StatelessWidget {
//   SettingOperationModelManagertitle({Key? key,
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
//               "All SettingOperationModel",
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
//                 // providerAddEditBufferProvider.setViewSettingOperationModelAddEdit(0,new SettingOperationModel.fromMapID('', SettingOperationModel.staticToJsonID()));
//                 // await new Future.delayed(new Duration(milliseconds: 500), ()
//                 // {
//
//
//                 final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
//                 final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);
//
//                 SettingOperationModel settingOperationModel= new SettingOperationModel.fromMapID('', SettingOperationModel.staticToJsonID());
//                 settingOperationModel.Index = providerAddEditBufferProvider.Max_SettingOperationModel;
//                 settingOperationModel.idOrganization = providerUser.userApp.OrganizationID;
//                 providerAddEditBufferProvider.setViewSettingOperationModelAddEdit(1,settingOperationModel);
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
