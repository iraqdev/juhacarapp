//
// import 'package:juhacar/MyToFromServer/admin_service.dart';
// import 'package:juhacar/SocketServices/socket.dart';
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/constants/global_variables.dart';
// import 'package:juhacar/model/userapp.dart';
// import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:juhacar/styles.dart';
// import 'package:url_launcher/url_launcher_string.dart';
//
// class ListViewUserManagerPage extends StatefulWidget {
//   const ListViewUserManagerPage({Key? key}) : super(key: key);
//
//   @override
//   State<ListViewUserManagerPage> createState() => _ListViewUserManagerPageState();
// }
//
// class _ListViewUserManagerPageState extends State<ListViewUserManagerPage> {
//
//   Admin_Services admin_Services = Admin_Services();
//   List<UserApp> lUserApp=[];
//   late  MyUsersApp_Provider myUsersApp_Provider;
//   String token="";
//   bool loadf=false;
//   late SocketService socketService;
//   @override
//   void initState() {
//     super.initState();
//     getData('', '\"dob\" Desc',0,10,'',null);
//   }
//
//   Future<void> getData(String role,String sortAsce,int page ,int limite,String searchText,Map<String,dynamic>? searchExpr) async {
//     myUsersApp_Provider =
//     Provider.of<MyUsersApp_Provider>(context, listen: false);
//     loadf=false;
//     token = myUsersApp_Provider.userApp.token.toString();
//     List<UserApp>?  lUserAppf = await admin_Services.getAllUserDyn( context,
//         UserApp.staticNameCollection(),
//         UserApp.staticNameCollection(),
//         role,
//         sortAsce,
//         page,
//         limite,
//         searchText,
//         searchExpr,
//         token);
//     if(  lUserAppf.isNotEmpty){
//       lUserApp= lUserAppf;
//     }
//     loadf=true;
//     setState(() {
//
//     });
//     // socketService = Provider.of<SocketService>(context, listen: false);
//     // socketService.socket.on('manageuser', _listenMessage);
//   }
//
//   void _listenMessage(dynamic data) {
//     try{
//
//
//     if (data['typeAct'] == 'Add') {
//       UserApp msj =   UserApp.fromMap(  data['DataOpj'] );
//       setState(() {
//         lUserApp.insert(0, msj);
//       });
//       // msj.anim.forward();
//     }else if (data['typeAct'] == 'delete') {
//       // UserApp msj =   UserApp.fromMap( data['DataOpj'] );
//       setState(() {
//         lUserApp.removeWhere((element) => element.id.toString()==data['_id']);
//       });
//       // msj.anim.forward();
//     }else if (data['typeAct'] == 'update') {
//       UserApp msj =   UserApp.fromMap(data['DataOpj'] );
//       setState(() {
//         int i=lUserApp.indexWhere((element) => element.id==msj.id);
//         lUserApp.removeAt(i);
//         lUserApp.insert(i, msj);
//         // lUserApp.re(0, msj);
//       });
//       // msj.anim.forward();
//     }
//     }catch(exp){
//       print(exp.toString());
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     final providerAddEditBufferProvider =
//         Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);
//
//     return Container(
//       padding: EdgeInsets.all(defaultPadding),
//       decoration: const BoxDecoration(
//         color: secondaryColor,
//         borderRadius:   BorderRadius.all(Radius.circular(10)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//       loadf==true?
//       lUserApp.isNotEmpty
//                     ?
//                        SizedBox(
//                         width: double.infinity,
//                         child: DataTable(
//                           horizontalMargin: 0,
//                           dataRowHeight: 90,
//                           columnSpacing: defaultPadding,
//                           columns:const [
//                             DataColumn(
//                               label: Text("User Name"),
//                             ),
//                             DataColumn(
//                               label: Text("Role"),
//                             ),
//
//                             DataColumn(
//                               label: Padding(
//                                 padding:   EdgeInsets.fromLTRB(8, 0, 4, 0),
//                                 child: Icon(
//                                   Icons.edit,
//                                   color: Colors.yellow,
//                                 ),
//                               ),
//                             ),
//                             DataColumn(
//                               label: Padding(
//                                 padding:   EdgeInsets.fromLTRB(8, 0, 4, 0),
//                                 child: Icon(
//                                   Icons.delete,
//                                   color: Colors.red,
//                                 ),
//                               ),
//                             ),
//                           ],
//                           rows: List.generate(
//                             lUserApp.length,
//                             (index) => allUserDataRow(lUserApp[index],
//                                 providerAddEditBufferProvider, context,admin_Services , token),
//                           ),
//                         ),
//                       )
//                     :Text('No users')
//                     : const CircularProgressIndicator()
//
//         ],
//       ),
//     );
//   }
//
//
//     Future<void> _launchInWebViewWithJavaScript(String url) async {
//       if (await canLaunchUrlString(url)) {
//         await launchUrlString(
//           url,
//           // forceSafariVC: true,
//           // forceWebView: true,
//           // enableJavaScript: true,
//         );
//       } else {
//         throw 'Could not launch $url';
//       }
//     }
//
//     Future<void> _makePhoneCall(String url) async {
//       if (await canLaunchUrlString(url)) {
//         await launchUrlString(url);
//       } else {
//         throw 'Could not launch $url';
//       }
//     }
//
//     DataRow allUserDataRow(
//         UserApp userApp,ManageUsersAppAddEditBuffer_Provider providerAddEditBufferProvider, context,Admin_Services admin_Services ,String token) {
//       bool actionDo = false;
//       return DataRow(
//         cells: [
//           DataCell(
//             Row(
//               children: [
//                 Flexible(
//                     child:
//
//                     Image.network(
//                       '${firebaseUploadPublicUrl(userApp.urlImageAvatar.toString())}',
//                       loadingBuilder: (BuildContext context, Widget child,
//                           ImageChunkEvent? loadingProgress) {
//                         if (loadingProgress == null) {
//                           return child;
//                         }
//                         return Center(
//                           child: CircularProgressIndicator(
//                             value: loadingProgress.expectedTotalBytes != null
//                                 ? loadingProgress.cumulativeBytesLoaded /
//                                 loadingProgress.expectedTotalBytes!
//                                 : null,
//                           ),
//                         );
//                       },
//                           fit: BoxFit.fitHeight,
//                         errorBuilder: (context, exception, stackTrack) => Icon(Icons.error,size: 32,),
//                                               height: 32,
//                                               width: 32,
//                                           // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
//                           headers: {
//                           'Content-Type': 'application/json; charset=UTF-8',
//                           'x-auth-token':token,
//                           },)
//
//
//       ),
//                 Flexible(
//                     child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: defaultPadding, vertical: defaultPadding),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               userApp.NameUser ?? 'No name',
//                               overflow: TextOverflow.ellipsis,
//                               maxLines: 1,
//                               softWrap: false,
//                             ),
//                             Text(
//                               userApp.EmailUser ?? 'No Email',
//                               overflow: TextOverflow.ellipsis,
//                               maxLines: 1,
//                               softWrap: false,
//                             ),
//                             RichText(
//                                 overflow: TextOverflow.ellipsis,
//                                 maxLines: 1,
//                                 softWrap: false,
//                                 text:   TextSpan(children: [
//                                   TextSpan(
//                                     text: userApp.MobileUser ?? 'No Mobile',
//                                     style:  const TextStyle(color: Colors.blue),
//                                     recognizer:   TapGestureRecognizer()
//                                       ..onTap = () {
//                                         if (kIsWeb == false) {
//                                           _makePhoneCall(userApp.MobileUser!);
//                                         }
//                                       },
//                                   ),
//                                 ])),
//                             // Text(organizationModel.websiteOrganization!),
//                           ],
//                         ))),
//               ],
//             ),
//           ),
//           DataCell(Text(userApp.role.toString(),
//               overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
//
//           DataCell(IconButton(
//             icon: const Icon(Icons.edit),
//             onPressed: () async {
//               providerAddEditBufferProvider.setViewMainAddEdit(
//                   0,   UserApp.fromMapID('', UserApp.staticToJsonID()));
//               await   Future.delayed( const Duration(milliseconds: 500), () {
//                 providerAddEditBufferProvider.setViewMainAddEdit(2, userApp);
//               });
//             },
//           )),
//           DataCell(providerAddEditBufferProvider.userApp.isBusyForDelete == true && providerAddEditBufferProvider.userApp.id == userApp.id
//               ?SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
//               : IconButton(
//             icon:const Icon(Icons.delete),
//             onPressed: () {
//               showDialog(
//                 context: context,
//                 builder: (BuildContext context) {
//                   return AlertDialog(
//                     title: const  Text("Alert!!"),
//                     content: const  Text("هل انت متاكد"),
//                     actions: <Widget>[
//                       ElevatedButton(
//                         style: Styles.styleBtn,
//                         child: const  Text("نعم"),
//                         onPressed: () async {
//                           Navigator.of(context).pop();
//                           providerAddEditBufferProvider.deleteUserAppTrue(userApp);
//                          bool res = await  admin_Services.DeleteUser(userApp.id.toString(),token,context);
//                          if(res==true){
//                            providerAddEditBufferProvider.deleteUserAppFalse(userApp);
//
//                          }else{
//                            providerAddEditBufferProvider.deleteUserAppFalse(userApp);
//                          }
//
//                           //deleteFileCloudFun
//                         },
//                       ),
//                       ElevatedButton(
//                         style: Styles.styleBtn,
//                         child: const  Text("الغاء"),
//                         onPressed: () {
//                           Navigator.of(context).pop();
//                         },
//                       ),
//                     ],
//                   );
//                 },
//               );
//             },
//           ))
//         ],
//       );
//     }
//
//
// }
//
//
