// import 'package:flutter/material.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/provider/fillter_provider.dart';
// import 'package:provider/provider.dart';
//
// class ColorGridView extends StatelessWidget {
//   const ColorGridView({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<FilterProvider>(
//       builder: (context, colorGridViewProvider, child) {
//         return Container(
//             height: MediaQuery.of(context).size.height - 200,
//             margin: const EdgeInsets.all(10),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   GridView.builder(
//                     physics: const NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     primary: true,
//                     gridDelegate:
//                     const SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 3, // Number of columns in the grid
//                         crossAxisSpacing: 10.0,
//                         mainAxisSpacing: 0, // Spacing between columns
//                         // Spacing between rows
//                         mainAxisExtent: 99),
//                     itemCount: colorGridViewProvider.colors
//                         .length, // Total number of items in your data list
//                     itemBuilder: (BuildContext context, int index) {
//                       // Build your grid item here based on the index
//                       return GestureDetector(
//                         onTap: () {
//                           colorGridViewProvider.changeSelectedColor(
//                               index: index);
//                         },
//                         child: Container(
//                           margin: const EdgeInsets.only(top: 20),
//                           decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(10),
//                               border: Border.all(
//                                   color:
//                                   colorGridViewProvider.selectedColorItem ==
//                                       index
//                                       ? ColorsConstant.blue
//                                       : Colors.transparent),
//                               boxShadow: [
//                                 BoxShadow(
//                                     color: Colors.black.withOpacity(0.04),
//                                     blurRadius: 8,
//                                     offset: const Offset(0, 4))
//                               ]),
//                           child: Column(
//                             children: [
//                               Container(
//                                 width: 50,
//                                 height: 50,
//                                 decoration: BoxDecoration(
//                                     color: Color(colorGridViewProvider
//                                         .colors[index]["color"]),
//                                     borderRadius: BorderRadius.circular(10),
//                                     boxShadow: [
//                                       BoxShadow(
//                                           color: Colors.black.withOpacity(0.15),
//                                           blurRadius: 8,
//                                           offset: const Offset(0, 4))
//                                     ]),
//                               ),
//                               Text(
//                                 colorGridViewProvider.colors[index]["name"],
//                                 style: TextStyle(
//                                     color: ColorsConstant.graniteGray,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w400),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   Container(
//                     height: 34,
//                     width: 109,
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: ColorsConstant.whiteWithGray,
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: const Text(
//                       "عرض المزيد",
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 200,
//                   ),
//                 ],
//               ),
//             ));
//       },
//     );
//   }
// }