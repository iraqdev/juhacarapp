// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../app_constants/colorsConstant.dart';
// import '../../../../app_constants/image_links_constant.dart';
// import '../../../../../provider/fillter_provider.dart';
// class MyChickBox extends StatelessWidget {
//   const MyChickBox({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<FilterProvider>(builder: (context, dataCheckListProvider, child) {
//       return Column(
//         children: [
//           Directionality(
//             textDirection: TextDirection.rtl,
//             child: Container(
//               height: 36,
//               width: 200,
//               decoration: BoxDecoration(
//                   border: Border.all(
//                       color: ColorsConstant.graniteGray2,
//                       width: 0.5),
//                   borderRadius: BorderRadius.circular(70),
//                   color: ColorsConstant.whiteWithGray),
//               child: TextFormField(
//                 autofocus: true,
//                 decoration: InputDecoration(
//                   border: InputBorder.none,
//                   hintText: 'ابحث عن محافظة',
//                   hintStyle:
//                   TextStyle(color: ColorsConstant.graniteGray2),
//                   contentPadding:
//                   const EdgeInsets.symmetric(vertical: 6),
//                   prefixIcon: Container(
//                     padding: const EdgeInsets.all(9),
//                     child: SvgPicture.asset(
//                         ImageLinksConstant.search,
//                         fit: BoxFit.fitHeight),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.64,
//             child: ListView.builder(
//               shrinkWrap: true,
//               itemCount:dataCheckListProvider.dataCheckList.length,
//               itemBuilder: (context, index) {
//                 return GestureDetector(
//                   onTap: () {},
//                   child: Container(
//                       alignment: Alignment.centerRight,
//                       height: 31,
//                       margin: const EdgeInsets.only(
//                           left: 30, right: 10),
//                       padding: const EdgeInsets.only(right: 4),
//                       decoration: BoxDecoration(
//                           border: Border(
//                               bottom: BorderSide(
//                                   color: (index == dataCheckListProvider.dataCheckList.length)
//                                       ? Colors.transparent
//                                       : ColorsConstant.graniteGray3,
//                                   width: 0.8))),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         crossAxisAlignment:
//                         CrossAxisAlignment.center,
//                         children: [
//                           GestureDetector(
//                             onTap: (){
//                               dataCheckListProvider.changeCheckList(index: index);
//                             },
//                             child: Text(
//                               dataCheckListProvider.dataCheckList[index]["name"],
//                               style: const TextStyle(
//                                   color: Colors.black, fontSize: 18),
//                             ),
//                           ),
//                           Checkbox(value: dataCheckListProvider.dataCheckList[index]["isSelected"], onChanged: (v){
//
//                             dataCheckListProvider.changeCheckList(index: index);
//
//                           })
//                         ],
//                       )),
//                 );
//               },
//             ),
//           )
//         ],
//       );
//     },);
//   }
// }
