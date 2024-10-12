// import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
// import 'package:juhacar/MyToFromServer/admin_service.dart';
// import 'package:juhacar/MyToFromServer/uploadservices/getAllMIMEhttpType.dart';
// import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
// import 'package:juhacar/SocketServices/socket.dart';
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/model/OrganizationModel.dart';
// import 'package:juhacar/model/userapp.dart';
// // import 'package:juhacar/myService/FireBaseAPI.dart';
// import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:juhacar/provider/dataBaseProvider.dart';
// // import 'package:cloud_functions/cloud_functions.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// class MainAddEditPage extends StatefulWidget {
//   const MainAddEditPage({Key? key}) : super(key: key);
//
//   @override
//   _MainAddEditPageState createState() => _MainAddEditPageState();
// }
//
// class _MainAddEditPageState extends State<MainAddEditPage> {
//   late UserApp UserAppFormData;
//   int AddEditMode = 0;
//   bool beginSave=false;
//   final FocusNode _nameFocusNode = FocusNode();
//   // TODO 2: Add a GlobalKey
//   final GlobalKey<FormState> _key = GlobalKey<FormState>();
//
//   Admin_Services admin_Services = Admin_Services();
//   String token="";
//   bool loadf=false;
//   bool isNotHaveImage = false;
//   late SocketService socketService;
//   @override
//   void initState() {
//     super.initState();
//     final myUsersApp_Provider =
//     Provider.of<MyUsersApp_Provider>(context, listen: false);
//     loadf=false;
//     token = myUsersApp_Provider.userApp.token.toString();
//     final provider = Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);
//
//     this.UserAppFormData = provider.userApp;
//     AddEditMode = provider.viewMainAddEdit;
//     // if (AddEditMode == 1) {
//       // UserAppFormData.NameOrganization='';
//       // UserAppFormData.websiteOrganization='https://google.com';
//     UserAppFormData.role==null||  UserAppFormData.role!.isEmpty ? UserAppFormData.role = 'select':UserAppFormData.role = UserAppFormData.role;
//     UserAppFormData.GenderUser==null||  UserAppFormData.GenderUser!.isEmpty ? UserAppFormData.GenderUser = 'select':UserAppFormData.GenderUser = UserAppFormData.GenderUser;
//     socketService = Provider.of<SocketService>(context, listen: false);
//     // UserAppFormData.GenderUser = 'select';
//     // }
//   }
//
//  Future getDataOrganizationItemDropDwon()async {
//
//
//     print('getDataOrganizationItemDropDwon');
//
//    final DBProvider = Provider.of<dataBaseProvider>(context,listen: false);
//
//    print('DBProvider');
//
//    try{
//      final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//      lp = await DBProvider.getOrganizationModelServiceFutureListWithNull(myUsersApp_Provider.userApp.token.toString());
//
//    }catch(exp){
//      lp=[];
//    }
//
//    if(lp!=null &&  lp!.isNotEmpty)
//    {
//      buildlistOrganizationDropDownMenuItem();
//      }
//
//  }
//   List<OrganizationModel>? lp =[];
//  List<DropdownMenuItem<OrganizationModel>> listOrganizationDropDownMenuItem = [];
//
//   buildlistOrganizationDropDownMenuItem(){
//     if(lp!=null &&  lp!.isNotEmpty)
//     {
//       OrganizationModel pm = new OrganizationModel.fromMapID('select', OrganizationModel.staticToJsonID());
//       pm.id='select';
//       pm.NameOrganization = 'select';
//
//       lp!.insert(0, pm);
//       lp!.forEach((element) {
//         DropdownMenuItem<OrganizationModel> fdpm =  new DropdownMenuItem<OrganizationModel>(
//           value: element,
//           child: new Text(element.NameOrganization.toString(),
//               style: new TextStyle(color: Colors.black)),
//         );
//
//         listOrganizationDropDownMenuItem.add(fdpm);
//       });
//       setState(() {
//
//       });
//     }
//   }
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
//             // if (isNotHaveImage == true)
//             //   Padding(
//             //     padding: const EdgeInsets.all(defaultPadding),
//             //     child: Text(
//             //       'رجاءً قم برفع الصورة',
//             //       style: TextStyle(color: Colors.redAccent, fontSize: 12),
//             //     ),
//             //   ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildUserNameField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildEmailField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildMobileField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildBirthDayUserField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildGenderField,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: _buildRoleField,
//             ),
//
//             if(UserAppFormData.role =='StoreKeeper')
//             Padding(
//               padding: const EdgeInsets.all(defaultPadding),
//               child: chklistlorCimaline,
//             ),
//
//             SizedBox(height: defaultPadding),
//             beginSave==true
//             ?Image.asset('assets/loader.gif')
//             :rowAction()
//           ],
//         ),
//       ),
//     );
//   }
//
//
//   Widget get _buildUserNameField {
//     return TextFormField(
//       initialValue: UserAppFormData.NameUser,
//       // autovalidateMode: AutovalidateMode.always,
//       // TODO 4: Change to a TextFormField
//       decoration: InputDecoration(labelText: "Name User*"),
//       // TODO 5: Add onSaved and validator methods
//       onSaved: (String? val) =>
//           UserAppFormData.NameUser = val.toString(),
//       validator: _validateName,
//       // TODO 9: Add autofocus
//       // autofocus: true,
//       // TODO 10: Add a focusNode
//       // focusNode: _nameFocusNode,
//     );
//   }
//
//   Widget get _buildEmailField {
//     return TextFormField(
//       // TODO 4: Change to a TextFormField
//       initialValue: UserAppFormData.EmailUser,
//       decoration: InputDecoration(labelText: "Email*"),
//       // TODO 5: Add onSaved and validator methods
//       onSaved: (String? val) =>
//           UserAppFormData.EmailUser = val.toString(),
//       validator: _validateEMAIL,
//     );
//   }
//
//
//   Widget get _buildMobileField {
//     return TextFormField(
//       // TODO 4: Change to a TextFormField
//       initialValue: UserAppFormData.MobileUser,
//       decoration: InputDecoration(labelText: "Mobil*"),
//       // TODO 5: Add onSaved and validator methods
//       onSaved: (String? val) =>
//       UserAppFormData.MobileUser = val.toString(),
//       validator: _validateMobile,
//     );
//   }
//
//
//   Widget get _buildBirthDayUserField {
//     return TextFormField(
//       initialValue: UserAppFormData.BirthDayUser,
//       // TODO 4: Change to a TextFormField
//       decoration: InputDecoration(labelText: "BirthDay User*"),
//       // TODO 5: Add onSaved and validator methods
//       onSaved: (String? val) =>
//       UserAppFormData.BirthDayUser = val.toString(),
//       validator: _validateName,
//     );
//   }
//
//
//   Widget get _buildGenderField {
//     // TODO 8: Wrap the Column with a FormField<bool>
//     return FormField<String>(
//       // 1
//         initialValue: UserAppFormData.GenderUser??'select',
//         onSaved: (String? val) =>
//         UserAppFormData.GenderUser = val.toString(),
//         builder: (FormFieldState<String> state) {
//           // 2
//           return Column(
//             children: <Widget>[
//               new InputDecorator(
//                 decoration: const InputDecoration(
//                   contentPadding: EdgeInsets.all(0.0),
//                   labelText: 'Gender Gende*',
//                   // errorText: '_errorText',
//                 ),
//                 // isEmpty: UserAppFormData.CountryOrganization == null,
//
//                 child: DropdownButtonHideUnderline(
//                   child:   DropdownButton<String>(
//                       isExpanded:true,
//                       hint:   Text("Select Gender"),
//                       value: UserAppFormData.GenderUser??'select',
//                       isDense: true,
//                       onChanged: (String? newValue) {
//                         setState(() {
//                           UserAppFormData.GenderUser =
//                               newValue.toString();
//                         });
//                         state.didChange(newValue.toString());
//                       },
//                       items: genderModelList.map((GenderModel map) {
//                         return new DropdownMenuItem<String>(
//                           value: map.name,
//                           child: new Text(map.name,
//                               style: new TextStyle(color: Colors.black)),
//                         );
//                       }).toList()),
//                 ),
//               ),
//               if (state.isValid == false)
//                 Text(
//                   '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
//                   style: TextStyle(color: Colors.redAccent),
//                 )
//             ],
//           );
//         },
//         // 7
//         validator: _validateDropDown //(val) => _validateDropDown(val),
//     );
//   }
//   Widget get _buildRoleField {
//     // TODO 8: Wrap the Column with a FormField<bool>
//     return FormField<String>(
//       // 1
//         initialValue: UserAppFormData.role??'select',
//         onSaved: (String? val) =>
//         UserAppFormData.role = val.toString(),
//         builder: (FormFieldState<String> state) {
//           // 2
//           return Column(
//             children: <Widget>[
//               new InputDecorator(
//                 decoration: const InputDecoration(
//                   contentPadding: EdgeInsets.all(0.0),
//                   labelText: 'Role*',
//                   // errorText: '_errorText',
//                 ),
//                 // isEmpty: UserAppFormData.CountryOrganization == null,
//
//                 child: DropdownButtonHideUnderline(
//                   child:   DropdownButton<String>(
//                       isExpanded:true,
//                       hint:   Text("Select Role"),
//                       value: UserAppFormData.role??'select',
//                       isDense: true,
//                       onChanged: (String? newValue) {
//                         setState(() {
//                           UserAppFormData.role =
//                               newValue.toString();
//                         });
//                         state.didChange(newValue.toString());
//                       },
//                       items: roleModelList.map((RoleModel map) {
//                         return new DropdownMenuItem<String>(
//                           value: map.name,
//                           child: new Text(map.name,
//                               style: new TextStyle(color: Colors.black)),
//                         );
//                       }).toList()),
//                 ),
//               ),
//               if (state.isValid == false)
//                 Text(
//                   '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
//                   style: TextStyle(color: Colors.redAccent),
//                 )
//             ],
//           );
//         },
//         // 7
//         validator: _validateDropDown //(val) => _validateDropDown(val),
//     );
//   }
//
//   Widget get _buildCimalineIDField {
//     // TODO 8: Wrap the Column with a FormField<bool>
//     return lp==null || lp!.isEmpty?
//         CircularProgressIndicator():
//       FormField<OrganizationModel>(
//       // 1
//         initialValue: lp!.firstWhere((element) => element.id==getStringID(UserAppFormData.OrganizationID)) ,
//         onSaved: (OrganizationModel? val) =>
//         UserAppFormData.OrganizationID = val!.id,
//         builder: (FormFieldState<OrganizationModel> state) {
//           // 2
//           return Column(
//             children: <Widget>[
//               new InputDecorator(
//                 decoration: const InputDecoration(
//                   contentPadding: EdgeInsets.all(0.0),
//                   labelText: 'Prod.Comp.*',
//                   // errorText: '_errorText',
//                 ),
//                 // isEmpty: UserAppFormData.CountryOrganization == null,
//
//                 child: DropdownButtonHideUnderline(
//                   child:   DropdownButton<OrganizationModel>(
//                     isExpanded:true,
//                       hint:   Text("Select Prod.Comp."),
//                       value:  lp!.firstWhere((element) => element.id==  getStringID(UserAppFormData.OrganizationID)) ,
//                       isDense: true,
//                       onChanged: (OrganizationModel? newValue) {
//                         setState(() {
//                           UserAppFormData.OrganizationID =newValue!.id.toString();
//                         });
//                         state.didChange(newValue);
//                       },
//                       items: listOrganizationDropDownMenuItem,
//                 ),
//               ),
//               ),
//               if (state.isValid == false)
//                 Text(
//                   '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
//                   style: TextStyle(color: Colors.redAccent),
//                 )
//             ],
//           );
//         },
//         // 7
//         validator: _validateDropDownObject //(val) => _validateDropDown(val),
//     );
//   }
//
//   // ListOtherRoleFull lorFull = new ListOtherRoleFull();
//   Widget get chklistlorFull{
//     return new ListView.builder(
//         shrinkWrap:true,
//         itemCount:this.UserAppFormData.otherRoleFull!.entries.length,// inputslorFull.length,
//         itemBuilder: (BuildContext context, int index){
//           return new Card(
//             child: new Container(
//               padding: new EdgeInsets.all(10.0),
//               child: new Column(
//                 children: <Widget>[
//                   new CheckboxListTile(
//                       value: this.UserAppFormData.otherRoleFull!.entries.elementAt(index).value,
//                       title: new Text(' ${this.UserAppFormData.otherRoleFull!.entries.elementAt(index).key}'),
//                       controlAffinity: ListTileControlAffinity.leading,
//                       onChanged:(bool? val){ItemChangelorFull(val, index);}
//                   )
//                 ],
//               ),
//             ),
//           );
//
//         }
//     );
//   }
//   void ItemChangelorFull(bool? val,int index){
//     setState(() {
//       this.UserAppFormData.otherRoleFull![this.UserAppFormData.otherRoleFull!.entries.elementAt(index).key]   = val??false;
//     });
//   }
//   // List<bool> inputslorFull = [true,true,false,false];
//
//
//
//   // ListOtherRoleCimaline lorCimaline = new ListOtherRoleCimaline();
//   Widget get chklistlorCimaline{
//     return new ListView.builder(
//         shrinkWrap:true,
//         itemCount: this.UserAppFormData.otherRoleJuhacar!.entries.length,
//         itemBuilder: (BuildContext context, int index){
//           return new Card(
//             child: new Container(
//               padding: new EdgeInsets.all(10.0),
//               child: new Column(
//                 children: <Widget>[
//                   new CheckboxListTile(
//                       value: this.UserAppFormData.otherRoleJuhacar!.entries.elementAt(index).value,
//                       title: new Text(' ${this.UserAppFormData.otherRoleJuhacar!.entries.elementAt(index).key}'),
//                       controlAffinity: ListTileControlAffinity.leading,
//                       onChanged:(bool? val){ItemChangelorCimaline(val, index);}
//                   )
//                 ],
//               ),
//             ),
//           );
//
//         }
//     );
//   }
//   void ItemChangelorCimaline(bool? val,int index){
//     setState(() {
//       this.UserAppFormData.otherRoleJuhacar![this.UserAppFormData.otherRoleJuhacar!.entries.elementAt(index).key]   = val??false;
//     });
//   }
//
//
//
//
//
//
//
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateName(String? Name) {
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
//   //^(http:\/\/www\.|https:\/\/www\.|http:\/\/|https:\/\/)[a-z0-9]+([\-\.]{1}[a-z0-9]+)*\.[a-z]{2,5}(:[0-9]{1,5})?(\/.*)?$
//   // Valid if we get a well-formed and non-empty email address
//   String? _validateEMAIL(String? emil) {
//     // Add the following line to set focus to the email field
//     RegExp regex = RegExp(
//         r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
//     // // Add the following line to set focus to the email field
//     // if (email!.isEmpty || !regex.hasMatch(email));
//     // 2
//     if (emil!.isEmpty)
//       return 'املئ الحقل';
//     else if (!regex.hasMatch(emil))
//       return "That doesn't look like an email address";
//     else
//       // 4
//       return null;
//   }
//
//   String? _validateMobile(String? emil) {
//     // Add the following line to set focus to the email field
//     RegExp regex = RegExp(
//         r'(^(?:[+0]9)?[0-9]{10,12}$)');
//     // // Add the following line to set focus to the email field
//     // if (email!.isEmpty || !regex.hasMatch(email));
//     // 2
//     if (emil!.isEmpty)
//       return 'املئ الحقل';
//     else if (!regex.hasMatch(emil))
//       return "Please enter valid mobile number";
//     else
//       return null;
//   }
//
//
//   String? _validateDropDown(String? Name) {
//     if (Name!.trim() == 'select')
//       return 'املئ الحقل';
//     else if (Name.isEmpty)
//       return 'املئ الحقل';
//     else
//       // 4
//       return null;
//   }
//
//   String? _validateDropDownObject(OrganizationModel? prod) {
//
//     if(prod==null) return 'املئ الحقل null';
//
//     if (prod.NameOrganization == 'select')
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
//   Widget rowAction() {
//     return Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [ActionWid(AddEditMode==1?"Add":"Edit", 1), ActionWid("الغاء", 2)]);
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
//           gotoAction(doCancel,context);
//         },
//         child: Text(title),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: doCancel == 1
//               ? flag
//                   ? Colors.greenAccent
//                   : Colors.green
//               : flag
//                   ? Colors.redAccent
//                   : Colors.red, // This is what you need!
//         ),
//       ),
//     );
//   }
//
//   Future gotoAction(int doCancel,context) async {
//     setState(() {
//       flag = !flag;
//     });
//     print('enter gotoAction');
//     if (doCancel == 1) {
//       _doRegister(context);
//     } else if (doCancel == 2){
//       final provider = Provider.of<ManageUsersAppAddEditBuffer_Provider>(
//           context,
//           listen: false);
//       // if (AddEditMode == 1) {
//       // OrganizationModel organizationModel = provider.organizationModel;
//       // organizationModel.datatoUpload = FileData;
//       provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
//       // }
//
//     }
//   }
//
//
//   MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();
//   Future _doRegister(context) async {
//     // After the first attempt to save, turn on autovalidate to give quicker feedback to the user
//     // setState(() => _autovalidate = true); // <-- Add this line
//     print('enter regster');
//     // TODO 3: Add validation and saving here
//     final provider = Provider.of<ManageUsersAppAddEditBuffer_Provider>(context,
//         listen: false);
//     UserApp userAppToAddFromUpload = provider.userApp;
//
//     setState(() {
//       //AddEditMode==2?isNotHaveImage =  false: isNotHaveImage =  userAppToAddFromUpload.datatoUpload != null ? false : true;
//
//       isNotHaveImage =  false;
//     });
//     if (_key.currentState!.validate() && !isNotHaveImage) {
//       // Commit the field values to their variables
//       _key.currentState!.save();
//       final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//
//       if (AddEditMode == 1) {
//
//
//         String headerB64 = uint8ListTob64(userAppToAddFromUpload.datatoUpload!);
//
//         String Filename = userAppToAddFromUpload.urlImageAvatar.toString();
//
//         String contenttype= GetAllTypeMIMEhttpContent(Filename);
//         print(' print(contenttype)');
//         print(contenttype);
//         if(contenttype=='image/jpeg' || contenttype=='image/png'){
//
//         }
//         setState(() {
//           beginSave=true;
//         });
//         print('beginEdit');
//
//         UserAppFormData.password='F00tb@ll';
//       String  id =   await admin_Services.AddNewUser(
//             UserApp.staticNameCollection(),
//             UserAppFormData.toJsonAddNew(),
//             myUsersApp_Provider.userApp.token.toString(),
//             [
//               // {headerB64, Filename, contenttype}
//             ],
//             // FileSize
//             context);
//
//
//         setState(() {
//           beginSave=false;
//         });
//         //toJsonWithOutImage
//         provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
//
//       }else{
//         setState(() {
//           beginSave=true;
//         });
//         print('beginEdit');
//
//         String id = await admin_Services.UpdateUserWithOutAvatar(UserApp.staticNameCollection(),UserAppFormData.id.toString(),UserAppFormData.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString(),context);
//
//
//         setState(() {
//           beginSave=false;
//         });
//       //toJsonWithOutImage
//         provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
//
//       }
//     }
//
//   }
//
//   // String _response = 'No answer';
//
//
//
//   final genderModelList = [
//     GenderModel('0', "select"),
//     GenderModel('1', "Male"),
//     GenderModel('2', "Female"),
//     GenderModel('3', "Other")
//   ];
//
//   final roleModelList = [
//     RoleModel('0', "select"),
//     //developer
//     // RoleModel('1', "developer"),
//     RoleModel('2', "FullAdmin"),
//     // RoleModel('3', "StoreKeeper"),
//
//
//
//
//   ];
// }
//
// String getStringID(String? cimalineID) {
//
//  if(cimalineID==null || cimalineID.isEmpty) return 'select';
//  return cimalineID;
// }
//
//
//
// class GenderModel {
//   String id;
//   String name;
//   @override
//   String toString() {
//     return '$id $name';
//   }
//
//   GenderModel(this.id, this.name);
// }
//
//
// class RoleModel {
//   String id;
//   String name;
//   @override
//   String toString() {
//     return '$id $name';
//   }
//
//   RoleModel(this.id, this.name);
// }
