// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
// import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
//
//
// class AddAds extends StatelessWidget {
//   final CoreMainModel coreMainModel;
//   const AddAds({Key? key, required this.coreMainModel}) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context) {
//     return   Container(
//       height:91 ,
//       width: double.infinity,
//       margin: const EdgeInsets.all(15),
//       decoration: BoxDecoration(
//           color: ColorsConstant.whiteWithGray,
//
//           borderRadius: BorderRadius.circular(10)
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           const SizedBox(height: 10,),
//           Text(
//             "هل تود إضافة اعلان مماثل",
//             textDirection: TextDirection.rtl,
//             style: TextStyle(
//                 height: 1.0,
//                 fontFamily: 'Cairo-bold',
//                 color: ColorsConstant.eerieBlack,
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold),
//           ),
//           Container(
//             height: 44,
//             padding: const EdgeInsets.only(right: 15),
//             margin: const EdgeInsets.only(top: 15,left: 5,right: 5),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               border: Border.all(color: ColorsConstant.appRed,width: 1.5),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//
//                 IconButton(onPressed: (){
//                   AddADSFunServicesG(context,1,coreMainModel,true);
//                 }, icon: const Icon(Icons.arrow_back)),
//                 Row(
//
//                   children: [
//
//                     Text(
//                       "اضافة اعلان مماثل",
//                       textDirection: TextDirection.rtl,
//                       style: TextStyle(
//                           height: 1.0,
//
//                           color: ColorsConstant.appRed,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(width: 10,),
//                     SvgPicture.asset(ImageLinksConstant.adsIcon
//
//                     ),
//                   ],
//                 ),
//
//               ],
//             ),
//           )
//
//         ],
//
//       ),
//     );
//   }
// }
