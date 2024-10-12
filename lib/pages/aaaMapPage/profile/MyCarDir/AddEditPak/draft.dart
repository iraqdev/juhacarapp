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
// import 'package:juhacar/model/juhacarModels/MyVehicleModel.dart';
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
// class MainAddEditMyVehicleModelPage extends StatefulWidget {
//   const MainAddEditMyVehicleModelPage({Key? key}) : super(key: key);
//
//   @override
//   _MainAddEditMyVehicleModelPageState createState() => _MainAddEditMyVehicleModelPageState();
// }
//
// class _MainAddEditMyVehicleModelPageState extends State<MainAddEditMyVehicleModelPage> {
//   late MyVehicleModel
//   myVehicleModelFormData ;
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
//     this.myVehicleModelFormData  = provider.myVehicleModel;
//
//     AddEditMode = provider.viewMyVehicleModelAddEdit;
//
//     if (AddEditMode == 1) {
//
//
//
//     }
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
//               child: _buildUserIdField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildLCDField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildVehicleTypeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildBodyStyleField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildMakeBrandField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildVehicleModelField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildYearMakeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildCarColorField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildRegionalSpecificationsField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildExternalSpecificationsField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildInternalSpecificationsField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildFuelTypeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildTransmissionTypeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildPaintConditionField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildChassisConditionField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildOdometerField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildCountryField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildDrivingTrainField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildCylinderField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildEngineSizeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildEngineTypeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildTypePlateNumberField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildDamageTypeField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildCustomsStatusField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildVINChassisNumberField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildnikeNameField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildSweetForUsedField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child:
//
//               UploadListUrlAttachGalleryOfImagesProviderField
//                 (
//                   title:
//                   myVehicleModelFormData.getTransEnAr('GalleryOfImages',
//                       AppLocalizations.of(context)!.localeName.toString())
//               ),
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
//
//
//
//   Widget get _buildExternalSpecificationsField {
//     return Row(
//       children: [
//         Checkbox(
//             checkColor: Colors.white,
//             activeColor: Colors.red,
//             visualDensity: VisualDensity.compact,
//             value: myVehicleModelFormData.ExternalSpecifications,
//             onChanged: (value) {
//               setState(() {
//                 myVehicleModelFormData.ExternalSpecifications = value;
//                 //state.didChange(value);
//                 print(myVehicleModelFormData.ExternalSpecifications);
//               });
//             }),
//         Text(
//           myVehicleModelFormData.getTransEnAr('ExternalSpecifications',
//               AppLocalizations.of(context)!.localeName.toString()) +
//               "*",
//           softWrap: true,
//         ),
//       ],
//     );
//   }
//
//   Widget get _buildInternalSpecificationsField {
//     return Row(
//       children: [
//         Checkbox(
//             checkColor: Colors.white,
//             activeColor: Colors.red,
//             visualDensity: VisualDensity.compact,
//             value: myVehicleModelFormData.InternalSpecifications,
//             onChanged: (value) {
//               setState(() {
//                 myVehicleModelFormData.InternalSpecifications = value;
//                 //state.didChange(value);
//                 print(myVehicleModelFormData.InternalSpecifications);
//               });
//             }),
//         Text(
//           myVehicleModelFormData.getTransEnAr('InternalSpecifications',
//               AppLocalizations.of(context)!.localeName.toString()) +
//               "*",
//           softWrap: true,
//         ),
//       ],
//     );
//   }
//
//
//   Widget get _buildOdometerField {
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
//                   myVehicleModelFormData.getTransEnAr('Odometer',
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
//                     initialValue:  myVehicleModelFormData.Odometer.toString(),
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
//                     onSaved: (String? val) =>  myVehicleModelFormData.Odometer = int.parse(val.toString()),
//                     validator: _validateOdometer,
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
//   String? _validateOdometer(String? input) {
//
//     final isDigitsOnly = int.tryParse(input.toString());
//     return isDigitsOnly == null
//         ? 'Input needs to be digits only'
//         : null;
//
//   }
//   Widget get _buildVINChassisNumberField {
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
//                   myVehicleModelFormData.getTransEnAr('VINChassisNumber',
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
//                     myVehicleModelFormData.VINChassisNumber.toString(),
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
//                     onSaved: (String? val) => myVehicleModelFormData.VINChassisNumber = val.toString(),
//                     validator: _validateVINChassisNumber,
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
//   String? _validateVINChassisNumber(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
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
//       provider.setViewMyVehicleModelAddEdit(0,new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));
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
//         await basicInfoFun.AddNewDataToDB(MyVehicleModel.staticNameCollection(),myVehicleModelFormData.toJson());
//         setState(() {
//           beginSave=false;
//         });
//
//         provider.setViewMyVehicleModelAddEdit(0,new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));
//
//
//       }else{
//         setState(() {
//           beginSave=true;
//         });
//         print('beginEdit');
//
//         await basicInfoFun.UpdateDBColDocDat(MyVehicleModel.staticNameCollection(),myVehicleModelFormData .id,myVehicleModelFormData .toJsonWithOutImage());
//
//         setState(() {
//           beginSave=false;
//         });
//         //toJsonWithOutImage
//         provider.setViewMyVehicleModelAddEdit(0,new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));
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
// class UploadListUrlAttachGalleryOfImagesProviderField extends StatefulWidget {
//
//   final String title;
//   const UploadListUrlAttachGalleryOfImagesProviderField({Key? key,required this.title}) : super(key: key);
//
//   @override
//   _UploadListUrlAttachGalleryOfImagesProviderFieldState createState() =>
//       _UploadListUrlAttachGalleryOfImagesProviderFieldState();
// }
//
// class _UploadListUrlAttachGalleryOfImagesProviderFieldState extends State<UploadListUrlAttachGalleryOfImagesProviderField> {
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
//                                     itemCount: cart.myVehicleModel.GalleryOfImages!.length,
//                                     itemBuilder: (context, i) {
//
//                                       // print(cart.myVehicleModel.GalleryOfImages![i].toString());//cart.myVehicleModel.GalleryOfImages![i].toString()
//                                       // getNameFileFromFirebasePath(cart.myVehicleModel.GalleryOfImages![i].toString());
//                                       return
//                                         Column(
//                                           children: [
//                                             ListTile(
//                                               // trailing:Text('),
//                                               leading: ClipOval(
//                                                   child:
//                                                   // Image.asset(
//                                                   //   getTypeFileFromFirebasePath(cart.myVehicleModel.GalleryOfImages![i].toString()),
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
//                                                       image: cart.myVehicleModel.GalleryOfImages![i].toString(),
//                                                       height: 48,
//                                                       width: 48)
//                                               ),
//                                               title: InkWell(
//                                                   onTap:(){
//                                                     _launchInWebViewWithJavaScript(cart.myVehicleModel.GalleryOfImages![i]);
//                                                   },
//                                                   child: Text(getNameFileFromFirebasePath(cart.myVehicleModel.GalleryOfImages![i].toString()),style: TextStyle(color:Colors.blue),overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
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
//                                                             provider.deleteGalleryOfImagesFromList(cart.myVehicleModel.GalleryOfImages![i]);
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
// //   this._AssessmentOfEmployeeModel.GalleryOfImages  lWListV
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
//       provider.putGalleryOfImagesFromList(urldownload);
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
