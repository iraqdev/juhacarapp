// import 'dart:convert'; import 'package:juhacar/styles.dart';
//
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// // import 'package:flutter_typeahead/cupertino_flutter_typeahead.dart';
// // import 'package:firebase/firestore.dart';
// import 'package:flutter/services.dart';
// import 'package:juhacar/constants.dart';
//
// import 'package:juhacar/myService/FireBaseAPI.dart';
//
// import 'package:juhacar/provider/dataBaseProvider.dart';
// import 'package:cloud_functions/cloud_functions.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:juhacar/myService/basicInfo.dart';
//
// import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
//
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
//
// import 'package:date_format/date_format.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_dropzone/flutter_dropzone.dart';
// import 'package:juhacar/myService/FireBaseAPI.dart';
// import 'package:nanoid/nanoid.dart';
// import 'package:url_launcher/url_launcher.dart';
//
//
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
//
// class MainAddEditCoreMainModelPage extends StatefulWidget {
//   const MainAddEditCoreMainModelPage({Key? key}) : super(key: key);
//
//   @override
//   _MainAddEditCoreMainModelPageState createState() => _MainAddEditCoreMainModelPageState();
// }
//
// class _MainAddEditCoreMainModelPageState extends State<MainAddEditCoreMainModelPage> {
//   late CoreMainModel
//   coreMainModelFormData ;
//
//   int AddEditMode = 0;
//
//
//
//   bool beginSave=false;
//   final FocusNode _nameFocusNode = FocusNode();
//   // TODO 2: Add a GlobalKey
//   final GlobalKey<FormState> _key = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     super.initState();
//
//
//     final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
//
//
//
//
//     this.coreMainModelFormData  = provider.coreMainModel;
//
//     AddEditMode = provider.viewCoreMainModelAddEdit;
//
//     if (AddEditMode == 1) {
//
//
//       coreMainModelFormData.Status_Show = 'select';
//
//       coreMainModelFormData.ShowPrice = 'select';
//
//       coreMainModelFormData.currencyType = 'select';
//
//
//     }
//     // DateCreatedTOD = TimeOfDay(hour:coreMainModelFormData.DateCreated!.hour,minute:coreMainModelFormData.DateCreated!.minute,  );
//     // _DateCreatedController.text = formatDate(
//     //     DateTime(2022,4,21,coreMainModelFormData.DateCreated!.hour, coreMainModelFormData.DateCreated!.hour),
//     //     [hh, ':', nn, " ", am]).toString();
//     // DateReleasTOD = TimeOfDay(hour:coreMainModelFormData.DateReleas!.hour,minute:coreMainModelFormData.DateReleas!.minute,  );
//     // _DateReleasController.text = formatDate(
//     //     DateTime(2022,4,21,coreMainModelFormData.DateReleas!.hour, coreMainModelFormData.DateReleas!.hour),
//     //     [hh, ':', nn, " ", am]).toString();
//     // DateExpiredTOD = TimeOfDay(hour:coreMainModelFormData.DateExpired!.hour,minute:coreMainModelFormData.DateExpired!.minute,  );
//     // _DateExpiredController.text = formatDate(
//     //     DateTime(2022,4,21,coreMainModelFormData.DateExpired!.hour, coreMainModelFormData.DateExpired!.hour),
//     //     [hh, ':', nn, " ", am]).toString();
//     lddStatus_Show = [CompoModel('select', "select")];
//
//     lddShowPrice = [CompoModel('select', "select")];
//     lddShowPrice.add(CompoModel('خاص', 'خاص'));
//     lddShowPrice.add(CompoModel('عام', 'عام'));
//
//     lddcurrencyType = [CompoModel('select', "select")];
//     lddcurrencyType.add(CompoModel('دينار', 'دينار'));
//     lddcurrencyType.add(CompoModel('دولار', 'دولار'));
//
//
//
//   }
//
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       // <-- Add this widget. (Don't forget to close it!)
//       autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
//       key: _key, // <-- Add this line
//       child: Container(
//         alignment: Alignment.center,
//         child: Column(
//           children: <Widget>[
//
//
//
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildIndexField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildDepartmentIdField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildCategoryIdField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildTitleField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildDescriptionField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child:
//
//               UploadListUrlAttachListMediaProviderField
//                 (
//                   title:
//                   coreMainModelFormData.getTransEnAr('ListMedia',
//                       AppLocalizations.of(context)!.localeName.toString())
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildHaveReelsField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildFullTextField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildListAttributesField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildUserIdField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildStoreIdField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildDateCreatedField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildDateReleasField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildDateExpiredField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildhaveExpiredField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildExpiredField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildStatus_ShowField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildNumber_ViewsField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildNumber_LikeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildNumber_ConversationsField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildClose_From_HowField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildColserUSerField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildShowPriceField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildcurrencyTypeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildPriceValField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildShowNumberField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildNumberForContantField,
//             ),
//
//
//             // Padding(
//             //   padding: const EdgeInsets.all(defaultPadding),
//             //   child: _buildTypeAheadField,
//             // ),
//
//
//             SizedBox(height: defaultPadding),
//             beginSave==true
//                 ?Image.asset('assets/loader.gif')
//                 :rowAction()
//           ],
//         ),
//       ),
//     );
//   }
//
//   /*
//
//      String  idint  IndexString  DepartmentIdString  CategoryIdString  TitleString  OperationString  DescriptionList<dynamic>  ListMediabool  HaveReelsString  FullTextList<dynamic>  ListAttributesString  UserIdString  StoreIdDateTime  DateCreatedDateTime  DateReleasDateTime  DateExpiredbool  haveExpiredint  ExpiredString  Status_Showint  Number_Viewsint  Number_Likeint  Number_ConversationsString  Close_From_HowString  ColserUSerString  ShowPriceString  currencyTypedouble  PriceValbool  ShowNumberselect  NumberForContant
//    */
//
//
//
//
//   Widget get _buildDepartmentIdField {
//
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('DepartmentId',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* :",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:
//                     coreMainModelFormData.DepartmentId.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.DepartmentId = val.toString(),
//                     validator: _validateDepartmentId,
//                     keyboardType: TextInputType.text,
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateDepartmentId(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildCategoryIdField {
//
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('CategoryId',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* :",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:
//                     coreMainModelFormData.CategoryId.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.CategoryId = val.toString(),
//                     validator: _validateCategoryId,
//                     keyboardType: TextInputType.text,
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateCategoryId(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildTitleField {
//
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('Title',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* :",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:
//                     coreMainModelFormData.Title.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.Title = val.toString(),
//                     validator: _validateTitle,
//                     keyboardType: TextInputType.text,
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateTitle(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildOperationField {
//
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('Operation',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* :",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:
//                     coreMainModelFormData.Operation.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.Operation = val.toString(),
//                     validator: _validateOperation,
//                     keyboardType: TextInputType.text,
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateOperation(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildDescriptionField {
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('Description',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* : ",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:   coreMainModelFormData.Description.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) =>   coreMainModelFormData.Description = val.toString(),
//                     keyboardType: TextInputType.multiline,
//                     maxLines: 3,
//                     validator: _validateDescription,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateDescription(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildFullTextField {
//
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('FullText',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* :",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:
//                     coreMainModelFormData.FullText.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.FullText = val.toString(),
//                     validator: _validateFullText,
//                     keyboardType: TextInputType.text,
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateFullText(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildListAttributesField {
//
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('ListAttributes',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* :",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:
//                     coreMainModelFormData.ListAttributes.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.ListAttributes = val.toString(),
//                     validator: _validateListAttributes,
//                     keyboardType: TextInputType.text,
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateListAttributes(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   late TimeOfDay DateCreatedTOD ;//= TimeOfDay(hour: 00, minute: 00);
//   TextEditingController _DateCreatedController = TextEditingController();
//
//   Future<Null> _DateCreatedFST(BuildContext context) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: DateCreatedTOD,
//     );
//     if (picked != null)
//       setState(() {
//         DateCreatedTOD = picked;
//         coreMainModelFormData.DateCreated = DateTime(2022,4,21,DateCreatedTOD.hour, DateCreatedTOD.minute,0);
//         _DateCreatedController.text = formatDate(
//             DateTime(2022,4,21, DateCreatedTOD.hour, DateCreatedTOD.minute),
//             [hh, ':', nn, " ", am]).toString();
//       });
//   }
//
//
//   Widget get _buildDateCreatedField {
//     return
//
//       InkWell(
//         onTap: () {
//           _DateCreatedFST(context);
//         },
//         child: Align(
//           alignment: Alignment.centerLeft,
//           child: Container(
//             margin: EdgeInsets.only(top: 30),
//             width: 280,
//             height: 80,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(color: Colors.grey[200]),
//             child: TextFormField(
//               style: TextStyle(fontSize: 20),
//               textAlign: TextAlign.center,
//               // onSaved:(val){
//               //
//               //   _setTime=val.toString();
//               //   print(_setTime);
//               // },
//               enabled: false,
//               keyboardType: TextInputType.text,
//               controller: _DateCreatedController,
//               decoration: InputDecoration(
//                   disabledBorder:
//                   UnderlineInputBorder(borderSide: BorderSide.none),
//                   // labelText: 'Time',
//                   contentPadding: EdgeInsets.all(5)),
//             ),
//           ),
//         ),
//       );
//   }
//
//   // // Valid if we get a well-formed and non-empty email address
//   // String? _validateTime(String? Name) {
//   //   // Add the following line to set focus to the email field
//   //   // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//   //   // 2
//   //   if (Name!.isEmpty)
//   //     return 'املئ الحقل';
//   //   else
//   //     // 4
//   //     return null;
//   // }
//   late TimeOfDay DateReleasTOD ;//= TimeOfDay(hour: 00, minute: 00);
//   TextEditingController _DateReleasController = TextEditingController();
//
//   Future<Null> _DateReleasFST(BuildContext context) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: DateReleasTOD,
//     );
//     if (picked != null)
//       setState(() {
//         DateReleasTOD = picked;
//         coreMainModelFormData.DateReleas = DateTime(2022,4,21,DateReleasTOD.hour, DateReleasTOD.minute,0);
//         _DateReleasController.text = formatDate(
//             DateTime(2022,4,21, DateReleasTOD.hour, DateReleasTOD.minute),
//             [hh, ':', nn, " ", am]).toString();
//       });
//   }
//
//
//   Widget get _buildDateReleasField {
//     return
//
//       InkWell(
//         onTap: () {
//           _DateReleasFST(context);
//         },
//         child: Align(
//           alignment: Alignment.centerLeft,
//           child: Container(
//             margin: EdgeInsets.only(top: 30),
//             width: 280,
//             height: 80,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(color: Colors.grey[200]),
//             child: TextFormField(
//               style: TextStyle(fontSize: 20),
//               textAlign: TextAlign.center,
//               // onSaved:(val){
//               //
//               //   _setTime=val.toString();
//               //   print(_setTime);
//               // },
//               enabled: false,
//               keyboardType: TextInputType.text,
//               controller: _DateReleasController,
//               decoration: InputDecoration(
//                   disabledBorder:
//                   UnderlineInputBorder(borderSide: BorderSide.none),
//                   // labelText: 'Time',
//                   contentPadding: EdgeInsets.all(5)),
//             ),
//           ),
//         ),
//       );
//   }
//
//   // // Valid if we get a well-formed and non-empty email address
//   // String? _validateTime(String? Name) {
//   //   // Add the following line to set focus to the email field
//   //   // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//   //   // 2
//   //   if (Name!.isEmpty)
//   //     return 'املئ الحقل';
//   //   else
//   //     // 4
//   //     return null;
//   // }
//   late TimeOfDay DateExpiredTOD ;//= TimeOfDay(hour: 00, minute: 00);
//   TextEditingController _DateExpiredController = TextEditingController();
//
//   Future<Null> _DateExpiredFST(BuildContext context) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: DateExpiredTOD,
//     );
//     if (picked != null)
//       setState(() {
//         DateExpiredTOD = picked;
//         coreMainModelFormData.DateExpired = DateTime(2022,4,21,DateExpiredTOD.hour, DateExpiredTOD.minute,0);
//         _DateExpiredController.text = formatDate(
//             DateTime(2022,4,21, DateExpiredTOD.hour, DateExpiredTOD.minute),
//             [hh, ':', nn, " ", am]).toString();
//       });
//   }
//
//
//   Widget get _buildDateExpiredField {
//     return
//
//       InkWell(
//         onTap: () {
//           _DateExpiredFST(context);
//         },
//         child: Align(
//           alignment: Alignment.centerLeft,
//           child: Container(
//             margin: EdgeInsets.only(top: 30),
//             width: 280,
//             height: 80,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(color: Colors.grey[200]),
//             child: TextFormField(
//               style: TextStyle(fontSize: 20),
//               textAlign: TextAlign.center,
//               // onSaved:(val){
//               //
//               //   _setTime=val.toString();
//               //   print(_setTime);
//               // },
//               enabled: false,
//               keyboardType: TextInputType.text,
//               controller: _DateExpiredController,
//               decoration: InputDecoration(
//                   disabledBorder:
//                   UnderlineInputBorder(borderSide: BorderSide.none),
//                   // labelText: 'Time',
//                   contentPadding: EdgeInsets.all(5)),
//             ),
//           ),
//         ),
//       );
//   }
//
//   // // Valid if we get a well-formed and non-empty email address
//   // String? _validateTime(String? Name) {
//   //   // Add the following line to set focus to the email field
//   //   // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//   //   // 2
//   //   if (Name!.isEmpty)
//   //     return 'املئ الحقل';
//   //   else
//   //     // 4
//   //     return null;
//   // }
//   Widget get _buildhaveExpiredField {
//     return TextFormField(
//       initialValue: coreMainModelFormData.haveExpired,
//       // autovalidateMode: AutovalidateMode.always,
//       // TODO 4: Change to a TextFormField
//       decoration: InputDecoration(labelText:coreMainModelFormData.getTransEnAr('haveExpired',  AppLocalizations.of(context)!.localeName.toString())+"*"),
//       // TODO 5: Add onSaved and validator methods
//       onSaved: (String? val) =>
//       coreMainModelFormData.haveExpired = val.toString(),
//       validator: _validatehaveExpired,
//       // TODO 9: Add autofocus
//       // autofocus: true,
//       // TODO 10: Add a focusNode
//       // focusNode: _nameFocusNode,
//     );
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validatehaveExpired(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildExpiredField {
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('Expired',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* : ",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:  coreMainModelFormData.Expired.toString(),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) =>  coreMainModelFormData.Expired = int.parse(val.toString()),
//                     validator: _validateExpired,
//                     keyboardType: TextInputType.numberWithOptions(decimal: false,signed: false),
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateExpired(String? input) {
//
//     final isDigitsOnly = int.tryParse(input.toString());
//     return isDigitsOnly == null
//         ? 'Input needs to be digits only'
//         : null;
//
//   }
//   List<CompoModel> lddStatus_Show =[];
//   Widget get _buildStatus_ShowField {
//     List<String> LID =[];
//     lddStatus_Show.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//         child: FormField<String>(
//           // 1
//           initialValue: lddStatus_Show
//               .firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, coreMainModelFormData.Status_Show))
//               .name,
//           onSaved: (String? val) =>
//           coreMainModelFormData.Status_Show = val.toString(),
//           builder: (FormFieldState<String> state) {
//             // 2
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.only(
//                       top: 4.0, bottom: 4.0, left: 8),
//                   child: Text(
//                     coreMainModelFormData.getTransEnAr(
//                         'Status_Show',
//                         AppLocalizations.of(context)!
//                             .localeName
//                             .toString()) +
//                         "*" +
//                         " : ",style:   TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ),
//
//                 Padding(
//                   padding: const EdgeInsets.all( 4),
//                   child: Container(
//                       height:45,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                           border:
//                           Border.all(color: Colors.grey, width: 0.5),
//                           borderRadius:
//                           BorderRadius.all(Radius.circular(9))),
//                       child: Padding(
//                         padding: const EdgeInsets.all(2.0),
//                         child:
//
//                         DropdownButtonHideUnderline(
//                           child: new DropdownButton<String>(
//                               borderRadius: BorderRadius.all(Radius.circular(20)),
//                               dropdownColor: Colors.white, //<
//                               focusColor: Colors.white,
//                               hint: new Text(
//                                   coreMainModelFormData.getTransEnAr(
//                                       'Status_Show',
//                                       AppLocalizations.of(context)!
//                                           .localeName
//                                           .toString()) +
//                                       "* ",style: new TextStyle(
//                                   color: Colors.black, fontSize: 18)),
//                               value: coreMainModelFormData
//                                   .Status_Show, //?? 'select',
//                               isDense: true,
//                               onChanged: (String? newValue) {
//                                 setState(() {
//                                   coreMainModelFormData.Status_Show =
//                                       newValue.toString();
//                                 });
//                                 state.didChange(newValue.toString());
//                               },
//                               items: lddStatus_Show.map((CompoModel map) {
//                                 return new DropdownMenuItem<String>(
//                                   value: map.name,
//                                   child: map.name == 'select'
//                                       ? Text(map.name.toString(),
//                                       style: new TextStyle(
//                                           color: Colors.grey, fontSize: 16))
//                                       : Text(map.name.toString(),
//                                       style: new TextStyle(
//                                           color: Colors.black, fontSize: 18)),
//                                 );
//                               }).toList()),
//                         ),
//                       )
//                   ),
//                 ),
//
//                 if (state.isValid == false)
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
//                       style: TextStyle(color: Colors.redAccent),
//                     ),
//                   )
//
//
//               ],
//             );
//           },
//           // 7
//           validator: _validateStatus_ShowDropDown,
//         ));
//   }
//
//
//   String? _validateStatus_ShowDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildNumber_ViewsField {
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('Number_Views',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* : ",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:  coreMainModelFormData.Number_Views.toString(),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) =>  coreMainModelFormData.Number_Views = int.parse(val.toString()),
//                     validator: _validateNumber_Views,
//                     keyboardType: TextInputType.numberWithOptions(decimal: false,signed: false),
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateNumber_Views(String? input) {
//
//     final isDigitsOnly = int.tryParse(input.toString());
//     return isDigitsOnly == null
//         ? 'Input needs to be digits only'
//         : null;
//
//   }
//   Widget get _buildNumber_LikeField {
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('Number_Like',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* : ",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:  coreMainModelFormData.Number_Like.toString(),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) =>  coreMainModelFormData.Number_Like = int.parse(val.toString()),
//                     validator: _validateNumber_Like,
//                     keyboardType: TextInputType.numberWithOptions(decimal: false,signed: false),
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateNumber_Like(String? input) {
//
//     final isDigitsOnly = int.tryParse(input.toString());
//     return isDigitsOnly == null
//         ? 'Input needs to be digits only'
//         : null;
//
//   }
//   Widget get _buildNumber_ConversationsField {
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('Number_Conversations',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* : ",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:  coreMainModelFormData.Number_Conversations.toString(),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) =>  coreMainModelFormData.Number_Conversations = int.parse(val.toString()),
//                     validator: _validateNumber_Conversations,
//                     keyboardType: TextInputType.numberWithOptions(decimal: false,signed: false),
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateNumber_Conversations(String? input) {
//
//     final isDigitsOnly = int.tryParse(input.toString());
//     return isDigitsOnly == null
//         ? 'Input needs to be digits only'
//         : null;
//
//   }
//   Widget get _buildColserUSerField {
//
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('ColserUSer',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* :",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:
//                     coreMainModelFormData.ColserUSer.toString(),
//
//
//                     // autovalidateMode: AutovalidateMode.always,
//                     // TODO 4: Change to a TextFormField
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.ColserUSer = val.toString(),
//                     validator: _validateColserUSer,
//                     keyboardType: TextInputType.text,
//                     // TODO 9: Add autofocus
//                     // autofocus: true,
//                     // TODO 10: Add a focusNode
//                     // focusNode: _nameFocusNode,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateColserUSer(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   List<CompoModel> lddShowPrice =[];
//   Widget get _buildShowPriceField {
//     List<String> LID =[];
//     lddShowPrice.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//         child: FormField<String>(
//           // 1
//           initialValue: lddShowPrice
//               .firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, coreMainModelFormData.ShowPrice))
//               .name,
//           onSaved: (String? val) =>
//           coreMainModelFormData.ShowPrice = val.toString(),
//           builder: (FormFieldState<String> state) {
//             // 2
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.only(
//                       top: 4.0, bottom: 4.0, left: 8),
//                   child: Text(
//                     coreMainModelFormData.getTransEnAr(
//                         'ShowPrice',
//                         AppLocalizations.of(context)!
//                             .localeName
//                             .toString()) +
//                         "*" +
//                         " : ",style:   TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ),
//
//                 Padding(
//                   padding: const EdgeInsets.all( 4),
//                   child: Container(
//                       height:45,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                           border:
//                           Border.all(color: Colors.grey, width: 0.5),
//                           borderRadius:
//                           BorderRadius.all(Radius.circular(9))),
//                       child: Padding(
//                         padding: const EdgeInsets.all(2.0),
//                         child:
//
//                         DropdownButtonHideUnderline(
//                           child: new DropdownButton<String>(
//                               borderRadius: BorderRadius.all(Radius.circular(20)),
//                               dropdownColor: Colors.white, //<
//                               focusColor: Colors.white,
//                               hint: new Text(
//                                   coreMainModelFormData.getTransEnAr(
//                                       'ShowPrice',
//                                       AppLocalizations.of(context)!
//                                           .localeName
//                                           .toString()) +
//                                       "* ",style: new TextStyle(
//                                   color: Colors.black, fontSize: 18)),
//                               value: coreMainModelFormData
//                                   .ShowPrice, //?? 'select',
//                               isDense: true,
//                               onChanged: (String? newValue) {
//                                 setState(() {
//                                   coreMainModelFormData.ShowPrice =
//                                       newValue.toString();
//                                 });
//                                 state.didChange(newValue.toString());
//                               },
//                               items: lddShowPrice.map((CompoModel map) {
//                                 return new DropdownMenuItem<String>(
//                                   value: map.name,
//                                   child: map.name == 'select'
//                                       ? Text(map.name.toString(),
//                                       style: new TextStyle(
//                                           color: Colors.grey, fontSize: 16))
//                                       : Text(map.name.toString(),
//                                       style: new TextStyle(
//                                           color: Colors.black, fontSize: 18)),
//                                 );
//                               }).toList()),
//                         ),
//                       )
//                   ),
//                 ),
//
//                 if (state.isValid == false)
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
//                       style: TextStyle(color: Colors.redAccent),
//                     ),
//                   )
//
//
//               ],
//             );
//           },
//           // 7
//           validator: _validateShowPriceDropDown,
//         ));
//   }
//
//
//   String? _validateShowPriceDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   List<CompoModel> lddcurrencyType =[];
//   Widget get _buildcurrencyTypeField {
//     List<String> LID =[];
//     lddcurrencyType.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//         child: FormField<String>(
//           // 1
//           initialValue: lddcurrencyType
//               .firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, coreMainModelFormData.currencyType))
//               .name,
//           onSaved: (String? val) =>
//           coreMainModelFormData.currencyType = val.toString(),
//           builder: (FormFieldState<String> state) {
//             // 2
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.only(
//                       top: 4.0, bottom: 4.0, left: 8),
//                   child: Text(
//                     coreMainModelFormData.getTransEnAr(
//                         'currencyType',
//                         AppLocalizations.of(context)!
//                             .localeName
//                             .toString()) +
//                         "*" +
//                         " : ",style:   TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ),
//
//                 Padding(
//                   padding: const EdgeInsets.all( 4),
//                   child: Container(
//                       height:45,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                           border:
//                           Border.all(color: Colors.grey, width: 0.5),
//                           borderRadius:
//                           BorderRadius.all(Radius.circular(9))),
//                       child: Padding(
//                         padding: const EdgeInsets.all(2.0),
//                         child:
//
//                         DropdownButtonHideUnderline(
//                           child: new DropdownButton<String>(
//                               borderRadius: BorderRadius.all(Radius.circular(20)),
//                               dropdownColor: Colors.white, //<
//                               focusColor: Colors.white,
//                               hint: new Text(
//                                   coreMainModelFormData.getTransEnAr(
//                                       'currencyType',
//                                       AppLocalizations.of(context)!
//                                           .localeName
//                                           .toString()) +
//                                       "* ",style: new TextStyle(
//                                   color: Colors.black, fontSize: 18)),
//                               value: coreMainModelFormData
//                                   .currencyType, //?? 'select',
//                               isDense: true,
//                               onChanged: (String? newValue) {
//                                 setState(() {
//                                   coreMainModelFormData.currencyType =
//                                       newValue.toString();
//                                 });
//                                 state.didChange(newValue.toString());
//                               },
//                               items: lddcurrencyType.map((CompoModel map) {
//                                 return new DropdownMenuItem<String>(
//                                   value: map.name,
//                                   child: map.name == 'select'
//                                       ? Text(map.name.toString(),
//                                       style: new TextStyle(
//                                           color: Colors.grey, fontSize: 16))
//                                       : Text(map.name.toString(),
//                                       style: new TextStyle(
//                                           color: Colors.black, fontSize: 18)),
//                                 );
//                               }).toList()),
//                         ),
//                       )
//                   ),
//                 ),
//
//                 if (state.isValid == false)
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
//                       style: TextStyle(color: Colors.redAccent),
//                     ),
//                   )
//
//
//               ],
//             );
//           },
//           // 7
//           validator: _validatecurrencyTypeDropDown,
//         ));
//   }
//
//
//   String? _validatecurrencyTypeDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   Widget get _buildPriceValField {
//
//     return Container(
//         width: 292,
//         height: 120,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//                 padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
//                 child: Text(
//                   coreMainModelFormData.getTransEnAr('PriceVal',
//                       AppLocalizations.of(context)!.localeName.toString()) +
//                       "* : ",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 )),
//             Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child:
//                 SizedBox(
//                   height: 80,
//                   child: TextFormField(
//                     initialValue:   coreMainModelFormData.PriceVal.toString(),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blueGrey.shade50,
//                       labelStyle: TextStyle(fontSize: 12),
//                       contentPadding: EdgeInsets.only(left: 9),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade50),
//                         borderRadius: BorderRadius.circular(9),
//                       ),
//                     ),
//                     // TODO 5: Add onSaved and validator methods
//                     onSaved: (String? val) => coreMainModelFormData.PriceVal = double.parse(val.toString()),
//                     validator: _validatePriceVal,
//                     keyboardType: TextInputType.number,
//                   ),
//                 )),
//           ],
//         ));
//   }
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validatePriceVal(String? input) {
//
//
//
//
//     final isDigitsOnly = double.tryParse(input.toString());
//     return isDigitsOnly == null
//         ? 'Input needs to be double number'
//         : null;
//
//   }
//
//
//
//
//
//
//
//
//
//
//
//
//
//   Widget rowAction() {
//     return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
//       Padding(
//         padding: const EdgeInsets.all(4.0),
//         child: ActionWid(AddEditMode == 1 ? "حفظ" : "حفظ", 1),
//       ),
//       Padding(
//         padding: const EdgeInsets.all(4.0),
//         child: ActionWid("الغاء", 2),
//       )
//     ]);
//   }
//
//   bool flag = false;
//
//   Widget ActionWid(String title, int doCancel) {
//     return Container(
//       width: 180,
//       height: 60,
//       // margin: EdgeInsets.only(top: defaultPadding),
//       // padding: EdgeInsets.all(defaultPadding),
//       // decoration:BoxDecoration(
//       //   border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
//       //   borderRadius: const BorderRadius.all(
//       //     Radius.circular(defaultPadding),
//       //   ),
//       //
//       // ),
//
//       child: ElevatedButton(
//         onPressed: () {
//           gotoAction(doCancel);
//         },
//         child: Text(title),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: doCancel == 1
//               ? flag
//               ? Colors.greenAccent
//               : Colors.green
//               : flag
//               ? Colors.redAccent
//               : Colors.red, // This is what you need!
//         ),
//       ),
//     );
//   }
//
//   Future gotoAction(int doCancel) async {
//     setState(() {
//       flag = !flag;
//     });
//     print('enter gotoAction');
//     if (doCancel == 1) {
//       _doRegister();
//     } else if (doCancel == 2){
//       final provider = Provider.of<GeneralProvider_provider>(
//           context,
//           listen: false);
//
//       provider.setViewCoreMainModelAddEdit(0,new CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID()));
//
//
//     }
//   }
//
//
//   BasicInfoFun basicInfoFun = new BasicInfoFun();
//   Future _doRegister() async {
//
//     final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
//
//
//
//
//     if (_key.currentState!.validate()
//
//
//     ) {
//
//       _key.currentState!.save();
//
//       if (AddEditMode == 1) {
//
//
//         setState(() {
//           beginSave=true;
//         });
//
//
//
//
//
//
//         await basicInfoFun.AddNewDataToDB(CoreMainModel.staticNameCollection(),coreMainModelFormData.toJson());
//         setState(() {
//           beginSave=false;
//         });
//
//         provider.setViewCoreMainModelAddEdit(0,new CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID()));
//
//
//       }else{
//         setState(() {
//           beginSave=true;
//         });
//         print('beginEdit');
//
//         await basicInfoFun.UpdateDBColDocDat(CoreMainModel.staticNameCollection(),coreMainModelFormData .id,coreMainModelFormData .toJsonWithOutImage());
//
//         setState(() {
//           beginSave=false;
//         });
//         //toJsonWithOutImage
//         provider.setViewCoreMainModelAddEdit(0,new CoreMainModel.fromMapID('', CoreMainModel.staticToJsonID()));
//
//       }
//     }
//
//   }
//
//
//
//
// }
//
// String ChkSelectItemID(List<String> lldO,String? IDITem) {
//
//   if(IDITem==null || IDITem.isEmpty) return 'select';
//
//
//   // String rtid ='select';
//   bool itshere=false;
//   lldO.forEach((elementId) {
//     if(elementId==IDITem)
//     {
//       itshere=true;
//     }
//   });
//
//   if(itshere==true) return IDITem;
//
//
//   return 'select';
//
// }
//
//
//
//
//
//
// class CompoModel {
//   String id;
//   String name;
//   @override
//   String toString() {
//     return '$id $name';
//   }
//
//   CompoModel(this.id, this.name);
// }
//
// class TypeAheadModel {
//   String id;
//   String name;
//   @override
//   String toString() {
//     return '$id $name';
//   }
//
//   TypeAheadModel(this.id, this.name);
// }
//
//
// class PhotoItem {
//   final String image;
//   final String name;
//   final String type;
//   PhotoItem(this.image, this.name, this.type);
//
// }
//
//
//
// class UploadListUrlAttachListMediaProviderField extends StatefulWidget {
//
//   final String title;
//   const UploadListUrlAttachListMediaProviderField({Key? key,required this.title}) : super(key: key);
//
//   @override
//   _UploadListUrlAttachListMediaProviderFieldState createState() =>
//       _UploadListUrlAttachListMediaProviderFieldState();
// }
//
// class _UploadListUrlAttachListMediaProviderFieldState extends State<UploadListUrlAttachListMediaProviderField> {
//   late DropzoneViewController controller1;
//   String message1 = 'Drop something here';
//   bool highlighted1 = false;
//   final colorButton = Colors.green.shade300;
//   bool viweEdit = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//         height: 400,
//         width: OrganizationWidthCartAddIn4xx - (defaultPadding * 2),
//         child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.all(Radius.circular(20)),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.4),
//                       blurRadius: 8.0,
//                       spreadRadius: 0.0,
//                       offset: const Offset(
//                           2.0, 2.0), // shadow direction: bottom right
//                     )
//                   ],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 16.0),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(
//                             height: 45,
//                             child: Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 8.0, horizontal: 16),
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top:4.0),
//                                 child: Text(
//                                   widget.title,   style: TextStyle( fontWeight: FontWeight.bold, fontSize: 16),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Expanded(
//                             child: SizedBox(
//                               height: 45,
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                     vertical: 8.0, horizontal: 16),
//                                 child:
//                                 Stack(
//                                   children: [
//                                     buildZone1(context),
//                                     Center(child: Icon(Icons.cloud_upload),)
//                                   ],
//                                 ),
//
//                               ),
//                             ),
//                           ),
//
//                           SizedBox(
//                             height: 45,
//                             child: Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                     vertical: 8.0, horizontal: 16),
//                                 child:
//                                 task != null
//                                     ? buildUploadStatus(task!)
//                                     : ElevatedButton.icon(
//                                   onPressed: () async {
//                                     final events = await controller1.pickFiles(multiple: false);
//                                     if (events.isEmpty) return;
//                                     accessFile(events.first);
//                                   },
//                                   label: Text('Upload'),
//                                   icon: Icon(
//                                     Icons.search,
//                                     size: 16,
//                                     color: Colors.white,
//                                   ),
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: colorButton,
//                                     textStyle: TextStyle(
//                                       color: Colors.black,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                 )
//
//
//                             ),
//                           ),
//                         ],
//                       ),
//                       Divider(height: 10,thickness: 1,),
//                       Expanded(
//                           child:
//                           Consumer<GeneralProvider_provider>(
//                               builder: (context, cart, child) {
//                                 return
//
//                                   ListView.builder(
//                                     itemCount: cart.coreMainModel.ListMedia!.length,
//                                     itemBuilder: (context, i) {
//
//                                       // print(cart.coreMainModel.ListMedia![i].toString());//cart.coreMainModel.ListMedia![i].toString()
//                                       // getNameFileFromFirebasePath(cart.coreMainModel.ListMedia![i].toString());
//                                       return
//                                         Column(
//                                           children: [
//                                             ListTile(
//                                               // trailing:Text('),
//                                               leading: ClipOval(
//                                                   child:
//                                                   // Image.asset(
//                                                   //   getTypeFileFromFirebasePath(cart.coreMainModel.ListMedia![i].toString()),
//                                                   //   width: 48,
//                                                   //   height: 48,
//                                                   //   fit: BoxFit.cover,
//                                                   // ),
//                                                   FadeInImage.assetNetwork(
//                                                       placeholder: 'assets/loader.gif',
//                                                       imageErrorBuilder: (context, error, stackTrace) => Image.asset(
//                                                           'assets/webimg/avatarprofile/icons8-user-not-found-30.png',
//                                                           height: 48,
//                                                           width: 48),
//                                                       image: cart.coreMainModel.ListMedia![i].toString(),
//                                                       height: 48,
//                                                       width: 48)
//                                               ),
//                                               title: InkWell(
//                                                   onTap:(){
//                                                     _launchInWebViewWithJavaScript(cart.coreMainModel.ListMedia![i]);
//                                                   },
//                                                   child: Text(getNameFileFromFirebasePath(cart.coreMainModel.ListMedia![i].toString()),style: TextStyle(color:Colors.blue),overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
//                                               // subtitle:
//                                               // Text('Jhon Willem Dav    At : 28/05/2022 10:45 AM'),
//                                               trailing: IconButton(onPressed: (){
//                                                 showDialog(
//                                                   context: context,
//                                                   builder: (BuildContext context) {
//                                                     return AlertDialog(
//                                                       title: Text('Alert Dialog'),
//                                                       content: Text("Are You Sure Want To Delete File..?"),
//                                                       actions: <Widget>[
//
//
//                                                         ElevatedButton(
//                                                           style: Styles.styleBtn,
//                                                           child: Text("نعم"),
//                                                           onPressed: () {
//                                                             //Put your code here which you want to execute on No button click.
//                                                             final provider =  Provider.of<GeneralProvider_provider>(context, listen: false);
//                                                             provider.deleteListMediaFromList(cart.coreMainModel.ListMedia![i]);
//                                                             Navigator.of(context).pop();
//                                                           },
//                                                         ),
//
//                                                         ElevatedButton(
//                                                           style: Styles.styleBtn,
//                                                           child: Text("الغاء"),
//                                                           onPressed: () {
//                                                             //Put your code here which you want to execute on Cancel button click.
//                                                             Navigator.of(context).pop();
//                                                           },
//                                                         ),
//                                                       ],
//                                                     );
//                                                   },
//                                                 );
//
//                                               },
//                                                 icon: Icon(Icons.delete),),
//                                             ),
//                                             Divider(
//                                               height: 8,
//                                               thickness: 1,
//                                               color: Colors.grey,
//                                               indent: 15,
//                                               endIndent: 15,
//                                             ),
//                                           ],
//                                         );
//
//                                     },
//                                   );
//
//
//                               })
//
//                         // ListView(   children:  lWListV(),  ),
//                       ),
//                       // SizedBox(height: 40,child: buildZone1(context),)
//                     ],
//                   ),
//                 ))));
//
//   }
// //   this._AssessmentOfEmployeeModel.ListMedia  lWListV
//   List<Widget> lWListV(List<dynamic> ld){
//     List<Widget> LW=[];
//
//     ld.forEach((element) {
//       LW.add(
//           Column(
//             children: [
//               ListTile(
//                 // trailing:Text('),
//                 leading: ClipOval(
//                   child: Image.network(
//                     'assets/webimg/ecxpng/pedefe.jpg',
//                     width: 48,
//                     height: 48,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 title: Text('himsv.pdf'),
//                 subtitle: Text(
//                     'Jhon Willem Dav  At : 28/05/2022 10:45 AM'),
//                 trailing: Icon(Icons.delete),
//               ),
//               Divider(
//                 height: 8,
//                 thickness: 1,
//                 color: Colors.grey,
//                 indent: 15,
//                 endIndent: 15,
//               ),
//             ],
//           )
//       );
//     });
//     return LW;
//   }
//   Widget buildZone1(BuildContext context) => Builder(
//     builder: (context) => DropzoneView(
//         operation: DragOperation.copy,
//         cursor: CursorType.grab,
//         onCreated: (ctrl) => controller1 = ctrl,
//         onLoaded: () => print('Zone 1 loaded'),
//         onError: (ev) => print('Zone 1 error: $ev'),
//         onHover: () {
//           setState(() => highlighted1 = true);
//         },
//         onLeave: () {
//           setState(() => highlighted1 = false);
//         },
//         onDrop: accessFile),
//   );
//   var task;
//   bool checkFile(String typeImage) {
//     bool f = false;
//     switch (typeImage.toLowerCase()) {
//       case 'pdf':
//         {
//           f = true;
//           break;
//         }
//       case 'jpg':
//         {
//           f = true;
//           break;
//         }
//       case 'jpeg':
//         {
//           f = true;
//           break;
//         }
//       case 'gif':
//         {
//           f = true;
//           break;
//         }
//       case 'svg':
//         {
//           f = true;
//           break;
//         }
//       case 'png':
//         {
//           f = true;
//           break;
//         }
//       case 'doc':
//         {
//           f = true;
//           break;
//         }
//       case 'docx':
//         {
//           f = true;
//           break;
//         }
//
//       case 'xls':
//         {
//           f = true;
//           break;
//         }
//       case 'xlsx':
//         {
//           f = true;
//           break;
//         }
//
//       case 'ppt':
//         {
//           f = true;
//           break;
//         }
//       case 'pptx':
//         {
//           f = true;
//           break;
//         }
//
//       case 'mp4':
//         {
//           f = true;
//           break;
//         }
//       case 'mov':
//         {
//           f = true;
//           break;
//         }
//
//       case 'gif':
//         {
//           f = true;
//           break;
//         }
//       case 'jpg':
//         {
//           f = true;
//           break;
//         }
//
//       case 'png':
//         {
//           f = true;
//           break;
//         }
//
//       case 'tif':
//         {
//           f = true;
//           break;
//         }
//
//       case 'bmp':
//         {
//           f = true;
//           break;
//         }
//       case 'rtf':
//         {
//           f = true;
//           break;
//         }
//
//       case 'mpeg':
//         {
//           f = true;
//           break;
//         }
//       case 'jpg':
//         {
//           f = true;
//           break;
//         }
//
//       case 'mpg':
//         {
//           f = true;
//           break;
//         }
//       case 'wmv':
//         {
//           f = true;
//           break;
//         }
//
//       case 'mp3':
//         {
//           f = true;
//           break;
//         }
//       case 'mp4':
//         {
//           f = true;
//           break;
//         }
//
//       case 'aiff':
//         {
//           f = true;
//           break;
//         }
//       case 'wav':
//         {
//           f = true;
//           break;
//         }
//
//       case 'wma':
//         {
//           f = true;
//           break;
//         }
//
//       default:
//         f = false;
//     }
//
//     return f;
//   }
//
//
//   Future<void> _launchInWebViewWithJavaScript(String url) async {
//     if (await canLaunch(url)) {
//       await launch(
//         url,
//         forceSafariVC: true,
//         forceWebView: true,
//         enableJavaScript: true,
//       );
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
//
//   Future<void> _makePhoneCall(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
//
//   String  getTypeFileFromFirebasePath(String urlFirebase) {
//
//     int start = urlFirebase.toLowerCase().indexOf("?")-6;
//     int end = start + 7;
//     String typeImageTrash = urlFirebase.toLowerCase().substring(start,end);
//     print('typeImageTrash');
//     print(typeImageTrash);
//
//     start = typeImageTrash.toLowerCase().indexOf(".")+1;
//     end = typeImageTrash.toLowerCase().indexOf("?");
//     String typeImage = typeImageTrash.toLowerCase().substring(start,end);
//     print('typeImage');
//     print(typeImage);
//
//     String f = '';
//     switch (typeImage.toLowerCase())
//     {
//       case 'pdf':
//         {
//           f = 'assets/webimg/ecxpng/pedefe.jpg';
//           break;
//         }
//       case 'jpg':
//         {
//           f = 'assets/webimg/ecxpng/jepege.jpeg';
//           break;
//         }
//       case 'jpeg':
//         {
//           f = 'assets/webimg/ecxpng/jepege.jpeg';
//           break;
//         }
//       case 'mpeg':
//         {
//           f = 'assets/webimg/ecxpng/jepege.jpeg';
//           break;
//         }
//
//
//       case 'mpg':
//         {
//           f = 'assets/webimg/ecxpng/jepege.jpeg';
//           break;
//         }
//
//       case 'gif':
//         {
//           f = 'assets/webimg/ecxpng/gifextensionlogo.png';
//           break;
//         }
//       case 'svg':
//         {
//           f = 'assets/webimg/ecxpng/svgextensionlogo.jpeg';
//           break;
//         }
//       case 'png':
//         {
//           f = 'assets/webimg/ecxpng/penege.png';
//           break;
//         }
//       case 'doc':
//         {
//           f = 'assets/webimg/ecxpng/wereoede.jpeg';
//           break;
//         }
//       case 'docx':
//         {
//           f = 'assets/webimg/ecxpng/wereoede.jpeg';
//           break;
//         }
//
//       case 'xls':
//         {
//           f = 'assets/webimg/ecxpng/eexecele.jpeg';
//           break;
//         }
//       case 'xlsx':
//         {
//           f = 'assets/webimg/ecxpng/eexecele.jpeg';
//           break;
//         }
//
//       case 'ppt':
//         {
//           f = 'assets/webimg/ecxpng/powerpoint.png';
//           break;
//         }
//       case 'pptx':
//         {
//           f = 'assets/webimg/ecxpng/powerpoint.png';
//           break;
//         }
//
//
//
//
//       case 'mp4':
//         {
//           f = 'assets/webimg/ecxpng/mp4eer.png';
//           break;
//         }
//       case 'mov':
//         {
//           f = 'assets/webimg/ecxpng/moverer.png';
//           break;
//         }
//       case 'wmv':
//         {
//           f = 'assets/webimg/ecxpng/wmveyey.png';
//           break;
//         }
//
//
//
//
//       case 'tif':
//         {
//           f = 'assets/webimg/ecxpng/tifeee.jpeg';
//           break;
//         }
//
//       case 'bmp':
//         {
//           f = 'assets/webimg/ecxpng/bmperer.png';
//           break;
//         }
//       case 'rtf':
//         {
//           f = 'assets/webimg/ecxpng/rtfxc.png';
//           break;
//         }
//
//
//
//
//       case 'mp3':
//         {
//           f = 'assets/webimg/ecxpng/mp3eew.png';
//           break;
//         }
//
//
//       case 'aiff':
//         {
//           f = 'assets/webimg/ecxpng/aiffeet.png';
//           break;
//         }
//       case 'wav':
//         {
//           f = 'assets/webimg/ecxpng/waveew.png';
//           break;
//         }
//
//       case 'wma':
//         {
//           f = 'assets/webimg/ecxpng/wmaeew.png';
//           break;
//         }
//
//       default:
//         f = 'assets/webimg/ecxpng/nonfile.png';
//     }
//
//     return f;
//   }
//   String  getNameFileFromFirebasePath(String urlFirebase) {
//
//     int start = urlFirebase.toLowerCase().indexOf("?")-20;
//     int end = urlFirebase.toLowerCase().indexOf("?");
//     String typeImageTrash = urlFirebase.toLowerCase().substring(start,end);
//     print('typeImageTrash');
//     print(typeImageTrash);
//
//
//
//
//
//
//     return typeImageTrash;
//   }
//
//
//   Future accessFile(dynamic event) async {
//     var Filename = await controller1.getFilename(event);
//     var FileMIME = await controller1.getFileMIME(event);
//     var FileSize = await controller1.getFileSize(event);
//
//     var FileData = await controller1.getFileData(event);
//     var custom_length_id = nanoid(10);
//
//     var fileType = FileMIME.split('/')[0];
//     print('file type ${fileType}');
//     print('File Size ${FileSize}');
//
//     if (checkFile(fileType.trim())) return null;
//
//     final provider =
//     Provider.of<GeneralProvider_provider>(context, listen: false);
//     task = FireBaseAPI.UploadFile(
//         '$appProfileFiles/${custom_length_id + Filename}', FileData);
//     setState(() {});
//     if (task != null) {
//       final snapshot = await task!.whenComplete(() => null);
//       final urldownload = await snapshot.ref.getDownloadURL();
//
//       provider.putListMediaFromList(urldownload);
//
//       setState(() {
//         task = null;
//       });
//     }
//
//     setState(() {
//       highlighted1 = false;
//     });
//   }
//
//   Widget buildUploadStatus(UploadTask task) => StreamBuilder<TaskSnapshot>(
//     stream: task.snapshotEvents,
//     builder: (context, snapshot) {
//       if (snapshot.hasData) {
//         final snap = snapshot.data;
//         final progress = snap!.bytesTransferred / snap.totalBytes;
//         final percentage = (progress * 100).toStringAsFixed(2);
//         return Text(
//           '${percentage} %',
//           style: TextStyle(fontSize: 16, color: Colors.black),
//         );
//       } else {
//         return Text(
//           '0%',
//           style: TextStyle(fontSize: 16, color: Colors.black),
//         );
//       }
//     },
//   );
//   Widget iconEdit() {
//     return ElevatedButton.icon(
//         style: ElevatedButton.styleFrom(
//           padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//           backgroundColor: colorButton,
//           shape: const BeveledRectangleBorder(
//               borderRadius: BorderRadius.all(Radius.circular(5))),
//         ),
//         onPressed: () async {
//           print('enter preesd1');
//           final events = await controller1.pickFiles(multiple: false);
//           print('enter preesd2');
//           if (events.isEmpty) return;
//
//           print('enter preesd3');
//           setState(() {
//             viweEdit = true;
//           });
//         },
//         icon: Icon(
//           Icons.edit,
//           size: 32,
//           color: Colors.white,
//         ),
//         label: Text('Edit Avatar'));
//   }
// }
//
//
//
//
