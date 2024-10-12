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
// import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
//
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
//
// import "package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart";
// import 'package:date_format/date_format.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
//
//
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
//
// class MainAddEditSubLinkModelPage extends StatefulWidget {
//   const MainAddEditSubLinkModelPage({Key? key}) : super(key: key);
//
//   @override
//   _MainAddEditSubLinkModelPageState createState() => _MainAddEditSubLinkModelPageState();
// }
//
// class _MainAddEditSubLinkModelPageState extends State<MainAddEditSubLinkModelPage> {
//   late SubLinkModel
//   subLinkModelFormData ;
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
//     getDatalistDropDownMenuItemItemDropDwon();
//
//
//     this.subLinkModelFormData  = provider.subLinkModel;
//
//     AddEditMode = provider.viewSubLinkModelAddEdit;
//
//     if (AddEditMode == 1) {
//
//       subLinkModelFormData.IdParentMasterProperty = 'select';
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
//   Future getDatalistDropDownMenuItemItemDropDwon()async {
//
//
//     print('getDatalistDropDownMenuItemItemDropDwon');
//
//     final DBProvider = Provider.of<dataBaseProvider>(context,listen: false);
//
//     print('DBProvider');
//
//     lddlistDropDownMenuItem = await DBProvider.getlistDropDownMenuItemServiceFutureList();
//
//     if(lddlistDropDownMenuItem!=null &&  lddlistDropDownMenuItem!.isNotEmpty)
//     {
//       buildlistlistDropDownMenuItemDropDownMenuItem();
//     }
//
//   }
//   List<listDropDownMenuItem>? lddlistDropDownMenuItem;
//   List<DropdownMenuItem<listDropDownMenuItem>> listlistDropDownMenuItemDropDownMenuItem = [];
//
//   buildlistlistDropDownMenuItemDropDownMenuItem(){
//     if(lddlistDropDownMenuItem!=null &&  lddlistDropDownMenuItem!.isNotEmpty)
//     {
//       listDropDownMenuItem pm = new listDropDownMenuItem.fromMapID('select', listDropDownMenuItem.staticToJsonID());
//       pm.id='select';
//       pm.ATitleProperty = 'select';
//
//       lddlistDropDownMenuItem!.insert(0, pm);
//       lddlistDropDownMenuItem!.forEach((element) {
//         DropdownMenuItem<listDropDownMenuItem> fdpm =  new DropdownMenuItem<listDropDownMenuItem>(
//           value: element,
//           child:
//           element.ATitleProperty=='select'?
//           Text(element.ATitleProperty.toString(),
//               style: new TextStyle(color:Colors.grey,fontSize: 16))
//               :
//           Text(element.ATitleProperty.toString(),
//               style: new TextStyle(color:Colors.black,fontSize: 18)),
//
//         );
//
//         listlistDropDownMenuItemDropDownMenuItem.add(fdpm);
//       });
//       setState(() {
//
//       });
//     }
//   }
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
//               child:
//               lddlistDropDownMenuItem!= null && lddlistDropDownMenuItem!.length>0?
//               _buildIdParentMasterPropertyField
//                   :
//               Text('Load')
//               ,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildParentMasterPropertyField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildIdMainValueField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildMainValueField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildIdSubValueField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildIdMainSubLinkField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildSubValueField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildIdParentSubPropertyField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildParentSubPropertyField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildIdParentMainSubLinkField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildLCDField,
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
//      String  idint  IndexString  IdParentMasterPropertyString  ParentMasterPropertyString  IdMainValueString  MainValueString  IdSubValueString  IdMainSubLinkString  SubValueString  IdParentSubPropertyString  ParentSubPropertyString  IdParentMainSubLinkDateTime  LCD
//    */
//
//
//
//
//   Widget get _buildIdParentMasterPropertyField {
//     // TODO 8: Wrap the Column with a FormField<bool>
//     List<String> LID =[];
//     lddlistDropDownMenuItem!.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//
//         child: lddlistDropDownMenuItem == null ||
//             lddlistDropDownMenuItem!.isEmpty
//             ? CircularProgressIndicator()
//             : FormField<listDropDownMenuItem>(
//           // 1
//           initialValue: lddlistDropDownMenuItem!.firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, subLinkModelFormData.IdParentMasterProperty)),
//           onSaved: (listDropDownMenuItem? val) =>
//           subLinkModelFormData.IdParentMasterProperty = val!.id,
//           builder: (FormFieldState<listDropDownMenuItem> state) {
//             // 2
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.only(
//                       top: 4.0, bottom: 4.0, left: 8),
//                   child: Text(
//                     subLinkModelFormData.getTransEnAr(
//                         'IdParentMasterProperty',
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
//                     height:45,
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                         border:
//                         Border.all(color: Colors.grey, width: 0.5),
//                         borderRadius:
//                         BorderRadius.all(Radius.circular(9))),
//                     child: Padding(
//                       padding: const EdgeInsets.all(2.0),
//                       child:
//                       DropdownButtonHideUnderline(
//                         child: new DropdownButton<listDropDownMenuItem>(
//                           dropdownColor: Colors.white, //<
//                           focusColor: Colors.white,
//                           value: lddlistDropDownMenuItem!.firstWhere(
//                                   (element) =>
//                               element.id ==
//                                   ChkSelectItemID(
//                                       LID,
//                                       subLinkModelFormData
//                                           .IdParentMasterProperty)),
//                           isDense: true,
//                           onChanged: (listDropDownMenuItem? newValue)
//                           {
//                             setState(() {
//                               subLinkModelFormData
//                                   .IdParentMasterProperty =
//                                   newValue!.id.toString();
//                             });
//                             state.didChange(newValue);
//                           },
//                           items: listlistDropDownMenuItemDropDownMenuItem,
//                         ),
//                       ),
//                     ),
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
//               ],
//             );
//           },
//           // 7
//           validator:_validateIdParentMasterProperty,
//         ));
//   }
//
//
//   String? _validateIdParentMasterProperty(listDropDownMenuItem? prod) {
//
//     if(prod==null) return 'املئ الحقل null';
//
//     if (prod.ATitleProperty == 'select')
//       return 'املئ الحقل select';
//     // else if (Name.isEmpty)
//     //   return 'املئ الحقل';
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
//       provider.setViewSubLinkModelAddEdit(0,new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID()));
//
//
//     }
//   }
//
//
//   // BasicInfoFun basicInfoFun = new BasicInfoFun();
//   // Future _doRegister() async {
//   //
//   //   final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
//   //
//   //
//   //
//   //
//   //   if (_key.currentState!.validate()
//   //
//   //
//   //   ) {
//   //
//   //     _key.currentState!.save();
//   //
//   //     if (AddEditMode == 1) {
//   //
//   //
//   //       setState(() {
//   //         beginSave=true;
//   //       });
//   //
//   //
//   //
//   //
//   //
//   //
//   //       await basicInfoFun.AddNewDataToDB(SubLinkModel.staticNameCollection(),subLinkModelFormData.toJson());
//   //       setState(() {
//   //         beginSave=false;
//   //       });
//   //
//   //       provider.setViewSubLinkModelAddEdit(0,new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID()));
//   //
//   //
//   //     }else{
//   //       setState(() {
//   //         beginSave=true;
//   //       });
//   //       print('beginEdit');
//   //
//   //       await basicInfoFun.UpdateDBColDocDat(SubLinkModel.staticNameCollection(),subLinkModelFormData .id,subLinkModelFormData .toJsonWithOutImage());
//   //
//   //       setState(() {
//   //         beginSave=false;
//   //       });
//   //       //toJsonWithOutImage
//   //       provider.setViewSubLinkModelAddEdit(0,new SubLinkModel.fromMapID('', SubLinkModel.staticToJsonID()));
//   //
//   //     }
//   //   }
//   //
//   // }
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
//
//
//