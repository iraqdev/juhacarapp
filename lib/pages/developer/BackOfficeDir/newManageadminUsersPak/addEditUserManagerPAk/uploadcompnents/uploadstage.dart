// import 'package:juhacar/MyToFromServer/uploadservices/UploadUint8list_Services.dart';
// import 'package:juhacar/MyToFromServer/admin_service.dart';
// import 'package:juhacar/MyToFromServer/uploadservices/getAllMIMEhttpType.dart';
// import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/model/droped_file.dart';
// import 'package:juhacar/model/userapp.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
//
// import 'package:flutter/material.dart';
// import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
// import 'package:nanoid/nanoid.dart';
// import 'package:provider/provider.dart';
// import 'package:uuid/uuid.dart';
// var uuid = Uuid();
// class UploadSettingImageWed extends StatefulWidget {
//   final ValueChanged<DroppedFile> onDroppedFile;
//   const UploadSettingImageWed({Key? key, required this.onDroppedFile})
//       : super(key: key);
//
//   @override
//   _UploadSettingImageWedState createState() => _UploadSettingImageWedState();
// }
//
// class _UploadSettingImageWedState extends State<UploadSettingImageWed> {
//   late DropzoneViewController controller1;
//   String message1 = 'Drop something here';
//   bool highlighted1 = false;
//   final colorButton = Colors.green.shade300;
//   bool viweEdit = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       alignment: Alignment.center,
//       height: 180,
//       width: 350,
//       color: highlighted1 ? Colors.red : Colors.transparent,
//       child: Stack(
//         children: [
//           // DropzoneView(
//           //     operation: DragOperation.copy,
//           //     cursor: CursorType.grab,
//           //
//           //     onCreated: (ctrl) => controller1 = ctrl,
//           //     onLoaded: () => print('Zone 1 loaded'),
//           //     onError: (ev) => print('Zone 1 error: $ev'),
//           //     onHover: () {
//           //       setState(() => highlighted1 = true);
//           //     },
//           //     onLeave: () {
//           //       setState(() => highlighted1 = false);
//           //     },
//           //     onDrop: accessFile),
//           DropzoneView(
//             onCreated: (controller) {
//               controller1 = controller;
//               print('Dropzone controller created');
//             },
//             onDrop: accessFile,
//             onDropMultiple: (files) => print('Dropped ${files!.length} files'),
//           ),
//           Center(
//               child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Icons.cloud_upload,
//                 size: 60,
//                 color: Colors.white,
//               ),
//               Text('Drop Here \n or', textAlign: TextAlign.center),
//               const SizedBox(height: 12),
//               // Row(mainAxisAlignment: MainAxisAlignment.center,children: [
//               //
//               // ],),
//               Padding(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
//                   child: ElevatedButton.icon(
//                     onPressed: () async {
//                       print('press');
//                       // final events = await controller1.pickFiles(multiple: false);
//                       try {
//                         final filesEvents = await controller1.pickFiles();
//                         if (filesEvents.isNotEmpty) {
//                           accessFile(filesEvents.first);
//                         }
//                       } catch (e) {
//                         print(e.toString());
//                         // TODO
//                       }
//                       // if (events.isEmpty) return;
//                       // accessFile(events.first);
//                     },
//                     label: Text('اضغط لتحديد الصورة'),
//                     icon: Padding(
//                       padding: const EdgeInsets.symmetric(
//                           vertical: 4, horizontal: 0),
//                       child: Icon(
//                         Icons.search,
//                         size: 16,
//                         color: Colors.white,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: colorButton,
//                       textStyle: TextStyle(
//                         color: Colors.black,
//                         fontSize: 16,
//                       ),
//                     ),
//                   )),
//
//               if(task == null )
//               const SizedBox(height: 4),
//               if(task == null )
//               Text('اقصى حد ممكن رفعه خمسة ميكا بايت',style: TextStyle(color: Colors.yellow,fontSize: 12),),
//               if(task != null )
//               const SizedBox(height: 4),
//               // if(task != null )
//               // buildUploadStatus(task!)
//             ],
//           )),
//         ],
//       ),
//     );
//   }
//
//   Widget buildZone1(BuildContext context) => Builder(
//         builder: (context) => DropzoneView(
//             operation: DragOperation.copy,
//             cursor: CursorType.grab,
//
//             onCreated: (ctrl) => controller1 = ctrl,
//             onLoaded: () => print('Zone 1 loaded'),
//             onError: (ev) => print('Zone 1 error: $ev'),
//             onHover: () {
//               setState(() => highlighted1 = true);
//             },
//             onLeave: () {
//               setState(() => highlighted1 = false);
//             },
//             onDrop: accessFile),
//       );
//   var task;
//   Future accessFile(dynamic event) async {
//
//
// //
//
//   //
//
//     // String mimeStr = lookupMimeType(_path);
//
//
//     var Filename = await controller1.getFilename(event);
//     var FileMIME = await controller1.getFileMIME(event);
//     var FileSize = await controller1.getFileSize(event);
//
//     var FileData = await controller1.getFileData(event);
//     var FileUrl = await controller1.createFileUrl(event);
//
//     var custom_length_id = nanoid(10);
//
//     var fileType = FileMIME.split('/')[0];
//     print('file type ${fileType}');
//     print('File Size ${FileSize}');
//
//     // if(fileType.trim()!='image' || FileSize>6000000)
//     //   return null;
//
//     final provider =  Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);
//     if (provider.viewMainAddEdit == 1) {
//
//
//       print(custom_length_id + Filename);
//       UserApp userApp = provider.userApp;
//       userApp.datatoUpload = FileData;
//       userApp.urlImageAvatar = (custom_length_id + Filename);
//
//       provider.setUserApp(userApp);
//
//       final droppedFile = DroppedFile(
//           url: FileUrl,
//           name: Filename,
//           mime: FileMIME,
//           bytes: FileSize,
//           data: FileData);
//       widget.onDroppedFile(droppedFile);
//
//     } else {
//
//
//       print('else');
//       final myUsersApp_Provider =
//       Provider.of<MyUsersApp_Provider>(context, listen: false);
//       final manageUsersAppAddEditBuffer_Provider =
//       Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);
//       // UploadUint8List_Services uploadUint8List_Services = UploadUint8List_Services();
//       // List<String> ls = await uploadUint8List_Services.uploadUint8ListImageReturnlistPath([FileData], myUsersApp_Provider.userApp.token.toString(), Filename,FileMIME,FileSize);
//       Admin_Services admin_services = new Admin_Services();
//       String headerB64 = uint8ListTob64(FileData);
//
//       Filename =  (custom_length_id + Filename);
//
//       String contenttype= GetAllTypeMIMEhttpContent(Filename);
//       print(' print(contenttype)');
//       print(contenttype);
//       if(contenttype=='image/jpeg' || contenttype=='image/png'){
//         await  admin_services.UpdateUserImageB64SDBColUser(
//             UserApp.staticNameCollection(),
//             manageUsersAppAddEditBuffer_Provider.userApp.id.toString(),
//             {"urlImageAvatar":Filename},
//             myUsersApp_Provider.userApp.token.toString(),
//             headerB64,
//             Filename,
//             contenttype,
//             FileSize,
//             context
//         );
//       }else{
//         print(contenttype);
//         print('not image');
//       }
//
//
//       provider.setViewMainAddEdit( 0, new UserApp.fromMapID('', UserApp.staticToJsonID()));
//     }
//
//     setState(() {
//       highlighted1 = false;
//     });
//   }
//
//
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
