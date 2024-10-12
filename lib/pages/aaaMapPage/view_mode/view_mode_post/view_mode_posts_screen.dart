// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
//
// import 'widget/Department_categories_selector_withSort_widget.dart';
// import 'widget/big_list_view_item.dart';
// import 'widget/grid_view_item_widget.dart';
// import 'widget/small_list_view_widget.dart';
// import 'widget/view_mode_posts_appbar.dart';
// //asd
// class ViewModePostsScreen extends StatefulWidget {
//   const ViewModePostsScreen({Key? key}) : super(key: key);
//
//   @override
//   State<ViewModePostsScreen> createState() => _ViewModePostsScreenState();
// }
//
// class _ViewModePostsScreenState extends State<ViewModePostsScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ColorsConstant.background,
//       body:
//       Column(
//         children: [
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.07,
//           ),
//           const ViewModePostsAppBar(),
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.01,
//           ),
//           const CategoriesSelectorWithSort(),
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.01,
//           ),
//          Expanded(child:  Column(
//            children: [
//             Container(
//               margin: const EdgeInsets.only(left: 15,right: 15,bottom: 10),
//               child:  Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 32,
//                     height: 32,
//                     padding: const EdgeInsets.all(6),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: ColorsConstant.graniteGray2,width: 1)
//                     ),
//                   child:  SvgPicture.asset(ImageLinksConstant.gridviewIcon,
//                       fit: BoxFit.fitHeight,height: 32,width: 32,),
//
//                   ),
//
//                   Row(
//                     children: [
//                       Icon(Icons.keyboard_arrow_down_sharp,  color: ColorsConstant.appBlue,),
//                       Container(
//                         margin: const EdgeInsets.symmetric(horizontal: 0),
//                         alignment: Alignment.centerRight,
//                         child:   Text(
//                           "كل المدن",
//                           textDirection: TextDirection.rtl,
//                           style: TextStyle(
//                             color: ColorsConstant.appBlue,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                       Container(
//
//                         alignment: Alignment.centerRight,
//                         child:   const Text(
//                           "355 في ",
//                           textDirection: TextDirection.rtl,
//                           style: TextStyle(
//
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                 ],
//               ),
//             ),
//              (false)? const GridViewItem():
//              (false)? const BigListViewItem():const SmallListViewItem(),
//
//            ],
//          ))
//         ],
//       ),
//     );
//   }
// }
//
//
//
