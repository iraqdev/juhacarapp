// //oldVertical_Viewer_Reels
//
// // ignore_for_file: must_be_immutable
//
//
// import 'package:camera/camera.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:juhacar/constants/global_variables.dart';
// import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
// import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
// import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
// import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
// import 'package:juhacar/ramiwork/app_constants/localData.dart';
// import 'package:juhacar/ramiwork/screen/reels/camera_reels_screen.dart';
// import 'package:juhacar/widgets/MyStrokeText.dart';
// import 'package:provider/provider.dart';
// import 'package:share_plus/share_plus.dart';
//
// import 'ADDADS_ImageViewer.dart';
// import 'AddADS_PanoramaViewer.dart';
// import 'AddAds_video_reels_player_screen.dart';
//
// class oldVertical_Viewer_Reels extends StatefulWidget {
//   final List<CoreMainModel> lcoreMainModel;
//
//   final int startIndex;
//
//   const oldVertical_Viewer_Reels(
//       {Key? key, required this.lcoreMainModel, required this.startIndex})
//       : super(key: key);
//
//   @override
//   State<oldVertical_Viewer_Reels> createState() => _oldVertical_Viewer_ReelsState();
// }
//
// class _oldVertical_Viewer_ReelsState extends State<oldVertical_Viewer_Reels> {
//   late MyUsersApp_Provider myUsersApp_Provider;
//   // late GeneralProvider_provider generalProvider;
//   late GSpecialLocalDataProvider gSpecialLocalDataProvider;
//   // late StoresModel storeModel =
//   //     StoresModel.fromMap(StoresModel.staticToJsonID());
//   List<CoreMainModel> listCoreMainToReels = [];
//
//
//   @override
//   void initState() {
//     super.initState();
//
//     myUsersApp_Provider =
//         Provider.of<MyUsersApp_Provider>(context, listen: false);
//     // generalProvider =
//     //     Provider.of<GeneralProvider_provider>(context, listen: false);
//     gSpecialLocalDataProvider =
//         Provider.of<GSpecialLocalDataProvider>(context, listen: false);
//     // storeModel =
//     //     StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
//
//     try {
//       listCoreMainToReels = widget.lcoreMainModel.toList();
//     } catch (exp) {}
//   }
//
//   TextStyle textStyle1 = const TextStyle(
//     color: Colors.white,
//     fontSize: 15,
//   );
//
//
//   bool likeBtnSwitch = false, dislikeBtnSwitch = false, subscribeSwitch = false;
//   String subscribeText = 'Subscribe';
//
//   void showAlertDialog(BuildContext context, int index) {
//     Widget cancelButton = TextButton(
//       child: const Text(
//         'Cancel',
//         style: TextStyle(
//           fontSize: 18,
//           color: Colors.black,
//         ),
//       ),
//       onPressed: () {
//         Navigator.of(context).pop();
//       },
//     );
//     Widget continueButton = TextButton(
//       child: const Text(
//         'Unsubscribe',
//         style: TextStyle(
//           fontSize: 18,
//           color: Colors.black,
//         ),
//       ),
//       onPressed: () {
//         setState(() {
//           subscribeText = 'Subscribe';
//
//           subscribeSwitch = false;
//         });
//         Navigator.of(context).pop();
//       },
//     );
//
//     AlertDialog alert = AlertDialog(
//       content: Text(
//         'Unsubscribe from\n@${listCoreMainToReels[index].StoreId.toString()}?',
//         style: const TextStyle(fontSize: 19),
//       ),
//       actions: [
//         cancelButton,
//         continueButton,
//       ],
//     );
//
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return alert;
//       },
//     );
//   }
//
//   bool isPauseVideo = false;
//   @override
//   void deactivate() {
//     // TODO: implement deactivate
//     super.deactivate();
//     isPauseVideo = true;
//   }
//
//   // @override
//   // bool get wantKeepAlive => true;
//
//   @override
//   Widget build(BuildContext context) {
//
//     return (listCoreMainToReels.isNotEmpty)
//         ? Scaffold(
//       backgroundColor: Colors.black38,
//             body:
//             PageView.builder(
//               //to make the whole page scrollable
//               itemCount: listCoreMainToReels.length,
//               controller: PageController(
//
//                   initialPage: widget.startIndex, viewportFraction: 1),
//               scrollDirection: Axis.vertical,
//               itemBuilder: (context, index) {
//                 return Stack(
//                   //to put all other elements on top of the video
//                   children: [
//                     (isPauseVideo)
//                         ? const SizedBox()
//                         : ViewerWidget(listCoreMainToReels[index].ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())), index),
//                    // Positioned(child: child)
//
//                     //all stacked options
//                     Directionality(
//                       textDirection: TextDirection.rtl,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         mainAxisSize: MainAxisSize.max,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           //upper options row
//
//                           Container(
//                             margin: const EdgeInsets.only(
//                                 top: 40, left: 10, right: 10),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 // back-arrow + shorts-heading row
//                                 GestureDetector(
//                                   onTap: () async {
//                                     LocalData.cameras =
//                                         await availableCameras();
//
//                                     Future.delayed(
//                                         const Duration(milliseconds: 200), () {
//                                       //your code goes here
//                                       setState(() {
//                                         isPauseVideo = true;
//                                       });
//                                     }).then((value) => {
//                                           if (mounted)
//                                             {
//                                               Navigator.of(context)
//                                                   .push(MaterialPageRoute(
//                                                     builder: (context) =>
//                                                         const CameraReelsScreen(),
//                                                   ))
//                                                   .then((value) => {
//                                                         setState(() {
//                                                           isPauseVideo = false;
//                                                         })
//                                                       })
//                                             }
//                                         });
//                                   },
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.center,
//                                       // mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Container(
//                                           alignment: Alignment.center,
//                                           width: 64,
//                                           height: 40,
//                                           decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(50),
//                                               color: Colors.black
//                                                   .withOpacity(0.4)),
//                                           child: IconButton(
//                                             onPressed: () {
//                                               Navigator.of(context).pop();
//                                             },
//                                             icon: const Icon(
//                                               CupertinoIcons.arrow_right,
//                                               color: Colors.white,
//                                               size: 22,
//                                             ),
//                                           ),
//                                         ),
//
//                                         //
//                                         // Container(
//                                         //   alignment: Alignment.center,
//                                         //   width: 127,
//                                         //   height: 40,
//                                         //   decoration: BoxDecoration(
//                                         //       borderRadius:
//                                         //       BorderRadius.circular(50),
//                                         //       color: Colors.black.withOpacity(0.4)),
//                                         //   child: Row(
//                                         //     crossAxisAlignment:
//                                         //     CrossAxisAlignment.center,
//                                         //     mainAxisAlignment:
//                                         //     MainAxisAlignment.center,
//                                         //     children: [
//                                         //       Container(
//                                         //         margin: const EdgeInsets.all(5),
//                                         //         height: 20,
//                                         //         width: 20,
//                                         //         child: SvgPicture.asset(
//                                         //             ImageLinksConstant.addVideoIcon,
//                                         //             fit: BoxFit.fitWidth),
//                                         //       ),
//                                         //       const Text(
//                                         //         'انشاء مقطع',
//                                         //         style: TextStyle(
//                                         //           color: Colors.white,
//                                         //           fontSize: 16,
//                                         //         ),
//                                         //       ),
//                                         //     ],
//                                         //   ),
//                                         // )
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//
//                                 // //search + camera + menu row
//                                 // IconButton(
//                                 //   onPressed: () {},
//                                 //   icon: CircleAvatar(
//                                 //     backgroundColor: Colors.black,
//                                 //     backgroundImage: NetworkImage(  listCoreMediaTable[index].UserId.pic),
//                                 //     radius: 20,
//                                 //   ),
//                                 // ),
//                               ],
//                             ),
//                           ),
//
//                           //lower-operations row
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 vertical: 40, horizontal: 15),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               mainAxisSize: MainAxisSize.max,
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 //video content details
//                                 Column(
//                                   mainAxisAlignment: MainAxisAlignment.end,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     // userprofile details
//                                     Container(
//                                       width:
//                                           (MediaQuery.of(context).size.width /
//                                                   4) *
//                                               3,
//                                       child: Row(
//                                         children: [
//                                           Container(
//                                             width: 50,
//                                             height: 50 ,
//                                             decoration: BoxDecoration(
//                                               shape: BoxShape.circle,
//                                               // color: Colors.yellow
//                                               image:
//                                               DecorationImage(
//                                                 image:
//                                               listCoreMainToReels[index].StoreImgLogo !=null ?
//                                                 Image.network(
//                                                   //userApp.urlImageAvatar!.filename.toString()
//                                                   // '$imageload${"thumbnail"+storeModel.StroeLogoImg!.filename.toString()}',
//                                                   '$imageload${'thumbnail'}${listCoreMainToReels[index].StoreImgLogo!.filename.toString()}',
//                                                   loadingBuilder:
//                                                       (BuildContext context,
//                                                       Widget child,
//                                                       ImageChunkEvent?
//                                                       loadingProgress) {
//                                                     if (loadingProgress ==
//                                                         null) {
//                                                       return child;
//                                                     }
//                                                     return Center(
//                                                       child:
//                                                       CircularProgressIndicator(
//                                                         value: loadingProgress
//                                                             .expectedTotalBytes !=
//                                                             null
//                                                             ? loadingProgress
//                                                             .cumulativeBytesLoaded /
//                                                             loadingProgress
//                                                                 .expectedTotalBytes!
//                                                             : null,
//                                                       ),
//                                                     );
//                                                   },
//                                                   // fit: BoxFit.contain,
//                                                   errorBuilder: (context,
//                                                       exception,
//                                                       stackTrack) =>
//                                                       Icon(
//                                                         Icons.error,
//                                                         size: 32,
//                                                       ),
//                                                   // height: 114,
//                                                   // width: 114,
//                                                   // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
//                                                   headers: {
//                                                     'Content-Type':
//                                                     'application/json; charset=UTF-8',
//                                                     'x-auth-token':
//                                                     myUsersApp_Provider
//                                                         .userApp.token
//                                                         .toString(),
//                                                   },
//                                                 ).image
//                                               :
//                                                 AssetImage('assets/juhacarimg/car.png')
//                                                 ,
//                                                 fit: BoxFit.cover,
//                                               )
//                                             )
//                                           ),
//                                           Expanded(
//                                             child:
//                                             Column(
//                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                               children: [
//                                                 Padding(
//                                                   padding: EdgeInsets.symmetric(
//                                                       horizontal: 5),
//                                                   child: StrokeText(
//                                                     text: listCoreMainToReels[index].StoreName.toString()
//                                                         .toString(),
//                                                     textSize: 16,
//                                                     textColor: Colors.white,
//                                                     strokeColor: Colors.black.withOpacity(0.8),
//                                                     strokeWidth: 2,
//                                                   ),
//                                                   // Text(
//                                                   //   storeModel.TitleStore.toString(), // widget.coreMainModel.StoreId.toString(),
//                                                   //   overflow: TextOverflow.ellipsis,
//                                                   //   style: TextStyle(
//                                                   //     color: Colors.white,
//                                                   //     fontSize: 16,
//                                                   //     fontWeight: FontWeight.bold,
//                                                   //   ),
//                                                   // ),
//                                                 ),
//                                                 // InkWell(
//                                                 //   onTap: () {
//                                                 //     if (subscribeSwitch) {
//                                                 //       // showAlertDialog(context, index);
//                                                 //     } else {
//                                                 //       setState(() {
//                                                 //         subscribeText = 'Subscribed';
//                                                 //
//                                                 //         subscribeSwitch = true;
//                                                 //       });
//                                                 //     }
//                                                 //   },
//                                                 //   child: Container(
//                                                 //     width: 67,
//                                                 //     height: 24,
//                                                 //     alignment: Alignment.center,
//                                                 //     margin: const EdgeInsets.only(left: 8),
//                                                 //     decoration: BoxDecoration(
//                                                 //       color: Colors.black.withOpacity(0.4),
//                                                 //       border: Border.all(
//                                                 //           color: Colors.white, width: 1),
//                                                 //       borderRadius:
//                                                 //       BorderRadius.circular(8),
//                                                 //     ),
//                                                 //     child: const Text(
//                                                 //       "متابعة",
//                                                 //       style: TextStyle(
//                                                 //         color: Colors.white,
//                                                 //         fontSize: 14,
//                                                 //       ),
//                                                 //     ),
//                                                 //   ),
//                                                 // ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(vertical: 2.0),
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(3),
//                                             color: Colors.black.withOpacity(0.4)),
//                                         child: Padding(
//                                           padding: EdgeInsets.symmetric(horizontal: 8),
//                                           child: Text(
//                                           gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((elementDepartment) => elementDepartment.Department.toString()== listCoreMainToReels[index].DepartmentId.toString(),orElse: ()=> new SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID())).DepartmentAr.toString(),
//                                             // widget.coreMainModel.CategoryId
//                                             //     .toString(),
//                                             textDirection: TextDirection.rtl,
//                                             textAlign: TextAlign.right,
//                                             style: TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(vertical: 2.0),
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                             borderRadius:
//                                             BorderRadius.circular(3),
//                                             color: Colors.black.withOpacity(0.4)),
//                                         child: Padding(
//                                           padding: EdgeInsets.symmetric(horizontal: 8),
//                                           child: Text(
//                                             gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere((elementDepartment) => elementDepartment.Categories.toString()== listCoreMainToReels[index].CategoryId.toString(),orElse: ()=> new SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID())).CategoriesAr.toString(),
//                                             // widget.coreMainModel.CategoryId
//                                             //     .toString(),
//                                             textDirection: TextDirection.rtl,
//                                             textAlign: TextAlign.right,
//                                             style: TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(vertical: 2.0),
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                             borderRadius:
//                                             BorderRadius.circular(3),
//                                             color: Colors.black.withOpacity(0.4)),
//                                         child: Padding(
//                                           padding: EdgeInsets.symmetric(horizontal: 8),
//                                           child: Text(
//                                             listCoreMainToReels[index].Title.toString(),
//                                             // widget.coreMainModel.CategoryId
//                                             //     .toString(),
//                                             textDirection: TextDirection.rtl,
//                                             textAlign: TextAlign.right,
//                                             style: TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 //like + dislike + comments + share options
//                                 Container(
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(9),
//                                       color: Colors.black.withOpacity(0.4)),
//                                   child:
//                                   Column(
//                                     children: [
//                                       //like btn
//                                       Padding(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 10),
//                                         child: InkWell(
//                                           onTap: () {
//                                             setState(() {
//                                               // if (likeBtnSwitch) {
//                                               //   likeBtnSwitch = false;
//                                               //   listCoreMediaTable[index]
//                                               //       .reaction.count--;
//                                               //   Colors.white;
//                                               // } else {
//                                               //   likeBtnSwitch = true;
//                                               //   listCoreMediaTable[index]
//                                               //       .reaction.count++;
//                                               //   Colors.blue;
//                                               //   if (dislikeBtnSwitch) {
//                                               //     Colors.white;
//                                               //   }
//                                               // }
//                                             });
//                                           },
//                                           child: Column(
//                                             children: [
//                                               SizedBox(
//                                                 height: 28,
//                                                 width: 28,
//                                                 child: SvgPicture.asset(
//                                                     ImageLinksConstant.likeIcon,
//                                                     fit: BoxFit.fitWidth),
//                                               ),
//                                               Text(
//                                                 'reaction', // listCoreMediaTable[index].reaction.count.toString(),
//                                                 style: textStyle1,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//
//                                       //comment btn
//                                       Padding(
//                                         padding:
//                                             const EdgeInsets.only(bottom: 10),
//                                         child: InkWell(
//                                           // onTap: (){
//                                           //   setState(() {
//                                           //     //open modal box
//                                           //   });
//                                           // },
//                                           child: Column(
//                                             children: [
//                                               SizedBox(
//                                                 height: 25,
//                                                 width: 25,
//                                                 child: SvgPicture.asset(
//                                                     ImageLinksConstant
//                                                         .commentsIcon,
//                                                     fit: BoxFit.fitWidth),
//                                               ),
//                                               Text(
//                                                 'comment',
//                                                 // listCoreMediaTable[index]
//                                                 //     .comment.count
//                                                 //     .toString(),
//                                                 style: textStyle1,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//
//                                       // share btn
//                                       Padding(
//                                         padding:
//                                             const EdgeInsets.only(bottom: 10),
//                                         child: InkWell(
//                                           onTap: () {
//                                             Share.share(
//                                                '$imageload${ listCoreMainToReels[index].ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString()}'
//                                             );
//                                             //.ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())), index)
//                                           },
//                                           child: Column(
//                                             children: [
//                                               SizedBox(
//                                                 height: 20,
//                                                 width: 20,
//                                                 child: Image.asset(
//                                                     ImageLinksConstant
//                                                         .shearIcon,
//                                                     fit: BoxFit.cover),
//                                               ),
//                                               Text(
//                                                 '20',
//                                                 style: textStyle1,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                       // share btn
//                                       Padding(
//                                         padding:
//                                             const EdgeInsets.only(bottom: 10),
//                                         child: InkWell(
//                                           onTap: () {},
//                                           child: const Icon(
//                                             Icons.more_vert,
//                                             color: Colors.white,
//                                             size: 26,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 );
//               },
//             ),
//           )
//         :
//     const Center(
//             child: CircularProgressIndicator(),
//           );
//   }
//
//   Widget ViewerWidget(CoreMediaTable coreMediaTable, int index) {
//     Widget Wid = Container(
//       margin: const EdgeInsets.all(4),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(10),
//         child: Image.asset('assets/juhacarimg/whitejuhacar.png'),
//       ),
//     );
//     switch (coreMediaTable.ViewerType) {
//       case 'Image':
//         {
//           print('Image');
//           print(coreMediaTable.AddEditMode);
//           Wid = Center(
//             child: Container(
//               // color: Colors.black,
//               margin: const EdgeInsets.all(4),
//               child: ClipRRect(
//                   borderRadius: BorderRadius.circular(10),
//                   child: ADDADS_ImageViewer(
//                       FilePathOrURLServer: coreMediaTable.AddEditMode,
//                       ImageUrl:
//                           coreMediaTable.MediaPath!.filename.toString(),
//                       ImageFile: coreMediaTable.photoF,
//                       index: index,
//                       token:myUsersApp_Provider.userApp.token.toString()
//                   )
//                   // Image.network(coreMediaTable.MediaPath!.filename.toString()),
//                   ),
//             ),
//           );
//           break;
//         }
//       case 'Video':
//         {
//           Wid = AddShortsAdsPlayer(
//               videoUrl: coreMediaTable.MediaPath!.filename.toString(),
//               viewerType: 'Video',
//               initStatus: 0,
//               FilePathOrURLServer: coreMediaTable.AddEditMode,
//               videoFile: coreMediaTable.photoF,
//               token:myUsersApp_Provider.userApp.token.toString()
//           );
//           break;
//         }
//       case 'Reels':
//         {
//           Wid = AddShortsAdsPlayer(
//             videoUrl: coreMediaTable.MediaPath!.filename.toString(),
//             viewerType: 'Reels',
//             initStatus: 0,
//             FilePathOrURLServer: coreMediaTable.AddEditMode,
//             videoFile: coreMediaTable.photoF,
//               token:myUsersApp_Provider.userApp.token.toString()
//           );
//           break;
//         }
//       case 'Panorama':
//         {
//           print('Panorama');
//           try{
//             Wid = AddADS_PanoramaViewer(
//               FilePathOrURLServer: coreMediaTable.AddEditMode,
//               PanoramahUrl: coreMediaTable.MediaPath!.filename.toString(),
//               PanoramahFile: coreMediaTable.photoF ,
//                 token:myUsersApp_Provider.userApp.token.toString()
//             );
//           }catch(exp){
//             print('Panorama ${exp.toString()}');
//           }
//
//
//           break;
//         }
//     }
//
//     return Wid;
//   }
// }
//
// class SpinKitSpinningLines {}
