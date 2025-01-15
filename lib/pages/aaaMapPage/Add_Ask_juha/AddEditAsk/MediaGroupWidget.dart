import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/ListViewMedia.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class MediaGroupWidget extends StatelessWidget {
  final CoreMainModel coreMainModelFromData;
  final Future<void> Function(CoreMediaTable) onClear;
  final Future<void> Function(BuildContext, String, String, String) MypickImage;
  final Future<String?> Function(BuildContext) showImageSourceDialog;

  const MediaGroupWidget({
    Key? key,
    required this.coreMainModelFromData,
    required this.onClear,
    required this.MypickImage,
    required this.showImageSourceDialog,

  }) : super(key: key);
  // Function to show bottom sheet with options
  Future<void> _showAddMediaOptions(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 0.5,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              children: [
                SizedBox(height: 10,),
                ListTile(
                  leading: Container(width: 32,height: 32, child: SvgPicture.asset(ImageLinksConstant.addImageslist,color: Colors.green, fit: BoxFit.cover,)),
                  title: Text('اضافة صور'),
                  onTap: () async {
                    // Navigator.pop(context);
                    // String? source = await showImageSourceDialog(context);
                    // if (source != null) {
                    //   await MypickImage(context, 'Image', 'Image', source);
                    // }
                                if (coreMainModelFromData.ListMedia!.where((element) => element.ViewerType == 'Image').toList().length < 5) {
                                  String? source = await showImageSourceDialog(context);
                                  if (source != null) {
                                    bool granted =source == 'gallery'? await PermissionHelper.requestPhotosPermission(context): await PermissionHelper.requestMediaPermissions(context);
                                    if(granted){
                                      // Call MypickImage with the user's source choice
                                      await MypickImage(context, 'Image', 'Image', source);
                                    }else{
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
                                    }
                                  }
                                }
                                Navigator.pop(context);
                  },
                ),
                // ListTile(
                //   leading: Container(width: 32,height: 28, child: SvgPicture.asset(ImageLinksConstant.videoRecIcon,fit: BoxFit.cover,color: Colors.black,)),
                //   title: Text('اضافة فديو'),
                //   onTap: () async {
                //               if (coreMainModelFromData.ListMedia!.where((element) => element.ViewerType == 'Video').toList().isEmpty) {
                //                 String? source = await showImageSourceDialog(context);
                //                 if (source != null) {
                //                   bool granted =source == 'gallery'? await PermissionHelper.requestPhotosPermission(context): await PermissionHelper.requestMediaPermissions(context);
                //                   if(granted){
                //                     await MypickImage(context, 'Video', 'Video', source);
                //                   }else{
                //                     Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
                //                   }
                //                 }
                //
                //
                //               }
                //     Navigator.pop(context);
                //     // String? source = await showImageSourceDialog(context);
                //     // if (source != null) {
                //     //   await MypickImage(context, 'Video', 'Video', source);
                //     // }
                //   },
                // ),
                SizedBox(height: 40,),
              ],
            ),
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (coreMainModelFromData.ListMedia != null && coreMainModelFromData.ListMedia!.isNotEmpty)
        // Media items container
          ListViewMedia(
            coreMainModelFormData: coreMainModelFromData,
            onClear: onClear,
            additionalWidget: GestureDetector(
              onTap: () => _showAddMediaOptions(context),
              child: Container(
                width: 100,
                height: 100,
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: ColorsConstant.whiteWithGray,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: ColorsConstant.graniteGray),
                    Text(
                      "اضافة وسائط",
                      style: TextStyle(color: ColorsConstant.graniteGray),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
        // Empty media container with tap action to open bottom sheet
          GestureDetector(
            onTap: () async {
              if (coreMainModelFromData.ListMedia!.where((element) => element.ViewerType == 'Image').toList().length < 5) {
                String? source = await showImageSourceDialog(context);
                if (source != null) {
                  bool granted =source == 'gallery'? await PermissionHelper.requestPhotosPermission(context): await PermissionHelper.requestMediaPermissions(context);
              if(granted){
              // Call MypickImage with the user's source choice
              await MypickImage(context, 'Image', 'Image', source);
              }else{
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
              }
            }
            }
            }
        // _showAddMediaOptions(context)

             ,
            child: Container(
              height: 200,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: ColorsConstant.whiteWithGray,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(ImageLinksConstant.addImageIcon),
                  Text(
                    "اضغط هنا لاضافة صور او مقطع فديو",
                    style: TextStyle(color: ColorsConstant.graniteGray),
                  ),
                  // SizedBox(height: 20,),
                  // Text(
                  //   "العناصر المضافة سوف تظهر هنا",
                  //   style: TextStyle(color: ColorsConstant.graniteGray),
                  // ),
                ],
              ),
            ),
          ),

      ],
    );
  }

}
// @override
// Widget build(BuildContext context) {
//   return Column(
//     children: [
//       ListViewMedia(
//         coreMainModelFormData: coreMainModelFromData,
//         onClear: (CoreMediaTable coreMediaTable) async {
//           await onClear(coreMediaTable);
//         },
//       ),
//       Row(
//         // mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//         InkWell(
//         onTap: () async {
//           if (coreMainModelFromData.ListMedia!
//               .where((element) => element.ViewerType == 'Video')
//               .toList()
//               .isEmpty) {
//             String? source = await showImageSourceDialog(context);
//             if (source != null) {
//               await MypickImage(context, 'Video', 'Video', source);
//             }
//           }
//         },
//         child: AddVideoButtons(
//             lengthType: coreMainModelFromData.ListMedia!
//                 .where((element) => element.ViewerType == 'Video')
//                 .toList()
//                 .length),
//       ),
//         InkWell(
//           onTap: () async {
//             if (coreMainModelFromData.ListMedia!
//                 .where((element) => element.ViewerType == 'Image')
//                 .toList()
//                 .length <
//                 5) {
//               String? source = await showImageSourceDialog(context);
//               if (source != null) {
//                 await MypickImage(context, 'Image', 'Image', source);
//               }
//             }
//           },
//           child: AddImageButtons(
//               lengthType: coreMainModelFromData.ListMedia!
//                   .where((element) => element.ViewerType == 'Image')
//                   .toList()
//                   .length),
//         ),
//       ],)
//
//
//
//     ],
//   );
// }
// class AddVideoButtons extends StatelessWidget {
//   final int lengthType;
//   const AddVideoButtons({Key? key, required this.lengthType}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(
//         // crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//         Container(
//           width:( MediaQuery.of(context).size.width-40)/2,
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           decoration: ShapeDecoration(
//             gradient: LinearGradient(
//               begin: Alignment(0.00, -1.00),
//               end: Alignment(0, 1),
//               colors: [
//                 Color(0xFFCA60F1),
//                 Color(0xFF9930BE),
//               ],
//             ),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//           ),
//           child:
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 ' ${lengthType}  فديو للسؤال ',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 11,
//                   fontFamily: 'Cairo',
//                   fontWeight: FontWeight.w600,
//                   height: 0.07,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 // clipBehavior: Clip.antiAlias,
//                 // decoration: BoxDecoration(),
//                 child: SvgPicture.asset(ImageLinksConstant.videoRecIcon,fit: BoxFit.cover,),//addVideo2Icon
//
//               ),
//             ],
//           ),
//         ),
//         // Row(
//         //   mainAxisAlignment: MainAxisAlignment.end,
//         //   children: [
//         //     Padding(
//         //       padding: const EdgeInsets.only(top: 8.0),
//         //       child: Text('فديو للمشكة'),
//         //     ),
//         //   ],
//         // ),
//       ],);
//   }
// }
//
//
// class AddImageButtons extends StatelessWidget {
//   final int lengthType;
//   const AddImageButtons({Key? key, required this.lengthType}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(children: [
//         Container(
//           width:( MediaQuery.of(context).size.width-40)/2,
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           decoration: ShapeDecoration(
//             color: Colors.black87,
//             shape: RoundedRectangleBorder(
//               side: BorderSide(width: 1, color: Color(0xFFB9BCBE)),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             shadows: [
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 12,
//                 offset: Offset(-3, 4),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 22,
//                 offset: Offset(-14, 17),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x05000000),
//                 blurRadius: 30,
//                 offset: Offset(-31, 38),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 35,
//                 offset: Offset(-56, 68),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 39,
//                 offset: Offset(-87, 107),
//                 spreadRadius: 0,
//               )
//             ],
//           ),
//           child:   Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 '${lengthType} صور للسؤال ',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 11,
//                   fontFamily: 'Cairo',
//                   fontWeight: FontWeight.w600,
//                   height: 0.07,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 // clipBehavior: Clip.antiAlias,
//                 // decoration: BoxDecoration(),
//                 child: SvgPicture.asset(ImageLinksConstant.addImageslist,color: Colors.green, fit: BoxFit.cover,),
//
//               ),
//             ],
//           ),
//
//         ),
//
//         // Row(
//         //   mainAxisAlignment: MainAxisAlignment.end,
//         //   children: [
//         //     Padding(
//         //       padding: const EdgeInsets.only(top: 8.0),
//         //       child: Text('صور للمشكلة'),
//         //     ),
//         //   ],
//         // ),
//       ],);
//   }
// }
