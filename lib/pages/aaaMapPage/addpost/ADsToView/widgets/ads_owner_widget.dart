// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:juhacar/constants/global_variables.dart';
// import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
// import 'package:provider/provider.dart';
//
//
// class AdsOwner extends StatelessWidget {
//   final CoreMainModel coreMainModel;
//   const AdsOwner({Key? key, required this.coreMainModel}) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context) {
//     MyUsersApp_Provider myUsersApp_Provider =
//         Provider.of<MyUsersApp_Provider>(context, listen: false);
//     return Column(
//       children: [
//         Container(
//           margin: const EdgeInsets.only(left: 15,right: 15,top: 10),
//           alignment: Alignment.centerRight,
//           child: Text(
//             "صاحب الاعلان",
//             textDirection: TextDirection.rtl,
//             style: TextStyle(
//                 height: 1.0,
//                 color: ColorsConstant.eerieBlack,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500),
//           ),
//         ),
//         Container(
//           height:148 ,
//           width: double.infinity,
//           margin: const EdgeInsets.all(15),
//           decoration: BoxDecoration(
//               color: ColorsConstant.whiteWithGray,
//               borderRadius: BorderRadius.circular(10)
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 10,),
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.end
//                     ,children: [
//                     Text(
//                       coreMainModel.StoreName.toString(),
//                       textDirection: TextDirection.rtl,
//                       style: TextStyle(
//                           height: 1.0,
//
//                           color: ColorsConstant.eerieBlack,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold),
//                     ),
//                     // Row(
//                     //   mainAxisAlignment: MainAxisAlignment.center,
//                     //   crossAxisAlignment: CrossAxisAlignment.center
//                     //   ,children: [
//                     //   Text(
//                     //     "(41)",
//                     //     textDirection: TextDirection.rtl,
//                     //     style: TextStyle(
//                     //
//                     //         color: ColorsConstant.eerieBlack,
//                     //         fontSize: 20,
//                     //         fontWeight: FontWeight.bold),
//                     //   ),
//                     //   const SizedBox(width: 5,),
//                     //   RatingBar.builder(
//                     //     initialRating: 3.4,
//                     //     minRating: 1,
//                     //     direction: Axis.horizontal,
//                     //     allowHalfRating: true,
//                     //     itemCount: 5,
//                     //     itemSize: 24,
//                     //     itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
//                     //
//                     //
//                     //     unratedColor: ColorsConstant.appOpacityOrange,
//                     //     ignoreGestures: true,
//                     //     itemBuilder: (context, _) => SvgPicture.asset(ImageLinksConstant.starIcon
//                     //
//                     //     ),
//                     //     onRatingUpdate: (rating) {
//                     //
//                     //     },
//                     //   ),
//                     // ],),
//                     //
//                     // Text(
//                     //   coreMainModel.StoreName.toString(),
//                     //   textDirection: TextDirection.rtl,
//                     //   style: TextStyle(
//                     //       height: 1.0,
//                     //       letterSpacing: 1.2,
//                     //       color: ColorsConstant.graniteGray,
//                     //       fontSize: 16,
//                     //       fontWeight: FontWeight.bold),
//                     // ),
//
//                   ],),
//                   const SizedBox(width: 10,),
//                     CircleAvatar(
//                     backgroundColor: Colors.black,
//                     backgroundImage:Image.network(
//                       //userApp.urlImageAvatar!.filename.toString()
//                       // '${firebaseUploadPublicUrl("thumbnail"+storeModel.StroeLogoImg!.filename.toString())}',
//                       '${firebaseUploadPublicUrl("thumbnail" +  coreMainModel.StoreImgLogo!.filename.toString())}',
//                       loadingBuilder:
//                           (BuildContext context,
//                           Widget child,
//                           ImageChunkEvent?
//                           loadingProgress) {
//                         if (loadingProgress ==
//                             null) {
//                           return child;
//                         }
//                         return Center(
//                           child:
//                           CircularProgressIndicator(
//                             value: loadingProgress
//                                 .expectedTotalBytes !=
//                                 null
//                                 ? loadingProgress
//                                 .cumulativeBytesLoaded /
//                                 loadingProgress
//                                     .expectedTotalBytes!
//                                 : null,
//                           ),
//                         );
//                       },
//                       // fit: BoxFit.contain,
//                       errorBuilder: (context,
//                           exception,
//                           stackTrack) =>
//                           Icon(
//                             Icons.error,
//                             size: 32,
//                           ),
//                       // height: 114,
//                       // width: 114,
//                       // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
//                       headers: {
//                         'Content-Type':
//                         'application/json; charset=UTF-8',
//                         'x-auth-token':
//                         myUsersApp_Provider
//                             .userApp.token
//                             .toString(),
//                       },
//                     ).image,
//                     radius: 40,
//                   ),
//                   const SizedBox(width: 10,),
//                 ],
//               ),
//
//               Container(
//
//                 height: 44,
//                 margin: const EdgeInsets.all(5),
//                 decoration: BoxDecoration(
//                   color: ColorsConstant.blue,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     const Text(
//                       "متابعة",
//                       style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           color: Colors.white,
//                           fontSize: 20),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(4),
//                       child: SvgPicture.asset(
//                         ImageLinksConstant.userAddIcon,
//                         fit: BoxFit.fitHeight,
//                         height: 24,
//                         width: 24,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//
//           ),
//         )
//       ],
//     );
//   }
// }