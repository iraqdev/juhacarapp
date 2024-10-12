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
// import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
//
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
//
//
//
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
//
// class MainAddEditSettingSchemaDetailsModelPage extends StatefulWidget {
//   const MainAddEditSettingSchemaDetailsModelPage({Key? key}) : super(key: key);
//
//   @override
//   _MainAddEditSettingSchemaDetailsModelPageState createState() => _MainAddEditSettingSchemaDetailsModelPageState();
// }
//
// class _MainAddEditSettingSchemaDetailsModelPageState extends State<MainAddEditSettingSchemaDetailsModelPage> {
//   late SettingSchemaDetailsModel
//   settingSchemaDetailsModelFormData ;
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
//     this.settingSchemaDetailsModelFormData  = provider.settingSchemaDetailsModel;
//
//     AddEditMode = provider.viewSettingSchemaDetailsModelAddEdit;
//
//     if (AddEditMode == 1) {
//
//
//       settingSchemaDetailsModelFormData.TitleProperty = 'select';
//
//       settingSchemaDetailsModelFormData.SingleOrMultiOrLock = 'select';
//
//       settingSchemaDetailsModelFormData.SelectedValueIfLock = 'select';
//
//       settingSchemaDetailsModelFormData.RequiredOrOptional = 'select';
//
//
//     }
//     lddTitleProperty = [CompoModel('select', "select")];
//     lddTitleProperty.add(CompoModel('VechileType', 'VechileType'));
//     lddTitleProperty.add(CompoModel('MakeCsr', 'MakeCsr'));
//
//     lddSingleOrMultiOrLock = [CompoModel('select', "select")];
//     lddSingleOrMultiOrLock.add(CompoModel('Single', 'Single'));
//     lddSingleOrMultiOrLock.add(CompoModel('Multi', 'Multi'));
//     lddSingleOrMultiOrLock.add(CompoModel('Lock', 'Lock'));
//
//
//     lddRequiredOrOptional = [CompoModel('select', "select")];
//     lddRequiredOrOptional.add(CompoModel('Required', 'Required'));
//     lddRequiredOrOptional.add(CompoModel('Optional', 'Optional'));
//
//
//     lddSelectedValueIfLock = [CompoModel('select', "select")];
//     lddSelectedValueIfLock.add(CompoModel('Single', 'Single'));
//     lddSelectedValueIfLock.add(CompoModel('Multi', 'Multi'));
//     lddSelectedValueIfLock.add(CompoModel('Lock', 'Lock'));
//
//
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
//               child: _buildTitlePropertyField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildSingleOrMultiOrLockField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildSelectedValueIfLockField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildRequiredOrOptionalField,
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
//      String  idint  IndexString  TitlePropertyString  SingleOrMultiOrLockString  SelectedValueIfLockString  RequiredOrOptional
//    */
//
//
//
//
//   List<CompoModel> lddTitleProperty =[];
//   Widget get _buildTitlePropertyField {
//     List<String> LID =[];
//     lddTitleProperty.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//         child: FormField<String>(
//           // 1
//           initialValue: lddTitleProperty
//               .firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, settingSchemaDetailsModelFormData.TitleProperty))
//               .name,
//           onSaved: (String? val) =>
//           settingSchemaDetailsModelFormData.TitleProperty = val.toString(),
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
//                     settingSchemaDetailsModelFormData.getTransEnAr(
//                         'TitleProperty',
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
//                                   settingSchemaDetailsModelFormData.getTransEnAr(
//                                       'TitleProperty',
//                                       AppLocalizations.of(context)!
//                                           .localeName
//                                           .toString()) +
//                                       "* ",style: new TextStyle(
//                                   color: Colors.black, fontSize: 18)),
//                               value: settingSchemaDetailsModelFormData
//                                   .TitleProperty, //?? 'select',
//                               isDense: true,
//                               onChanged: (String? newValue) {
//                                 setState(() {
//                                   settingSchemaDetailsModelFormData.TitleProperty =
//                                       newValue.toString();
//                                 });
//                                 state.didChange(newValue.toString());
//                               },
//                               items: lddTitleProperty.map((CompoModel map) {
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
//           validator: _validateTitlePropertyDropDown,
//         ));
//   }
//
//
//   String? _validateTitlePropertyDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   List<CompoModel> lddSingleOrMultiOrLock =[];
//   Widget get _buildSingleOrMultiOrLockField {
//     List<String> LID =[];
//     lddSingleOrMultiOrLock.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//         child: FormField<String>(
//           // 1
//           initialValue: lddSingleOrMultiOrLock
//               .firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, settingSchemaDetailsModelFormData.SingleOrMultiOrLock))
//               .name,
//           onSaved: (String? val) =>
//           settingSchemaDetailsModelFormData.SingleOrMultiOrLock = val.toString(),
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
//                     settingSchemaDetailsModelFormData.getTransEnAr(
//                         'SingleOrMultiOrLock',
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
//                                   settingSchemaDetailsModelFormData.getTransEnAr(
//                                       'SingleOrMultiOrLock',
//                                       AppLocalizations.of(context)!
//                                           .localeName
//                                           .toString()) +
//                                       "* ",style: new TextStyle(
//                                   color: Colors.black, fontSize: 18)),
//                               value: settingSchemaDetailsModelFormData
//                                   .SingleOrMultiOrLock, //?? 'select',
//                               isDense: true,
//                               onChanged: (String? newValue) {
//                                 setState(() {
//                                   settingSchemaDetailsModelFormData.SingleOrMultiOrLock =
//                                       newValue.toString();
//                                 });
//                                 state.didChange(newValue.toString());
//                               },
//                               items: lddSingleOrMultiOrLock.map((CompoModel map) {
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
//           validator: _validateSingleOrMultiOrLockDropDown,
//         ));
//   }
//
//
//   String? _validateSingleOrMultiOrLockDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   List<CompoModel> lddSelectedValueIfLock =[];
//   Widget get _buildSelectedValueIfLockField {
//     List<String> LID =[];
//     lddSelectedValueIfLock.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//         child: FormField<String>(
//           // 1
//           initialValue: lddSelectedValueIfLock
//               .firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, settingSchemaDetailsModelFormData.SelectedValueIfLock))
//               .name,
//           onSaved: (String? val) =>
//           settingSchemaDetailsModelFormData.SelectedValueIfLock = val.toString(),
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
//                     settingSchemaDetailsModelFormData.getTransEnAr(
//                         'SelectedValueIfLock',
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
//                                   settingSchemaDetailsModelFormData.getTransEnAr(
//                                       'SelectedValueIfLock',
//                                       AppLocalizations.of(context)!
//                                           .localeName
//                                           .toString()) +
//                                       "* ",style: new TextStyle(
//                                   color: Colors.black, fontSize: 18)),
//                               value: settingSchemaDetailsModelFormData
//                                   .SelectedValueIfLock, //?? 'select',
//                               isDense: true,
//                               onChanged: (String? newValue) {
//                                 setState(() {
//                                   settingSchemaDetailsModelFormData.SelectedValueIfLock =
//                                       newValue.toString();
//                                 });
//                                 state.didChange(newValue.toString());
//                               },
//                               items: lddSelectedValueIfLock.map((CompoModel map) {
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
//           validator: _validateSelectedValueIfLockDropDown,
//         ));
//   }
//
//
//   String? _validateSelectedValueIfLockDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//   List<CompoModel> lddRequiredOrOptional =[];
//   Widget get _buildRequiredOrOptionalField {
//     List<String> LID =[];
//     lddRequiredOrOptional.forEach((element) {
//       LID.add(element.id.toString());
//     });
//     return Container(
//         width: 292,
//         height: 120,
//         decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
//         child: FormField<String>(
//           // 1
//           initialValue: lddRequiredOrOptional
//               .firstWhere((element) =>
//           element.id ==
//               ChkSelectItemID(
//                   LID, settingSchemaDetailsModelFormData.RequiredOrOptional))
//               .name,
//           onSaved: (String? val) =>
//           settingSchemaDetailsModelFormData.RequiredOrOptional = val.toString(),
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
//                     settingSchemaDetailsModelFormData.getTransEnAr(
//                         'RequiredOrOptional',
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
//                                   settingSchemaDetailsModelFormData.getTransEnAr(
//                                       'RequiredOrOptional',
//                                       AppLocalizations.of(context)!
//                                           .localeName
//                                           .toString()) +
//                                       "* ",style: new TextStyle(
//                                   color: Colors.black, fontSize: 18)),
//                               value: settingSchemaDetailsModelFormData
//                                   .RequiredOrOptional, //?? 'select',
//                               isDense: true,
//                               onChanged: (String? newValue) {
//                                 setState(() {
//                                   settingSchemaDetailsModelFormData.RequiredOrOptional =
//                                       newValue.toString();
//                                 });
//                                 state.didChange(newValue.toString());
//                               },
//                               items: lddRequiredOrOptional.map((CompoModel map) {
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
//           validator: _validateRequiredOrOptionalDropDown,
//         ));
//   }
//
//
//   String? _validateRequiredOrOptionalDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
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
//       provider.setViewSettingSchemaDetailsModelAddEdit(0,new SettingSchemaDetailsModel.fromMapID('', SettingSchemaDetailsModel.staticToJsonID()));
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
//         await basicInfoFun.AddNewDataToDB(SettingSchemaDetailsModel.staticNameCollection(),settingSchemaDetailsModelFormData.toJson());
//         setState(() {
//           beginSave=false;
//         });
//
//         provider.setViewSettingSchemaDetailsModelAddEdit(0,new SettingSchemaDetailsModel.fromMapID('', SettingSchemaDetailsModel.staticToJsonID()));
//
//
//       }else{
//         setState(() {
//           beginSave=true;
//         });
//         print('beginEdit');
//
//         await basicInfoFun.UpdateDBColDocDat(SettingSchemaDetailsModel.staticNameCollection(),settingSchemaDetailsModelFormData .id,settingSchemaDetailsModelFormData .toJsonWithOutImage());
//
//         setState(() {
//           beginSave=false;
//         });
//         //toJsonWithOutImage
//         provider.setViewSettingSchemaDetailsModelAddEdit(0,new SettingSchemaDetailsModel.fromMapID('', SettingSchemaDetailsModel.staticToJsonID()));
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
//
//
//